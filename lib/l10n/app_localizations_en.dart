// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Final ROM';

  @override
  String get tabSingleFile => 'Single File';

  @override
  String get tabThreeDs => '3DS';

  @override
  String get tabBatchMode => 'Batch Mode';

  @override
  String get tabPatcher => 'Patcher';

  @override
  String get tabHasher => 'Hasher';

  @override
  String get btnDecrypt => 'Decrypt';

  @override
  String get btnEncrypt => 'Encrypt';

  @override
  String get btnCancel => 'Cancel';

  @override
  String get btnClearQueue => 'Clear';

  @override
  String get btnBrowse => 'Browse';

  @override
  String get btnBrowseFolder => 'Folder';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get trimPadding => 'Trim trailing padding (Decrypt)';

  @override
  String get trimPaddingDesc =>
      'Removes empty 0xFF padding from the end of the file, saving space.';

  @override
  String get outputHandling => 'Output handling';

  @override
  String get outputHandlingNewFile => 'Create a new file';

  @override
  String get outputHandlingOverwrite => 'Overwrite original (Destructive)';

  @override
  String get outputLocation => 'Output location';

  @override
  String get outputLocationNextToSource => 'Next to source file';

  @override
  String get outputLocationCustom => 'Custom folder';

  @override
  String get outputLocationAppDocs => 'Device folder (app storage)';

  @override
  String get conflictBehavior => 'If output exists';

  @override
  String get conflictAsk => 'Ask';

  @override
  String get conflictOverwrite => 'Overwrite';

  @override
  String get conflictRename => 'Auto-rename';

  @override
  String get parallelism => 'Parallelism';

  @override
  String get parallelismDesc => 'Files processed at once';

  @override
  String get themeMode => 'Appearance';

  @override
  String get themeSystem => 'System Default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get dynamicColor => 'Use Material You dynamic color';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'System Default';

  @override
  String get statusIdle => 'Idle';

  @override
  String get statusDone => 'Done';

  @override
  String get statusError => 'Error';

  @override
  String get statusSaving => 'Saving...';

  @override
  String statusFileSelected(String size) {
    return '$size MiB';
  }

  @override
  String trimMessage(String saved) {
    return 'Trimmed $saved bytes of padding';
  }

  @override
  String batchSummary(int success, int failed, String time) {
    return '$success succeeded, $failed failed (in ${time}s)';
  }

  @override
  String batchProgress(int current, int total) {
    return 'Processed $current of $total';
  }

  @override
  String get errNoFileSelected => 'No file selected';

  @override
  String get errOutputFolderNotSelected => 'Output folder not selected';

  @override
  String get confirmOverwriteTitle => 'Overwrite Original?';

  @override
  String get confirmOverwriteContent =>
      'This will destructively overwrite the original ROM file. Are you sure you want to continue?';

  @override
  String get btnYes => 'Yes';

  @override
  String get btnNo => 'No';

  @override
  String get errInvalidRom => 'Invalid 3DS ROM';

  @override
  String get fileConflictTitle => 'File already exists';

  @override
  String fileConflictContent(String filename) {
    return 'The file $filename already exists. What would you like to do?';
  }

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionOverwrite => 'Overwrite';

  @override
  String get actionRename => 'Rename';

  @override
  String queueFileProgress(int current, int total) {
    return 'File $current of $total';
  }

  @override
  String queueDoneSummary(int ok, int total) {
    return '$ok of $total done';
  }

  @override
  String queueFailuresSummary(int failed, int total) {
    return '$failed of $total failed';
  }

  @override
  String get aboutTitle => 'About';

  @override
  String get aboutContent =>
      'This app runs completely offline and collects no personal data.';

  @override
  String get dragDropHintSingle => 'Drop .3ds ROM file here';

  @override
  String get dragDropHintBatch => 'Drop .3ds ROM files here';

  @override
  String get dragDropHintRom => 'Drop ROM file here';

  @override
  String get dragDropHintPatch => 'Drop patch file here';

  @override
  String get dragDropHintHash => 'Drop file here to hash';

  @override
  String get dragDropOnly3ds => 'Only .3ds files are supported';

  @override
  String get dragDropSubtext => 'Release mouse to drop';

  @override
  String get romFile => 'Base ROM File';

  @override
  String get patchFile =>
      'Patch File (.ips, .ups, .bps, .ppf, .aps, .ebp, .dps, .xdelta)';

  @override
  String get btnBrowseRom => 'Browse ROM';

  @override
  String get btnBrowsePatch => 'Browse Patch';

  @override
  String get btnPatch => 'Apply Patch';

  @override
  String get errNoPatchSelected => 'No patch selected';

  @override
  String get statusPatching => 'Applying patch...';

  @override
  String get fileToHash => 'File to Hash';

  @override
  String get statusHashing => 'Calculating hashes...';

  @override
  String get ignoreChecksum => 'Ignore checksum';

  @override
  String get ignoreChecksumSubtitle => 'Skip ROM and patch verification';

  @override
  String get errUnsupportedPatch => 'Unsupported patch format';

  @override
  String patchReportFormat(String format) {
    return 'Format: $format';
  }

  @override
  String get patchReportNoChecksums =>
      'This format has no embedded checksums to verify.';

  @override
  String get checkOutcomePassed => 'Passed';

  @override
  String get checkOutcomeSkipped => 'Skipped';

  @override
  String get tabChd => 'CHD';

  @override
  String get tabSwitch => 'Switch';

  @override
  String get chdCreate => 'Create CHD';

  @override
  String get chdExtract => 'Extract CHD';

  @override
  String get btnCreate => 'Create';

  @override
  String get btnExtract => 'Extract';

  @override
  String get btnMerge => 'Merge';

  @override
  String get btnUnmerge => 'Unmerge';

  @override
  String get btnCompress => 'Compress';

  @override
  String get btnDecompress => 'Decompress';

  @override
  String get chdCreateHint => 'Drop .cue or .iso file here';

  @override
  String get chdExtractHint => 'Drop .chd file here';

  @override
  String get chdDiscType => 'Disc type';

  @override
  String get chdDiscTypeCd => 'CD';

  @override
  String get chdDiscTypeDvd => 'DVD';

  @override
  String get chdBinNeedsCue =>
      'A .bin is a raw track — add its .cue sheet instead.';

  @override
  String get switchMergeTab => 'Merge';

  @override
  String get switchSplitTab => 'Split';

  @override
  String get switchCompressTab => 'Compress';

  @override
  String get switchDecompressTab => 'Decompress';

  @override
  String get switchMergeHint => 'Drop base and update .nsp / .xci files here';

  @override
  String get switchUnmergeHint => 'Drop a merged .nsp file here';

  @override
  String get switchCompressHint => 'Drop .nsp file here';

  @override
  String get switchDecompressHint => 'Drop .nsz file here';

  @override
  String get switchKeysRequired => 'prod.keys is required for this operation';

  @override
  String get keysFile => 'prod.keys File';

  @override
  String get btnBrowseKeys => 'Browse Keys';

  @override
  String get compressionLevel => 'Compression Level';

  @override
  String get statusCompressing => 'Compressing...';

  @override
  String get statusExtracting => 'Extracting...';

  @override
  String get statusMerging => 'Merging...';

  @override
  String get statusUnmerging => 'Unmerging...';

  @override
  String get statusDecompressing => 'Decompressing...';

  @override
  String unmergeSavedMessage(int count, String dir) {
    return 'Wrote $count NSP files to $dir';
  }

  @override
  String unmergeMissingNcaWarning(int count) {
    return '$count title(s) reference NCAs missing from the source NSP';
  }

  @override
  String get patchCompatibilityChecking => 'Verifying ROM compatibility...';

  @override
  String get patchCompatibilityCompatible =>
      'Patch is compatible with the selected ROM';

  @override
  String get patchCompatibilityIncompatible =>
      'Warning: ROM checksum does not match. This patch may be incompatible.';

  @override
  String get patchCompatibilityUnverifiable =>
      'This patch format does not support pre-verification';

  @override
  String get btnShare => 'Share';

  @override
  String savedToFile(String name) {
    return 'Saved: $name';
  }

  @override
  String get alreadyDecryptedMessage =>
      'Already decrypted — no new file created';

  @override
  String get clearCache => 'Clear cache';

  @override
  String get clearCacheSubtitle => 'Remove temporary and cached files';

  @override
  String get cacheCleared => 'Cache cleared';

  @override
  String get btnSave => 'Save';

  @override
  String get btnShowInFolder => 'Show in folder';

  @override
  String get statusCancelling => 'Cancelling…';

  @override
  String get errInvalidFileType => 'Invalid file type for the selected action';

  @override
  String get keysRequired3ds => '3dskeys.txt is required for this operation';

  @override
  String copiedToClipboard(String label) {
    return 'Copied $label to clipboard';
  }

  @override
  String get chdCodecsTitle => 'Compression codecs';

  @override
  String get chdCodecsHelper => 'Comma-separated: cdlz, cdzl, cdfl, cdzs, none';

  @override
  String get chdHunkTitle => 'Hunk size (bytes)';

  @override
  String get chdHunkHelper => 'Leave empty for default';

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
  String get tabArchive => 'Archive';

  @override
  String get archiveFormat => 'Format';

  @override
  String get archiveCompressHint => 'Drop any file here to compress';

  @override
  String get archiveDecompressHint => 'Drop a .zip / .gz / .zst file here';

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
