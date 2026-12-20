import 'dart:io';
import 'dart:typed_data';
import 'patcher.dart';
import 'patch_io.dart';

class IpsPatcher extends RomPatcher {
  IpsPatcher({
    required super.patchFile,
    required super.romFile,
    required super.outputFile,
  });

  @override
  Future<PatchReport> apply({bool ignoreChecksum = false}) async {
    final patchLen = await patchFile.length();
    if (patchLen < 14) {
      throw PatchException("Patch file is too small or corrupted.");
    }

    RandomAccessFile? romRaf;
    RandomAccessFile? patchRaf;
    RandomAccessFile? outRaf;
    String format = "IPS";

    try {
      romRaf = await romFile.open(mode: FileMode.read);
      patchRaf = await patchFile.open(mode: FileMode.read);
      outRaf = await outputFile.open(mode: FileMode.write);

      // Synchronous buffered I/O (see patch_io.dart): one awaited readByte per
      // patch byte made large IPS patches take minutes.
      final rom = SyncReader(romRaf);
      final patch = SyncReader(patchRaf);
      final output = SyncWriter(outRaf);

      final magic = patch.read(5);
      final isIps32 = _isIps32(magic);
      if (!isIps32 && !_isIps(magic)) {
        throw PatchException("Not a valid IPS patch.");
      }
      format = isIps32 ? "IPS32" : "IPS";

      final romSize = rom.length;
      int romPos = 0;
      int outPos = 0;

      while (true) {
        reportProgress(patch.position, patch.length);
        final offset = _readOffset(patch, isIps32);
        if (_isEOF(offset, isIps32)) {
          // Truncate or copy tail
          if (romPos < romSize) {
            final truncateOffset = _readOffset(patch, isIps32);
            int tailSize;
            if (truncateOffset != -1 && truncateOffset >= romPos) {
              tailSize = truncateOffset - romPos;
            } else {
              tailSize = romSize - romPos;
            }
            output.copyFrom(rom, tailSize);
          }
          break;
        }

        if (offset <= romSize) {
          if (outPos < offset) {
            final size = offset - outPos;
            output.copyFrom(rom, size);
            romPos += size;
            outPos += size;
          }
        } else {
          if (outPos < romSize) {
            final size = romSize - outPos;
            output.copyFrom(rom, size);
            romPos += size;
            outPos += size;
          }
          if (outPos < offset) {
            final size = offset - outPos;
            output.fill(size, 0);
            outPos += size;
          }
        }

        int b1 = patch.readByte();
        int b2 = patch.readByte();
        if (b1 == -1 || b2 == -1) break;
        int size = (b1 << 8) + b2;

        if (size == 0) { // RLE
          b1 = patch.readByte();
          b2 = patch.readByte();
          size = (b1 << 8) + b2;
          int value = patch.readByte();
          output.fill(size, value);
          outPos += size;
        } else {
          output.copyFrom(patch, size);
          outPos += size;
        }

        if (offset <= romSize) {
          if (romPos + size > romSize) {
            romPos = romSize;
          } else {
            rom.position = romPos + size;
            romPos += size;
          }
        }
      }
      output.flush();
    } finally {
      await romRaf?.close();
      await patchRaf?.close();
      await outRaf?.close();
    }

    // IPS carries no embedded checksums, so there is nothing to verify.
    return PatchReport(format: format);
  }

  bool _isIps(Uint8List magic) => 
      magic.length == 5 && magic[0]==0x50 && magic[1]==0x41 && magic[2]==0x54 && magic[3]==0x43 && magic[4]==0x48; // "PATCH"

  bool _isIps32(Uint8List magic) => 
      magic.length == 5 && magic[0]==0x49 && magic[1]==0x50 && magic[2]==0x53 && magic[3]==0x33 && magic[4]==0x32; // "IPS32"

  bool _isEOF(int offset, bool isIps32) {
    if (isIps32) return offset == 0x45454f46; // EEOF
    return offset == 0x454f46; // EOF
  }

  int _readOffset(SyncReader stream, bool isIps32) {
    int numBytes = isIps32 ? 4 : 3;
    int offset = 0;
    for (int i = 0; i < numBytes; i++) {
      int b = stream.readByte();
      if (b == -1) return -1;
      offset = (offset << 8) + b;
    }
    return offset;
  }
}
