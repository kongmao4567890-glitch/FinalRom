import 'dart:io';
import 'dart:typed_data';

import 'package:final_rom/io_tuning.dart';

/// Patcher copy/CRC buffer size; defined centrally as [patchCopyBufferSize].
const int patchBufferSize = patchCopyBufferSize;

/// Copies [size] bytes from [from] to [to], starting at each file's current
/// position and writing sequentially. Stops early if the source runs out.
Future<void> copyBytes(RandomAccessFile from, RandomAccessFile to, int size) async {
  int remaining = size;
  while (remaining > 0) {
    final toRead = remaining > patchBufferSize ? patchBufferSize : remaining;
    final bytes = await from.read(toRead);
    if (bytes.isEmpty) break;
    await to.writeFrom(bytes);
    remaining -= bytes.length;
  }
}

/// Writes [size] copies of [value] to [to] at its current position.
Future<void> fillBytes(RandomAccessFile to, int size, int value) async {
  int remaining = size;
  final chunk = Uint8List(patchBufferSize)..fillRange(0, patchBufferSize, value);
  while (remaining > 0) {
    final toWrite = remaining > patchBufferSize ? patchBufferSize : remaining;
    await to.writeFrom(chunk, 0, toWrite);
    remaining -= toWrite;
  }
}

/// Streams the entire contents of [rom] (from its current position) into
/// [output] sequentially. Used by formats that patch a copy of the ROM
/// in place (PPF, APS-GBA) instead of building the output from scratch.
///
/// We copy through a write-mode output handle rather than `File.copy` so the
/// same handle can then be seeked and overwritten at arbitrary offsets without
/// reopening the file.
Future<void> copyWholeFile(RandomAccessFile rom, RandomAccessFile output) async {
  await rom.setPosition(0);
  while (true) {
    final bytes = await rom.read(patchBufferSize);
    if (bytes.isEmpty) break;
    await output.writeFrom(bytes);
  }
}

// ---------------------------------------------------------------------------
// Synchronous buffered I/O.
//
// Patching always runs in a background isolate, so blocking file calls are
// safe there — and they are dramatically faster than the async API for the
// record-oriented patch formats: an `await raf.readByte()` costs a full
// round-trip to the I/O service, so an IPS/PPF patch with hundreds of
// thousands of records used to take minutes. These helpers serve reads and
// writes from in-memory buffers and touch the file once per buffer.
// ---------------------------------------------------------------------------

/// Buffered reader over a [RandomAccessFile] with a movable [position].
class SyncReader {
  final RandomAccessFile _raf;
  final Uint8List _buf;

  /// Total file length, captured at construction.
  final int length;

  int _bufStart = 0;
  int _bufLen = 0;

  /// Logical read position; may be set freely (reads past [length] hit EOF).
  int position = 0;

  SyncReader(this._raf, {int bufferSize = 1 << 20})
      : _buf = Uint8List(bufferSize),
        length = _raf.lengthSync();

  /// Makes the byte at [position] available in the buffer. False at EOF.
  bool _ensure() {
    if (position >= _bufStart && position < _bufStart + _bufLen) return true;
    if (position < 0 || position >= length) return false;
    _raf.setPositionSync(position);
    _bufStart = position;
    _bufLen = _raf.readIntoSync(_buf);
    return _bufLen > 0;
  }

  /// Reads one byte, or returns -1 at end of file (like
  /// [RandomAccessFile.readByte]).
  int readByte() {
    if (!_ensure()) return -1;
    return _buf[position++ - _bufStart];
  }

  /// Reads up to [count] bytes; the result is shorter only at end of file.
  Uint8List read(int count) {
    final out = Uint8List(count);
    final got = readInto(out, 0, count);
    return got == count ? out : Uint8List.sublistView(out, 0, got);
  }

  /// Reads up to [count] bytes into [dst] at [offset]; returns the number read.
  int readInto(Uint8List dst, int offset, int count) {
    int done = 0;
    while (done < count && _ensure()) {
      final idx = position - _bufStart;
      final avail = _bufLen - idx;
      final take = count - done < avail ? count - done : avail;
      dst.setRange(offset + done, offset + done + take, _buf, idx);
      position += take;
      done += take;
    }
    return done;
  }
}

/// Buffered sequential writer over a [RandomAccessFile] opened for writing at
/// position 0.
class SyncWriter {
  final RandomAccessFile _raf;
  final Uint8List _buf;
  int _bufLen = 0;
  int _flushed = 0;

  SyncWriter(this._raf, {int bufferSize = 4 << 20})
      : _buf = Uint8List(bufferSize);

  /// Bytes written so far.
  int get position => _flushed + _bufLen;

  void flush() {
    if (_bufLen == 0) return;
    _raf.writeFromSync(_buf, 0, _bufLen);
    _flushed += _bufLen;
    _bufLen = 0;
  }

