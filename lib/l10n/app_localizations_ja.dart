// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Final ROM';

  @override
  String get tabSingleFile => '単一ファイル';

  @override
  String get tabThreeDs => '3DS';

  @override
  String get tabBatchMode => 'バッチモード';

  @override
  String get tabPatcher => 'パッチャー';

  @override
  String get tabHasher => 'ハッシュ';

  @override
  String get btnDecrypt => '復号';

  @override
  String get btnEncrypt => '暗号化';

  @override
  String get btnCancel => 'キャンセル';

  @override
  String get btnClearQueue => 'クリア';

  @override
  String get btnBrowse => '参照';

  @override
  String get btnBrowseFolder => 'フォルダ';

  @override
  String get settingsTitle => '設定';

  @override
  String get trimPadding => '末尾のパディングを除去（復号）';

  @override
  String get trimPaddingDesc => 'ファイル末尾の空の0xFFパディングを削除して容量を節約します。';

  @override
  String get outputHandling => '出力の扱い';

  @override
  String get outputHandlingNewFile => '新しいファイルを作成';

  @override
  String get outputHandlingOverwrite => '元のファイルを上書き（破壊的）';

  @override
  String get outputLocation => '出力先';

  @override
  String get outputLocationNextToSource => '元ファイルの隣';

  @override
  String get outputLocationCustom => 'カスタムフォルダ';

  @override
  String get outputLocationAppDocs => 'デバイスフォルダ（アプリ保存領域）';

  @override
  String get conflictBehavior => '出力が存在する場合';

  @override
  String get conflictAsk => '確認する';

  @override
  String get conflictOverwrite => '上書き';

  @override
  String get conflictRename => '自動リネーム';

  @override
  String get parallelism => '並列処理数';

  @override
  String get parallelismDesc => '同時に処理するファイル数';

  @override
  String get themeMode => '外観';

  @override
  String get themeSystem => 'システム既定';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get dynamicColor => 'Material You のダイナミックカラーを使用';

  @override
  String get language => '言語';

  @override
  String get languageSystem => 'システム既定';

  @override
  String get statusIdle => '待機中';

  @override
  String get statusDone => '完了';

  @override
  String get statusError => 'エラー';

  @override
  String get statusSaving => '保存中...';

  @override
  String statusFileSelected(String size) {
    return '$size MiB';
  }

  @override
  String trimMessage(String saved) {
    return '$saved バイトのパディングを除去しました';
  }

  @override
  String batchSummary(int success, int failed, String time) {
    return '成功 $success 件、失敗 $failed 件（$time 秒）';
  }

  @override
  String batchProgress(int current, int total) {
    return '$total 件中 $current 件を処理';
  }

  @override
  String get errNoFileSelected => 'ファイルが選択されていません';

  @override
  String get errOutputFolderNotSelected => '出力フォルダが選択されていません';

  @override
  String get confirmOverwriteTitle => '元のファイルを上書きしますか？';

  @override
  String get confirmOverwriteContent => '元の ROM ファイルを破壊的に上書きします。続行してもよろしいですか？';

  @override
  String get btnYes => 'はい';

  @override
  String get btnNo => 'いいえ';

  @override
  String get errInvalidRom => '無効な 3DS ROM';

  @override
  String get fileConflictTitle => 'ファイルは既に存在します';

  @override
  String fileConflictContent(String filename) {
    return 'ファイル $filename は既に存在します。どうしますか？';
  }

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get actionOverwrite => '上書き';

  @override
  String get actionRename => 'リネーム';

  @override
  String queueFileProgress(int current, int total) {
    return 'ファイル $current / $total';
  }

  @override
  String queueDoneSummary(int ok, int total) {
    return '$total 件中 $ok 件完了';
  }

  @override
  String queueFailuresSummary(int failed, int total) {
    return '$total 件中 $failed 件失敗';
  }

  @override
  String get aboutTitle => '情報';

  @override
  String get aboutContent => 'このアプリは完全にオフラインで動作し、個人データを一切収集しません。';

  @override
  String get dragDropHintSingle => '.3ds ROM ファイルをここにドロップ';

  @override
  String get dragDropHintBatch => '.3ds ROM ファイルをここにドロップ';

  @override
  String get dragDropHintRom => 'ROM ファイルをここにドロップ';

  @override
  String get dragDropHintPatch => 'パッチファイルをここにドロップ';

  @override
  String get dragDropHintHash => 'ハッシュを計算するファイルをここにドロップ';

  @override
  String get dragDropOnly3ds => '.3ds ファイルのみ対応しています';

  @override
  String get dragDropSubtext => 'マウスを離してドロップ';

  @override
  String get romFile => 'ベース ROM ファイル';

  @override
  String get patchFile =>
      'パッチファイル (.ips, .ups, .bps, .ppf, .aps, .ebp, .dps, .xdelta)';

  @override
  String get btnBrowseRom => 'ROM を参照';

  @override
  String get btnBrowsePatch => 'パッチを参照';

  @override
  String get btnPatch => 'パッチを適用';

  @override
  String get errNoPatchSelected => 'パッチが選択されていません';

  @override
  String get statusPatching => 'パッチを適用中...';

  @override
  String get fileToHash => 'ハッシュ対象ファイル';

  @override
  String get statusHashing => 'ハッシュを計算中...';

  @override
  String get ignoreChecksum => 'チェックサムを無視';

  @override
  String get ignoreChecksumSubtitle => 'ROM とパッチの検証をスキップ';

  @override
  String get errUnsupportedPatch => '対応していないパッチ形式';

  @override
  String patchReportFormat(String format) {
    return '形式: $format';
  }

  @override
  String get patchReportNoChecksums => 'この形式には検証用の埋め込みチェックサムがありません。';

  @override
  String get checkOutcomePassed => '合格';

  @override
  String get checkOutcomeSkipped => 'スキップ';

  @override
  String get tabChd => 'CHD';

  @override
  String get tabSwitch => 'Switch';

  @override
  String get chdCreate => 'CHD を作成';

  @override
  String get chdExtract => 'CHD を展開';

  @override
  String get btnCreate => '作成';

  @override
  String get btnExtract => '展開';

  @override
  String get btnMerge => '結合';

  @override
  String get btnUnmerge => '分割';

  @override
  String get btnCompress => '圧縮';

  @override
  String get btnDecompress => '展開';

  @override
  String get chdCreateHint => '.cue または .iso ファイルをここにドロップ';

  @override
  String get chdExtractHint => '.chd ファイルをここにドロップ';

  @override
  String get chdDiscType => 'ディスクの種類';

  @override
  String get chdDiscTypeCd => 'CD';

  @override
  String get chdDiscTypeDvd => 'DVD';

  @override
  String get chdBinNeedsCue => '.bin は生のトラックです。代わりに対応する .cue シートを追加してください。';

  @override
  String get switchMergeTab => '結合';

  @override
  String get switchSplitTab => '分割';

  @override
  String get switchCompressTab => 'NSZ に圧縮';

  @override
  String get switchDecompressTab => '展開';

  @override
  String get switchMergeHint => 'ベースとアップデートの .nsp / .xci ファイルをここにドロップ';

  @override
  String get switchUnmergeHint => '結合済みの .nsp ファイルをここにドロップ';

  @override
  String get switchCompressHint => '.nsp ファイルをここにドロップ';

  @override
  String get switchDecompressHint => '.nsz ファイルをここにドロップ';

  @override
  String get switchKeysRequired => '圧縮には prod.keys が必要です';

  @override
  String get keysFile => 'prod.keys ファイル';

  @override
  String get btnBrowseKeys => 'キーを参照';

  @override
  String get compressionLevel => '圧縮レベル';

  @override
  String get statusCompressing => '圧縮中...';

  @override
  String get statusExtracting => '展開中...';

  @override
  String get statusMerging => '結合中...';

  @override
  String get statusUnmerging => '分割中...';

  @override
  String get statusDecompressing => '展開中...';

  @override
  String unmergeSavedMessage(int count, String dir) {
    return '$count 個の NSP ファイルを $dir に書き出しました';
  }

  @override
  String unmergeMissingNcaWarning(int count) {
    return '$count 個のタイトルが、ソース NSP に存在しない NCA を参照しています';
  }

  @override
  String get patchCompatibilityChecking => 'ROM の互換性を確認中...';

  @override
  String get patchCompatibilityCompatible => 'パッチは選択した ROM と互換性があります';

  @override
  String get patchCompatibilityIncompatible =>
      '警告: ROM のチェックサムが一致しません。このパッチは互換性がない可能性があります。';

  @override
  String get patchCompatibilityUnverifiable => 'このパッチ形式は事前検証に対応していません';

  @override
  String get btnShare => '共有';

  @override
  String savedToFile(String name) {
    return '保存しました: $name';
  }

  @override
  String get alreadyDecryptedMessage => '既に復号済み — 新しいファイルは作成されませんでした';

  @override
  String get clearCache => 'キャッシュを消去';

  @override
  String get clearCacheSubtitle => '一時ファイルとキャッシュを削除';

  @override
  String get cacheCleared => 'キャッシュを消去しました';

  @override
  String get btnSave => '保存';

  @override
  String get btnShowInFolder => 'フォルダで表示';

  @override
  String get statusCancelling => 'キャンセル中…';

  @override
  String get errInvalidFileType => '選択した操作に対して無効なファイル形式です';

  @override
  String get keysRequired3ds => 'この操作には 3dskeys.txt が必要です';

  @override
  String copiedToClipboard(String label) {
    return '$label をクリップボードにコピーしました';
  }

  @override
  String get chdCodecsTitle => '圧縮コーデック';

  @override
  String get chdCodecsHelper => 'カンマ区切り: cdlz, cdzl, cdfl, cdzs, none';

  @override
  String get chdHunkTitle => 'ハンクサイズ（バイト）';

  @override
  String get chdHunkHelper => 'デフォルトの場合は空欄';

  @override
  String get headingAppearance => 'Appearance & Localization';

  @override
  String get headingProcessing => 'Processing Options';

  @override
  String get headingPerformance => 'Performance';

  @override
  String get heading3ds => '3DS Options';

  @override
  String get headingPatcher => 'Patcher Options';

  @override
  String get headingChd => 'CHD Options';

  @override
  String get headingSwitch => 'Switch Options';

  @override
  String get headingSystem => 'System & About';

  @override
  String get themeAccentColor => 'Theme Accent Color';

  @override
  String get themeAccentColorDesc =>
      'Choose a custom seed color for the app theme';

  @override
  String get performancePreset => 'Performance preset';

  @override
  String get presetWeak => 'Weak device';

  @override
  String get presetBalanced => 'Balanced';

  @override
  String get presetHigh => 'High performance';

  @override
  String get presetCustom => 'Custom';

  @override
  String get presetWeakDesc =>
      'Low RAM/CPU use for entry-level phones; caps parallelism.';

  @override
  String get presetBalancedDesc =>
      'Sensible balance of speed and resource use for most devices.';

  @override
  String get presetHighDesc =>
      'Uses all CPU cores for fastest conversions on desktops/strong phones.';

  @override
  String get presetCustomDesc => 'Use the individual values set below.';

  @override
  String get presetTunedNote =>
      'Tuned automatically per ROM — the manual values below are ignored.';

  @override
  String get compressionCodecsCustom => 'Custom…';

  @override
  String get cpuThreads => 'CPU threads (-np)';

  @override
  String get allCores => 'All available cores';

  @override
  String threadCount(int count) {
    return '$count thread(s)';
  }

  @override
  String get hunkSize => 'Hunk size (-hs)';

  @override
  String get hunkSizeDefault => 'Default';

  @override
  String get zstdThreads => 'Zstandard threads';

  @override
  String get zstdThreadsDefault => 'Default (cores - 2)';

  @override
  String get ioChunkSize => 'I/O Chunk Size';

  @override
  String ioChunkSizeUnit(int size) {
    return '$size MB';
  }

  @override
  String get parallelNca => 'Parallel NCA Compression';

  @override
  String get parallelNcaDesc =>
      'Compress multiple NCAs in parallel using isolates';

  @override
  String get nszBenchmark => 'NSZ Performance Benchmark';

  @override
  String get nszBenchmarkDesc => 'Test and compare NSZ compression settings';

  @override
  String get exportLogs => 'Export App Logs';

  @override
  String get exportLogsDesc => 'Export logs to help debug issues';

  @override
  String logsExported(String path) {
    return 'Logs exported from $path';
  }

  @override
  String get noLogsYet => 'No logs available yet';

  @override
  String get credits => 'Credits & Acknowledgments';

  @override
  String get creditsSubtitle => 'View open source licenses';

  @override
  String get close => 'Close';

  @override
  String get allFilesAccess => 'All-files storage access';

  @override
  String get allFilesGranted =>
      'Granted — the app can read and write ROMs anywhere on the device.';

  @override
  String get allFilesRequired =>
      'Required to read and write ROMs outside the app folder.';

  @override
  String get granted => 'Granted';

  @override
  String get grant => 'Grant';

  @override
  String get bmTitle => 'NSZ Performance Benchmark';

  @override
  String get bmSetupFiles => '1. Setup Files';

  @override
  String get bmInputNsp => 'Input NSP File';

  @override
  String get bmInputNspHint => 'Select an NSP game file to compress';

  @override
  String get bmKeysFile => 'prod.keys File';

  @override
  String get bmKeysFileHint => 'Select prod.keys keys file';

  @override
  String get bmConfigureParams => '2. Configure Parameters';

  @override
  String get bmReset => 'Reset';

  @override
  String get bmZstdThreads => 'Zstandard Threads';

  @override
  String get bmZstdDefault => 'Default (cores - 2)';

  @override
  String get bmZstdAuto => 'Auto';

  @override
  String get bmIoChunkSize => 'I/O Chunk Size';

  @override
  String get bmParallelNca => 'Parallel NCA Compression';

  @override
  String get bmParallelNcaDesc =>
      'Compress multiple NCAs in parallel background isolates';

  @override
  String get bmStartBenchmark => 'Start Benchmark';

  @override
  String get bmCancelBenchmark => 'Cancel Benchmark';

  @override
  String get bmStatusIdle => 'Idle';

  @override
  String get bmStatusInitializing => 'Initializing...';

  @override
  String get bmStatusCompleted => 'Completed successfully!';

  @override
  String get bmStatusFailed => 'Failed';

  @override
  String get bmStatusCancelled => 'Cancelled';

  @override
  String get bmResults => 'Benchmark Results';

  @override
  String get bmCopyReport => 'Copy Report';

  @override
  String get bmReportCopied => 'Benchmark report copied to clipboard';

  @override
  String get bmTotalTime => 'Total Time';

  @override
  String get bmOriginalSize => 'Original Size';

  @override
  String get bmCompressedSize => 'Compressed Size';

  @override
  String get bmSavingsRatio => 'Savings Ratio';

  @override
  String get bmLog => 'Log';

  @override
  String get bmCopy => 'Copy';

  @override
  String get bmLogCopied => 'Log copied to clipboard';

  @override
  String get bmTerminalIdle => 'Terminal idle. Press Start Benchmark.';

  @override
  String get bmHistory => 'Benchmark History';

  @override
  String get bmHistoryClear => 'Clear';

  @override
  String bmSavingsPercent(num percent) {
    return '$percent% savings';
  }

  @override
  String bmDurationIn(int seconds) {
    return 'in ${seconds}s';
  }

  @override
  String bmConfigLine(String config) {
    return 'Config: $config';
  }

  @override
  String get bmParallel => 'Parallel';

  @override
  String get bmSequential => 'Sequential';

  @override
  String get bmReuseSettings => 'Reuse settings from this run';

  @override
  String bmSystemInfo(String os, String version, int cores) {
    return 'System: $os ($version) • $cores CPU Cores';
  }

  @override
  String bmEtaRemaining(int seconds) {
    return '${seconds}s remaining';
  }

  @override
  String bmStatusPrefix(String status) {
    return 'Status: $status';
  }

  @override
  String get bmSelectBothFiles =>
      'Please select both input file and keys file.';

  @override
  String get bmDropFiles => 'Drop .nsp or .keys files here';

  @override
  String get fpSelectStorage => 'Select Storage';

  @override
  String get fpInternalStorage => 'Internal Storage';

  @override
  String fpRemovableStorage(String id) {
    return 'Removable Storage ($id)';
  }

  @override
  String get fpGoUp => 'Go up';

  @override
  String get fpNoStorageVolumes => 'No storage volumes found.';

  @override
  String fpNoMatchingFiles(String ext) {
    return 'No $ext files in this folder.';
  }

  @override
  String get fpFolderEmpty => 'This folder is empty.';

  @override
  String get fpSelectFolder => 'Select this folder';

  @override
  String fpSelectCount(int count) {
    return 'Select ($count)';
  }

  @override
  String get fpPermissionDenied =>
      'Permission denied — cannot read this folder.';

  @override
  String fpCouldNotOpen(String error) {
    return 'Could not open folder: $error';
  }

  @override
  String get fpSelectAll => 'Select All';

  @override
  String get fpDeselectAll => 'Deselect All';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get errUnknown => 'Unknown error';

  @override
  String errKeysNotFound(String path) {
    return 'prod.keys file not found at \"$path\".';
  }

  @override
  String get errBatchCancelled => 'Cancelled';

  @override
  String get tabArchive => 'アーカイブ';

  @override
  String get archiveFormat => '形式';

  @override
  String get archiveCompressHint => '圧縮するファイルをここにドロップ';

  @override
  String get archiveDecompressHint => '.zip / .gz / .zst ファイルをここにドロップ';

  @override
  String get creditMame =>
      'For the chdman utility used in CHD creation and extraction.';

  @override
  String get creditUniPatcher =>
      'The ROM patcher module (IPS, UPS, BPS, APS, PPF, EBP, DPS, xdelta dispatch, checksums) is ported from UniPatcher.';

  @override
  String get creditNsz =>
      'For the NSZ Python implementation used to design the Switch NSZ compressor.';

  @override
  String get creditXdelta =>
      'For the xdelta delta compression format and reference implementation.';

  @override
  String get creditZstd =>
      'For the Zstandard compression library used to compress NSZ archives.';

  @override
  String get creditB3ds =>
      'For the b3DSDecrypt/Encrypt scripts upon which the 3DS decryption and encryption logic is based.';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }
}
