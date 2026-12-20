import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:final_rom/patcher/ips_patcher.dart';
import 'package:final_rom/patcher/patch_io.dart';

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('patch_io_test');
  });

  tearDown(() async {
    await tempDir.delete(recursive: true);
  });

  test('IPS with many records is applied correctly and reports progress',
      () async {
    final random = Random(42);
    final rom = Uint8List.fromList(
        List.generate(2 * 1024 * 1024, (_) => random.nextInt(256)));
    final expected = Uint8List.fromList(rom);

    // 20k records of 8 bytes, every 64 bytes. With per-byte async reads this
    // used to take far too long for large patches.
    final patch = BytesBuilder()..add('PATCH'.codeUnits);
    for (int i = 0; i < 20000; i++) {
      final offset = i * 64;
      final data = List.generate(8, (_) => random.nextInt(256));
      patch
        ..add([(offset >> 16) & 0xFF, (offset >> 8) & 0xFF, offset & 0xFF])
        ..add([0, 8])
        ..add(data);
      expected.setRange(offset, offset + 8, data);
    }
    patch.add('EOF'.codeUnits);

    final romFile = File('${tempDir.path}/rom.bin')..writeAsBytesSync(rom);
    final patchFile = File('${tempDir.path}/p.ips')
      ..writeAsBytesSync(patch.toBytes());
    final outFile = File('${tempDir.path}/out.bin');

    final progress = <double>[];
    await (IpsPatcher(
      patchFile: patchFile,
      romFile: romFile,
      outputFile: outFile,
    )..onProgress = progress.add)
        .apply();

    expect(outFile.readAsBytesSync(), expected);
    expect(progress, isNotEmpty);
    expect(progress.every((p) => p >= 0 && p <= 1), isTrue);
  });

  test('WindowedFile writes across windows and past the end of the file',
      () async {
    final file = File('${tempDir.path}/w.bin');
    // Same setup as the patchers: open for writing, seed, then patch in place.
    final raf = file.openSync(mode: FileMode.write);
    try {
      raf.writeFromSync(List.filled(100, 1));
      final w = WindowedFile(raf, windowSize: 16);
      w.writeAt(10, [2, 2, 2, 2, 2, 2, 2, 2, 2, 2]); // spans two windows
      w.writeAt(150, [3, 3]); // past EOF: gap must read back as zeros
      w.writeAt(0, [4]);
      expect(w.readAt(8, 4), [1, 1, 2, 2]);
      w.flush();
    } finally {
      raf.closeSync();
    }

    final bytes = file.readAsBytesSync();
    expect(bytes.length, 152);
    expect(bytes[0], 4);
    expect(bytes.sublist(10, 20), List.filled(10, 2));
    expect(bytes.sublist(20, 100), List.filled(80, 1));
    expect(bytes.sublist(100, 150), List.filled(50, 0));
    expect(bytes.sublist(150), [3, 3]);
  });
}
