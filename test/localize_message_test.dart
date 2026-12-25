import 'dart:io';

import 'package:final_rom/ui/localize_message.dart';
import 'package:flutter_test/flutter_test.dart';

final _chinese = RegExp(r'[\u4e00-\u9fff]');

/// Every user-visible message literal in [file], with `${...}`/`$x`
/// interpolations replaced by a number.
Iterable<String> _messages(File file) sync* {
  const literal = r"""(?:'(?:[^'\\\n]|\\.)*'|"(?:[^"\\\n]|\\.)*")""";
  final call = RegExp(
      r'(?:Exception|Error|onProgress(?:\?\.call)?|report|_log|message:|return|PatchCheck)'
      r'\s*\(?\s*(' '$literal(?:\\s*$literal)*)');
  for (final match in call.allMatches(file.readAsStringSync())) {
    final text = RegExp(literal)
        .allMatches(match[1]!)
        .map((m) => m[0]!.substring(1, m[0]!.length - 1))
        .join()
        .replaceAll(RegExp(r'\$\{[^}]*\}|\$\w+'), '1');
    if (RegExp(r'[A-Za-z]{3,}').hasMatch(text)) yield text;
  }
}

void main() {
  test('every message reported by the workers has a Chinese translation', () {
    final files = [
      for (final dir in ['lib/patcher', 'lib/src', 'lib/switch'])
        ...Directory(dir).listSync().whereType<File>(),
      File('lib/services/chd_worker.dart'),
      File('lib/services/nsz_worker.dart'),
      File('lib/services/crypto_worker.dart'),
      File('lib/services/nsp_merge_worker.dart'),
      File('lib/services/nsp_unmerge_worker.dart'),
      File('lib/ui/nsz_benchmark_screen.dart'),
    ];
    final found = {for (final f in files) ..._messages(f)};
    expect(found.length, greaterThan(100));
    final missing = found
        .where((m) => toChineseMessage(m) == m && !_chinese.hasMatch(m))
        // Patch format names stay as they are.
        .where((m) => !RegExp(r'^(?:[A-Z]{3}(?:32)?|xdelta)$').hasMatch(m))
        // cryptoMethodName() results, only shown inside "Encryption Method".
        .where((m) => !m.startsWith('Key 0x'))
        .toList();
    expect(missing, isEmpty);
  });

  test('exception prefixes, details and progress figures', () {
    expect(toChineseMessage('Unable to open the patch file.'), '无法打开补丁文件。');
    expect(toChineseMessage('FormatException: Invalid HFS0 magic.'),
        'HFS0 文件头标识无效。');
    expect(
        toChineseMessage(
            'Unable to open the input file.: No such file or directory'),
        '无法打开输入文件。（找不到文件或文件夹）');
    expect(toChineseMessage('chdman failed with error code -9.: Codec error'),
        'chdman 失败，错误代码 -9。（编解码错误）');
    expect(toChineseMessage('Partition 0 RomFS: Decrypting: 16 / 512 mb'),
        '分区 0 RomFS：正在解密 16 / 512 MB');
    expect(
        toChineseMessage("PathNotFoundException: Cannot open file, path = "
            "'D:\\游戏\\a.nsp' (OS Error: 系统找不到指定的文件。, errno = 2)"),
        r'文件操作失败：D:\游戏\a.nsp（系统找不到指定的文件。，错误码 2）');
  });

  test('unknown text is shown unchanged', () {
    expect(toChineseMessage('Something else'), 'Something else');
  });
}
