import 'package:flutter/widgets.dart';

/// Translates a message produced below the UI layer (patchers, 3DS/Switch code,
/// the native chdman wrapper, benchmark log) for display.
///
/// That code runs in background isolates without access to `AppLocalizations`
/// and reports plain English text. For Chinese the known messages are mapped
/// here; other languages, and any text not listed, are shown unchanged so no
/// detail is ever lost.
String localizeMessage(BuildContext context, String message) =>
    Localizations.localeOf(context).languageCode == 'zh'
        ? toChineseMessage(message)
        : message;

/// Prefixes that `toString()` puts in front of the actual message.
final RegExp _exceptionPrefix = RegExp(
    r'^(?:Exception|FormatException|ThreeDsCryptoException|SwitchKeysException'
    r'|Invalid argument\(s\)|Bad state|Unsupported operation): ');

String toChineseMessage(String message) {
  final text = message.replaceFirst(_exceptionPrefix, '');
  final exact = _exact[text];
  if (exact != null) return exact;
  for (final (pattern, build) in _patterns) {
    final match = pattern.firstMatch(text);
    if (match != null) return build(match);
  }
  return message;
}

const String _badApsPatch = '不是有效的 APS 补丁。';
const String _smallPatch = '补丁文件过小或已损坏。';
const String _corruptPatch = '补丁文件已损坏。';
const String _badXci = '不是有效的 XCI 文件（文件头标识错误）。';
const String _badPfs0 = '不是有效的 NSP/PFS0 文件（文件头标识错误）。';

