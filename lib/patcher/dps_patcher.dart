import 'dart:io';
import 'dart:typed_data';
import 'patcher.dart';
import 'patch_io.dart';

/// DPS (Dreamcast/Direct Patch Stream) patcher. Ported from UniPatcher's
/// `DPS.java`.
///
/// The output is built from scratch by a stream of records that either copy a
/// run of bytes from the source ROM (COPY_DATA) or write literal bytes embedded
/// in the patch (ENCLOSED_DATA), each at an absolute output offset.
class DpsPatcher extends RomPatcher {
  DpsPatcher({
    required super.patchFile,
    required super.romFile,
    required super.outputFile,
  });

  static const int _minSizePatch = 136;
  static const int _copyData = 0;
  static const int _enclosedData = 1;

  @override
  Future<PatchReport> apply({bool ignoreChecksum = false}) async {
    final patchLen = await patchFile.length();
    if (patchLen < _minSizePatch) {
      throw PatchException("Patch file is too small or corrupted.");
    }

    RandomAccessFile? patchRaf;
    RandomAccessFile? romRaf;
    RandomAccessFile? outRaf;

    try {
      patchRaf = await patchFile.open(mode: FileMode.read);
      // Synchronous buffered I/O (see patch_io.dart) instead of per-record
      // async calls.
      final patch = SyncReader(patchRaf);

      // Read the 198-byte header into a fixed, zero-padded buffer.
      final header = Uint8List(198);
      final headerRead = patch.read(198);
      header.setRange(0, headerRead.length, headerRead);

      if (header[193] != 1) {
        throw PatchException("Not a valid DPS patch.");
      }

      if (!ignoreChecksum) {
        final romSize = _getUint(header, 194);
        if (romSize != await romFile.length()) {
          throw PatchException("ROM is not compatible with this patch.");
        }
      }

      romRaf = await romFile.open(mode: FileMode.read);
      outRaf = await outputFile.open(mode: FileMode.write);
      final rom = SyncReader(romRaf);
      final output = WindowedFile(outRaf);

      while (true) {
        reportProgress(patch.position, patch.length);
        final record = patch.read(5);
        if (record.length < 5) break;

        final mode = record[0];
        final offset = _getUint(record, 1);

        switch (mode) {
          case _copyData:
            final params = _readFull(patch, 8);
            final srcOffset = _getUint(params, 0);
            final length = _getUint(params, 4);
            rom.position = srcOffset;
            _copyTo(rom, output, offset, length);
            break;
          case _enclosedData:
            final params = _readFull(patch, 4);
            final length = _getUint(params, 0);
            _copyTo(patch, output, offset, length);
            break;
        }
      }
      output.flush();
    } finally {
      await patchRaf?.close();
      await romRaf?.close();
      await outRaf?.close();
    }

    return PatchReport(format: "DPS", checks: [
      PatchCheck("ROM size",
          ignoreChecksum ? CheckOutcome.skipped : CheckOutcome.passed),
    ]);
  }

  int _getUint(List<int> bytes, int offset) {
    return (bytes[offset] & 0xff) +
        ((bytes[offset + 1] & 0xff) << 8) +
        ((bytes[offset + 2] & 0xff) << 16) +
        ((bytes[offset + 3] & 0xff) << 24);
  }

  /// Copies up to [length] bytes from [from] (at its position) to [output] at
  /// [offset]; stops early at the end of [from].
  void _copyTo(SyncReader from, WindowedFile output, int offset, int length) {
    while (length > 0) {
      final chunk = from.read(length < 1 << 20 ? length : 1 << 20);
      if (chunk.isEmpty) break;
      output.writeAt(offset, chunk);
      offset += chunk.length;
      length -= chunk.length;
    }
  }

  /// Reads exactly [count] bytes, zero-padded at end of file.
  Uint8List _readFull(SyncReader raf, int count) {
    final out = Uint8List(count);
    raf.readInto(out, 0, count);
    return out;
  }
}