  /// Appends `src[start, end)`.
  void write(List<int> src, [int start = 0, int? end]) {
    int pos = start;
    final last = end ?? src.length;
    while (pos < last) {
      if (_bufLen == _buf.length) flush();
      final room = _buf.length - _bufLen;
      final take = last - pos < room ? last - pos : room;
      _buf.setRange(_bufLen, _bufLen + take, src, pos);
      _bufLen += take;
      pos += take;
    }
  }

  /// Appends [count] copies of [value].
  void fill(int count, int value) {
    while (count > 0) {
      if (_bufLen == _buf.length) flush();
      final room = _buf.length - _bufLen;
      final take = count < room ? count : room;
      _buf.fillRange(_bufLen, _bufLen + take, value & 0xFF);
      _bufLen += take;
      count -= take;
    }
  }

  /// Copies up to [count] bytes from [from] (at its position); stops early at
  /// the end of [from]. Returns the number of bytes copied.
  int copyFrom(SyncReader from, int count) {
    int done = 0;
    while (done < count && from._ensure()) {
      final idx = from.position - from._bufStart;
      final avail = from._bufLen - idx;
      final take = count - done < avail ? count - done : avail;
      write(from._buf, idx, idx + take);
      from.position += take;
      done += take;
    }
    return done;
  }
}

/// Random-access read/write cache over a file: a window of the file is held in
/// memory, reads and writes inside it are plain memory operations, and the
/// window is written back when an access falls outside it. Patch formats that
/// overwrite many small chunks at absolute offsets (PPF, DPS) mostly touch
/// nearby offsets, so this turns one or two syscalls per record into one per
/// few MiB.
///
/// Writing past the end of the file extends it; any gap reads back as zeros,
/// matching seek-past-EOF semantics.
class WindowedFile {
  final RandomAccessFile _raf;
  final Uint8List _win;
  int _winStart = 0;
  int _winLoaded = 0; // valid bytes loaded from the file
  int _dirtyFrom = -1; // dirty range within the window, [from, to)
  int _dirtyTo = -1;
  int _length;

  WindowedFile(this._raf, {int windowSize = 4 << 20})
      : _win = Uint8List(windowSize),
        _length = _raf.lengthSync() {
    _load(0);
  }

  int get length => _length;

  void _load(int start) {
    flush();
    _winStart = start;
    _raf.setPositionSync(start);
    _winLoaded = start < _length ? _raf.readIntoSync(_win) : 0;
    // Bytes past the loaded part stand for not-yet-written file data: zeros.
    _win.fillRange(_winLoaded, _win.length, 0);
  }

  void flush() {
    if (_dirtyFrom < 0) return;
    _raf.setPositionSync(_winStart + _dirtyFrom);
    _raf.writeFromSync(_win, _dirtyFrom, _dirtyTo);
    _dirtyFrom = _dirtyTo = -1;
  }

  /// Writes `src[start, end)` at file offset [offset].
  void writeAt(int offset, List<int> src, [int start = 0, int? end]) {
    int pos = start;
    final last = end ?? src.length;
    while (pos < last) {
      if (offset < _winStart || offset >= _winStart + _win.length) {
        _load(offset);
      }
      final idx = offset - _winStart;
      final room = _win.length - idx;
      final take = last - pos < room ? last - pos : room;
      _win.setRange(idx, idx + take, src, pos);
      if (_dirtyFrom < 0 || idx < _dirtyFrom) _dirtyFrom = idx;
      if (idx + take > _dirtyTo) _dirtyTo = idx + take;
      if (idx + take > _winLoaded) _winLoaded = idx + take;
      final end2 = offset + take;
      if (end2 > _length) _length = end2;
      offset += take;
      pos += take;
    }
  }

  /// Reads up to [count] bytes at [offset]; shorter only past end of file.
  Uint8List readAt(int offset, int count) {
    if (offset >= _length) return Uint8List(0);
    if (offset + count > _length) count = _length - offset;
    final out = Uint8List(count);
    int done = 0;
    while (done < count) {
      if (offset < _winStart || offset >= _winStart + _win.length) {
        _load(offset);
      }
      final idx = offset - _winStart;
      final room = _win.length - idx;
      final take = count - done < room ? count - done : room;
      out.setRange(done, done + take, _win, idx);
      offset += take;
      done += take;
    }
    return out;
  }
}

/// Copies the whole of [src] into [dst] (opened for writing at position 0)
/// using large synchronous chunks.
void copyWholeFileSync(RandomAccessFile src, RandomAccessFile dst) {
  final buf = Uint8List(4 << 20);
  src.setPositionSync(0);
  while (true) {
    final n = src.readIntoSync(buf);
    if (n == 0) break;
    dst.writeFromSync(buf, 0, n);
  }
}