const Map<String, String> _exact = {
  // Patching.
  'Not a valid APS patch.': _badApsPatch,
  'Not a valid BPS patch.': '不是有效的 BPS 补丁。',
  'Not a valid DPS patch.': '不是有效的 DPS 补丁。',
  'Not a valid EBP patch.': '不是有效的 EBP 补丁。',
  'Not a valid IPS patch.': '不是有效的 IPS 补丁。',
  'Not a valid PPF patch.': '不是有效的 PPF 补丁。',
  'Not a valid UPS patch.': '不是有效的 UPS 补丁。',
  'Patch file is too small or corrupted.': _smallPatch,
  'Patch file is corrupted.': _corruptPatch,
  'Patch file is corrupted (CRC mismatch).': '补丁文件已损坏（CRC 校验不一致）。',
  'ROM is not compatible with this patch.':
      'ROM 与此补丁不匹配，请确认使用的是补丁要求的 ROM 版本。',
  'Wrong checksum after patching.': '打补丁后的文件校验值不正确。',
  'XDelta1 patches are not supported.': '不支持 XDelta1 格式的补丁。',
  'Unable to open the patch file.': '无法打开补丁文件。',
  'Unable to open the ROM file.': '无法打开 ROM 文件。',
  'Unable to open the output file.': '无法创建输出文件，请检查输出位置是否可写。',
  'The native xdelta3 library could not be loaded on this device.':
      '此设备无法加载 xdelta3 组件。',
  // Patch report rows.
  'ROM (CRC16)': 'ROM（CRC16）',
  'ROM header': 'ROM 文件头',
  'ROM size': 'ROM 大小',
  'ROM data block': 'ROM 数据块',
  'Patch (CRC32)': '补丁（CRC32）',
  'Source ROM (CRC32)': '源 ROM（CRC32）',
  'Output (CRC32)': '输出文件（CRC32）',
  'VCDIFF integrity': 'VCDIFF 完整性',
  // CHD.
  'Extracting a CD CHD requires outputBinPath.': '解压 CD 格式的 CHD 需要指定 .bin 输出路径。',
  'Unable to open the input file.': '无法打开输入文件。',
  'The input is not a valid CD image / CHD.': '输入文件不是有效的光盘镜像或 CHD。',
  'The output file already exists.': '输出文件已存在。',
  'A CHD codec error occurred.': 'CHD 编解码出错。',
  'chdman failed with an internal error.': 'chdman 内部错误。',
  'CHD support is not built. Vendor the MAME chd sources into '
      'packages/chdman_ffi/src/chd and rebuild.': '此版本未包含 CHD 功能。',
  'no tracks found in input; a .bin needs its .cue sheet':
      '输入文件中没有找到音轨或数据轨；.bin 需要配套的 .cue 文件',
  'unknown native exception': '未知的底层错误',
  'input is not a DVD CHD': '输入文件不是 DVD 格式的 CHD',
  'CHD reports a zero hunk size': 'CHD 的数据块大小为零',
  'failed to write the output image': '写入输出镜像失败',
  'File not open': '文件未打开',
  'File already open': '文件已打开',
  'Invalid file': '无效的文件',
  'Invalid data': '无效的数据',
  'Requires parent': '需要父 CHD 文件',
  'File not writeable': '文件不可写',
  'Codec error': '编解码错误',
  'Invalid parent': '父 CHD 文件无效',
  'Hunk out of range': '数据块超出范围',
  'Decompression error': '解压错误',
  'Compression error': '压缩错误',
  "Can't verify file": '无法校验文件',
  "Can't find metadata": '找不到元数据',
  'Invalid metadata size': '元数据大小无效',
  'Mismatched DIFF and CHD or unsupported CHD version': '差分文件与 CHD 不匹配，或 CHD 版本不受支持',
  'Incomplete verify': '校验未完成',
  'Invalid metadata': '元数据无效',
  'Unsupported format': '不支持的格式',
  'Unknown compression type': '未知的压缩类型',
  'No such file or directory': '找不到文件或文件夹',
  'Permission denied': '没有访问权限',
  'No space left on device': '磁盘空间不足',
  // 3DS.
  '3DS keys path is not set.': '尚未设置 3DS 密钥文件。',
  'Not a 3DS Rom?': '这似乎不是 3DS ROM。',
  'Missing required keys (slot0x18KeyX, slot0x1BKeyX, slot0x25KeyX, slot0x2CKeyX) in 3dskeys.txt':
      '3DS 密钥文件缺少必需的密钥（slot0x18KeyX、slot0x1BKeyX、slot0x25KeyX、slot0x2CKeyX）',
  'Already decrypted — no new file created': '已是解密状态，未生成新文件',
  'Encryption Method: Zero Key': '加密方式：零密钥',
  'Done...': '完成',
  'Done': '完成',
  // Switch.
  'Compressing requires a prod.keys file.': '压缩需要 prod.keys 文件。',
  'Merging needs at least two NSP inputs.': '合并至少需要两个 NSP 文件。',
  'XTS header key must be 32 bytes.': 'XTS 头密钥必须为 32 字节。',
  'XTS input must be a multiple of the sector size.': 'XTS 输入长度必须是扇区大小的整数倍。',
  'AES-ECB unwrap expects 16-byte key and block.': 'AES-ECB 解密需要 16 字节的密钥和数据块。',
  'CNMT body shorter than its fixed header.': 'CNMT 数据不完整（短于固定文件头）。',
  'CNMT content table runs past the buffer.': 'CNMT 内容表超出数据范围。',
  'Invalid HFS0 magic.': 'HFS0 文件头标识无效。',
  'HFS0 header buffer is too small for string table.': 'HFS0 文件头过小，放不下文件名表。',
  'Unexpected end of file in Hfs0Reader.': '读取 HFS0 时文件意外结束。',
  'Ticket is too small to be valid.': 'Ticket 过小，无效。',
  'Ticket body too short.': 'Ticket 数据过短。',
  'Reading NCA headers': '正在读取 NCA 文件头',
  'No meta (.cnmt) NCA found — is this a valid merged NSP?':
      '没有找到元数据（.cnmt）NCA，请确认这是有效的合并版 NSP。',
  'Meta NCA PFS0 contains no .cnmt file.': '元数据 NCA 中没有 .cnmt 文件。',
  'NCA header did not decrypt to a valid magic (wrong header_key?).':
      'NCA 文件头解密失败，prod.keys 中的 header_key 可能不正确。',
  'NCA uses titlekey crypto but no ticket was provided.':
      '此 NCA 使用 titlekey 加密，但没有找到对应的 ticket。',
  'Missing NCZSECTN magic (not an NCZ?).': '缺少 NCZSECTN 标识，可能不是 NCZ 文件。',
  'PFS0 buffer shorter than its fixed header.': 'PFS0 数据不完整（短于固定文件头）。',
  'Not a PFS0 container (bad magic).': _badPfs0,
  'PFS0 header/table runs past the buffer.': 'PFS0 文件头或文件表超出数据范围。',
  'Unexpected end of source file.': '源文件意外结束。',
  'Unexpected end of PFS0 file.': 'PFS0 文件意外结束。',
  'Unexpected end of archive while reading.': '读取时文件意外结束。',
  'Unexpected end of file while reading.': '读取时文件意外结束。',
  'Not a valid XCI container (bad header magic).': _badXci,
  'Secure partition not found in XCI.': 'XCI 中没有找到 secure 分区。',
  'Unexpected end of XCI/HFS0 file.': 'XCI/HFS0 文件意外结束。',
  // NSZ benchmark log.
  'Starting NSZ benchmark run...': '开始 NSZ 性能测试……',
  'Benchmark complete!': '测试完成！',
  'Cleaned up temporary output file.': '已清理临时输出文件。',
  'Benchmark run cancelled by user.': '测试已被用户取消。',
  'Settings reset to defaults (1 Thread, 2 MB Chunk, Parallel NCA).':
      '已恢复默认设置（1 线程、2 MB 分块、并行处理 NCA）。',
  'Unknown error': '未知错误',
};

