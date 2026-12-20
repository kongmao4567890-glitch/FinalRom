import 'dart:io';
import 'patcher.dart';
import 'patch_io.dart';

/// PPF (Playstation Patch Format) patcher, supporting versions 1, 2 and 3.
/// Ported from UniPatcher's `PPF.java`.
///
/// PPF patches a copy of the ROM in place: the ROM is first streamed into the
/// output file, then individual chunks are overwritten at absolute offsets.
class PpfPatcher extends RomPatcher {
  PpfPatcher({
    required super.patchFile,
    required super.romFile,
    required super.outputFile,
  });

  static const List<int> _magic = [0x50, 0x50, 0x46]; // "PPF"
  static const List<int> _dizMagic = [0x2E, 0x44, 0x49, 0x5A]; // ".DIZ"

  @override
  Future<PatchReport> apply({bool ignoreChecksum = false}) async {
    final patchLen = await patchFile.length();
    if (patchLen < 61) {
      throw PatchException("Patch file is too small or corrupted.");
    }

    final version = await _getVersion();

    RandomAccessFile? patchRaf;
    RandomAccessFile? outRaf;
    List<PatchCheck> checks;
    try {
      // Seed the output with a full copy of the ROM, then patch it in place.
      final romRaf = await romFile.open(mode: FileMode.read);
      outRaf = await outputFile.open(mode: FileMode.write);
      try {
        copyWholeFileSync(romRaf, outRaf);
      } finally {
        await romRaf.close();
      }

      patchRaf = await patchFile.open(mode: FileMode.read);
      final romLength = await romFile.length();

      // Synchronous buffered I/O (see patch_io.dart): PPF patches carry one
      // record per <=255 bytes, and per-record async calls took minutes.
      final patch = SyncReader(patchRaf);
      final output = WindowedFile(outRaf);

      switch (version) {
        case 1:
          checks = _applyPpf1(patch, output, patchLen);
          break;
        case 2:
          checks = _applyPpf2(
              patch, output, patchLen, romLength, ignoreChecksum);
          break;
        case 3:
          checks = _applyPpf3(patch, output, patchLen, ignoreChecksum);
          break;
        default:
          throw PatchException("Not a valid PPF patch.");
      }
      output.flush();
    } finally {
      await patchRaf?.close();
      await outRaf?.close();
    }

    return PatchReport(format: "PPF", checks: checks);
  }

  Future<int> _getVersion() async {
    final raf = await patchFile.open(mode: FileMode.read);
    try {
      final header = await raf.read(4);
      if (header.length < 4 ||
          header[0] != _magic[0] ||
          header[1] != _magic[1] ||
          header[2] != _magic[2]) {
        return 0;
      }
      switch (header[3]) {
        case 0x31:
          return 1;
        case 0x32:
          return 2;
        case 0x33:
          return 3;
        default:
          return 0;
      }
    } finally {
      await raf.close();
    }
  }

  /// PPF v1 carries no ROM-compatibility checks.
  List<PatchCheck> _applyPpf1(
      SyncReader patch, WindowedFile output, int dataEnd) {
    patch.position = 56;
    while (patch.position < dataEnd) {
      reportProgress(patch.position, dataEnd);
      final offset = _readLEUint32(patch);
      final chunkSize = patch.readByte();
      if (chunkSize <= 0) break;
      final chunk = patch.read(chunkSize);
      output.writeAt(offset, chunk);
    }
    return const [];
  }