String _onOff(String value) => value == 'true' ? '开' : '关';

String _cryptVerb(String verb) => verb == 'Encrypting' ? '加密' : '解密';

final List<(RegExp, String Function(RegExpMatch))> _patterns = [
  // Patching.
  (RegExp(r'^Unknown patch format: (.*)$'), (m) => '未知的补丁格式：${m[1]}'),
  (
    RegExp(r'^Failed to load the native xdelta3 library: (.*)$', dotAll: true),
    (m) => '加载 xdelta3 组件失败：${m[1]}'
  ),
  (
    RegExp(r'^xdelta3 failed with error code (.*)\.$'),
    (m) => 'xdelta3 打补丁失败，错误代码 ${m[1]}。'
  ),
  // CHD: a bare code, or a known message followed by the native detail.
  (
    RegExp(r'^chdman failed with error code (-?\d+)\.(?:: (.*))?$'),
    (m) => 'chdman 失败，错误代码 ${m[1]}。'
        '${m[2] == null ? '' : '（${toChineseMessage(m[2]!)}）'}'
  ),
  (
    RegExp(r'^((?:Unable|The|A|chdman) .*?\.): (.*)$', dotAll: true),
    (m) => '${toChineseMessage(m[1]!)}（${toChineseMessage(m[2]!)}）'
  ),
  // 3DS progress.
  (
    RegExp(r'^Trimmed padding: (\d+) -> (\d+) bytes$'),
    (m) => '已裁剪填充数据：${m[1]} -> ${m[2]} 字节'
  ),
  (
    RegExp(r'^Encryption Method: (?:Key )?(.*)$'),
    (m) => '加密方式：密钥 ${m[1]}'
  ),
  (
    RegExp(r'^Partition (\d+) Not found\.\.\. Skipping\.\.\.$'),
    (m) => '分区 ${m[1]}：不存在，已跳过'
  ),
  (
    RegExp(r'^Partition (\d+) Unable to read partition flags\.\.\. Skipping\.\.\.$'),
    (m) => '分区 ${m[1]}：无法读取分区标志，已跳过'
  ),
  (
    RegExp(r'^Partition (\d+): Already (Encrypted|Decrypted)\?\.\.\.$'),
    (m) => '分区 ${m[1]}：似乎已${m[2] == 'Encrypted' ? '加密' : '解密'}'
  ),
  (
    RegExp(r'^Partition (\d+) Unable to read NCCH header$'),
    (m) => '分区 ${m[1]}：无法读取 NCCH 文件头'
  ),
  (
    RegExp(r'^Partition (\d+) (\w+): No Data\.\.\. Skipping\.\.\.$'),
    (m) => '分区 ${m[1]} ${m[2]}：没有数据，已跳过'
  ),
  (
    RegExp(r'^Partition (\d+) ExeFS: (Encrypting|Decrypting): ExeFS Filename Table$'),
    (m) => '分区 ${m[1]} ExeFS：正在${_cryptVerb(m[2]!)}文件名表'
  ),
  (
    RegExp(r'^Partition (\d+) (\w+): (Encrypting|Decrypting): (\.code\.\.\. )?'
        r'(\d+) / (\d+) mb(?:\.\.\.)?( Done!?)?$'),
    (m) => '分区 ${m[1]} ${m[2]}：正在${_cryptVerb(m[3]!)}'
        '${m[4] == null ? '' : ' .code'} ${m[5]} / ${m[6]} MB'
        '${m[7] == null ? '' : '，完成'}'
  ),
  (
    RegExp(r'^Partition (\d+) (\w+): (Encrypting|Decrypting): (.*)$'),
    (m) => '分区 ${m[1]} ${m[2]}：正在${_cryptVerb(m[3]!)} ${m[4]}'
  ),
  // Switch.
  (
    RegExp(r'^prod\.keys file not found at "(.*)"\.$'),
    (m) => '找不到 prod.keys 文件：${m[1]}'
  ),
  (RegExp(r'^Missing key "(.*)" in prod\.keys\.$'), (m) => 'prod.keys 中缺少密钥 ${m[1]}。'),
  (RegExp(r'^Invalid key-area index (.*)\.$'), (m) => '无效的密钥区索引 ${m[1]}。'),
  (RegExp(r'^Unknown ticket signature type: (.*)$'), (m) => '未知的 ticket 签名类型：${m[1]}'),
  (
    RegExp(r'^HFS0 Header size \((.*)\) exceeds reserved size \((.*)\)\.$'),
    (m) => 'HFS0 文件头大小（${m[1]}）超过预留大小（${m[2]}）。'
  ),
  (
    RegExp(r'^Corrupted NCZBLOCK header: block size exponent (.*) out of range (.*)\.$'),
    (m) => 'NCZBLOCK 文件头已损坏：块大小指数 ${m[1]} 超出范围 ${m[2]}。'
  ),
  (
    RegExp(r'^PFS0 entry (.*) data range (.*) is outside the (.*)-byte buffer\.$'),
    (m) => 'PFS0 第 ${m[1]} 项的数据范围 ${m[2]} 超出文件大小（${m[3]} 字节）。'
  ),
  (RegExp(r'^Parsing CNMT (.*)$'), (m) => '正在解析 CNMT ${m[1]}'),
  (RegExp(r'^Writing merged NSP (.*)$'), (m) => '正在写入合并后的 NSP ${m[1]}'),
  (RegExp(r'^Decompressing (.*)$'), (m) => '正在解压 ${m[1]}'),
  (RegExp(r'^Compressing (.*)$'), (m) => '正在压缩 ${m[1]}'),
  (RegExp(r'^Copying (.*)$'), (m) => '正在复制 ${m[1]}'),
  (RegExp(r'^Reading (.*)$'), (m) => '正在读取 ${m[1]}'),
  (RegExp(r'^Writing (.*)$'), (m) => '正在写入 ${m[1]}'),
  // NSZ benchmark log.
  (RegExp(r'^Input File: (.*)$'), (m) => '输入文件：${m[1]}'),
  (RegExp(r'^Keys File: (.*)$'), (m) => '密钥文件：${m[1]}'),
  (RegExp(r'^Threads: (.*)$'), (m) => '线程数：${m[1] == 'Auto' ? '自动' : m[1]}'),
  (RegExp(r'^Chunk Size: (.*)$'), (m) => '分块大小：${m[1]}'),
  (RegExp(r'^Parallel NCA: (.*)$'), (m) => '并行处理 NCA：${_onOff(m[1]!)}'),
  (RegExp(r'^Time taken: (.*) seconds$'), (m) => '用时：${m[1]} 秒'),
  (RegExp(r'^Original size: (.*)$'), (m) => '原始大小：${m[1]}'),
  (RegExp(r'^Compressed size: (.*)$'), (m) => '压缩后大小：${m[1]}'),
  (
    RegExp(r'^Failed to delete temporary output file: (.*)$', dotAll: true),
    (m) => '删除临时输出文件失败：${toChineseMessage(m[1]!)}'
  ),
  (RegExp(r'^ERROR: (.*)$', dotAll: true), (m) => '错误：${toChineseMessage(m[1]!)}'),
  (RegExp(r'^NSP file set via drag & drop: (.*)$'), (m) => '已拖入 NSP 文件：${m[1]}'),
  (RegExp(r'^Keys file set via drag & drop: (.*)$'), (m) => '已拖入密钥文件：${m[1]}'),
  (RegExp(r'^Unsupported file dropped: (.*)$'), (m) => '不支持拖入的文件：${m[1]}'),
  (
    RegExp(r'^Restored settings from run: (.*)% savings, (.*)s$'),
    (m) => '已恢复该次测试的设置：节省 ${m[1]}%，用时 ${m[2]} 秒'
  ),
  // dart:io errors; the OS part is already in the system language on Windows.
  (
    RegExp(r"^(?:FileSystemException|Path\w+Exception): .*?, path = '(.*?)'"
        r'(?: \(OS Error: (.*?), errno = (\d+)\))?$', dotAll: true),
    (m) => '文件操作失败：${m[1]}'
        '${m[2] == null ? '' : '（${toChineseMessage(m[2]!.trim())}，错误码 ${m[3]}）'}'
  ),
];