  List<PatchCheck> _applyPpf2(SyncReader patch, WindowedFile output,
      int patchLen, int romLength, bool ignoreChecksum) {
    patch.position = 56;
    final romSize = _readLEUint32(patch);
    if (!ignoreChecksum && romSize != romLength) {
      throw PatchException("ROM is not compatible with this patch.");
    }

    // Validate the 1 KB binary block at 0x9320.
    final patchBinaryBlock = patch.read(1024);
    final romBinaryBlock = output.readAt(0x9320, 1024);
    if (!ignoreChecksum && !_bytesEqual(patchBinaryBlock, romBinaryBlock)) {
      throw PatchException("ROM is not compatible with this patch.");
    }

    final outcome =
        ignoreChecksum ? CheckOutcome.skipped : CheckOutcome.passed;
    final checks = [
      PatchCheck("ROM size", outcome),
      PatchCheck("ROM data block", outcome),
    ];

    int dataEnd = patchLen;
    final sizeFileId = _getSizeFileId(patch, 2, patchLen);
    if (sizeFileId > 0) {
      dataEnd -= (18 + sizeFileId + 16 + 4);
    }

    patch.position = 1084;
    while (patch.position < dataEnd) {
      reportProgress(patch.position, dataEnd);
      final offset = _readLEUint32(patch);
      final chunkSize = patch.readByte();
      if (chunkSize <= 0) break;
      final chunk = patch.read(chunkSize);
      output.writeAt(offset, chunk);
    }
    return checks;
  }

  List<PatchCheck> _applyPpf3(SyncReader patch, WindowedFile output,
      int patchLen, bool ignoreChecksum) {
    patch.position = 56;
    final imageType = patch.readByte();
    final blockCheck = patch.readByte();
    final undo = patch.readByte();

    final checks = <PatchCheck>[];
    if (blockCheck == 0x01) {
      patch.position = 60;
      final patchBinaryBlock = patch.read(1024);
      final romBinaryBlock =
          output.readAt(imageType == 0x01 ? 0x80A0 : 0x9320, 1024);
      if (!ignoreChecksum && !_bytesEqual(patchBinaryBlock, romBinaryBlock)) {
        throw PatchException("ROM is not compatible with this patch.");
      }
      checks.add(PatchCheck("ROM data block",
          ignoreChecksum ? CheckOutcome.skipped : CheckOutcome.passed));
    }

    int dataEnd = patchLen;
    final sizeFileId = _getSizeFileId(patch, 3, patchLen);
    if (sizeFileId > 0) {
      dataEnd -= (18 + sizeFileId + 16 + 2);
    }

    patch.position = blockCheck == 0x01 ? 1084 : 60;
    while (patch.position < dataEnd) {
      reportProgress(patch.position, dataEnd);
      final offset = _readLEUint64(patch);
      final chunkSize = patch.readByte();
      if (chunkSize <= 0) break;
      final chunk = patch.read(chunkSize);
      if (undo == 0x01) {
        // Skip the embedded undo data that follows the patch data.
        patch.position += chunkSize;
      }
      output.writeAt(offset, chunk);
    }
    return checks;
  }

  /// Returns the size of the trailing FileID (.DIZ) block, or 0 if absent.
  int _getSizeFileId(SyncReader patch, int ppfVersion, int patchLen) {
    if (ppfVersion == 2) {
      patch.position = patchLen - 4 - 4;
    } else {
      patch.position = patchLen - 2 - 4;
    }
    final buffer = patch.read(4);
    if (!_bytesEqual(buffer, _dizMagic)) {
      return 0;
    }
    int result;
    if (ppfVersion == 2) {
      result = _readLEUint32(patch);
    } else {
      result = patch.readByte() + (patch.readByte() << 8);
    }
    if (result > 3072) result = 3072;
    return result;
  }

  int _readLEUint32(SyncReader r) {
    final b = r.read(4);
    if (b.length < 4) throw PatchException("Patch file is corrupted.");
    return b[0] | (b[1] << 8) | (b[2] << 16) | (b[3] << 24);
  }

  int _readLEUint64(SyncReader r) {
    final b = r.read(8);
    if (b.length < 8) throw PatchException("Patch file is corrupted.");
    return b[0] |
        (b[1] << 8) |
        (b[2] << 16) |
        (b[3] << 24) |
        (b[4] << 32) |
        (b[5] << 40) |
        (b[6] << 48) |
        (b[7] << 56);
  }

  bool _bytesEqual(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
