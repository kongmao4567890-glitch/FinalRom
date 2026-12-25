// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Final ROM';

  @override
  String get tabSingleFile => 'ملف واحد';

  @override
  String get tabThreeDs => '3DS';

  @override
  String get tabBatchMode => 'وضع الدُفعات';

  @override
  String get tabPatcher => 'الترقيع';

  @override
  String get tabHasher => 'التجزئة';

  @override
  String get btnDecrypt => 'فك التشفير';

  @override
  String get btnEncrypt => 'تشفير';

  @override
  String get btnCancel => 'إلغاء';

  @override
  String get btnClearQueue => 'مسح';

  @override
  String get btnBrowse => 'استعراض';

  @override
  String get btnBrowseFolder => 'مجلد';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get trimPadding => 'اقتطاع الحشو الزائد (فك التشفير)';

  @override
  String get trimPaddingDesc =>
      'يزيل حشو 0xFF الفارغ من نهاية الملف لتوفير المساحة.';

  @override
  String get outputHandling => 'معالجة المُخرَج';

  @override
  String get outputHandlingNewFile => 'إنشاء ملف جديد';

  @override
  String get outputHandlingOverwrite => 'الكتابة فوق الأصل (مُتلِف)';

  @override
  String get outputLocation => 'موقع المُخرَج';

  @override
  String get outputLocationNextToSource => 'بجوار الملف المصدر';

  @override
  String get outputLocationCustom => 'مجلد مخصص';

  @override
  String get outputLocationAppDocs => 'مجلد الجهاز (تخزين التطبيق)';

  @override
  String get conflictBehavior => 'إذا كان المُخرَج موجودًا';

  @override
  String get conflictAsk => 'اسأل';

  @override
  String get conflictOverwrite => 'الكتابة فوقه';

  @override
  String get conflictRename => 'إعادة تسمية تلقائية';

  @override
  String get parallelism => 'التوازي';

  @override
  String get parallelismDesc => 'عدد الملفات المعالَجة دفعة واحدة';

  @override
  String get themeMode => 'المظهر';

  @override
  String get themeSystem => 'افتراضي النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get dynamicColor => 'استخدام ألوان Material You الديناميكية';

  @override
  String get language => 'اللغة';

  @override
  String get languageSystem => 'افتراضي النظام';

  @override
  String get statusIdle => 'خامل';

  @override
  String get statusDone => 'تم';

  @override
  String get statusError => 'خطأ';

  @override
  String get statusSaving => 'جارٍ الحفظ...';

  @override
  String statusFileSelected(String size) {
    return '$size ميبي بايت';
  }

  @override
  String trimMessage(String saved) {
    return 'تم اقتطاع $saved بايت من الحشو';
  }

  @override
  String batchSummary(int success, int failed, String time) {
    return 'نجح $success، فشل $failed (خلال $time ثانية)';
  }

  @override
  String batchProgress(int current, int total) {
    return 'تمت معالجة $current من $total';
  }

  @override
  String get errNoFileSelected => 'لم يتم تحديد ملف';

  @override
  String get errOutputFolderNotSelected => 'لم يتم تحديد مجلد المُخرَج';

  @override
  String get confirmOverwriteTitle => 'الكتابة فوق الأصل؟';

  @override
  String get confirmOverwriteContent =>
      'سيؤدي هذا إلى الكتابة فوق ملف ROM الأصلي بشكل مُتلِف. هل أنت متأكد أنك تريد المتابعة؟';

  @override
  String get btnYes => 'نعم';

  @override
  String get btnNo => 'لا';

  @override
  String get errInvalidRom => 'ملف 3DS ROM غير صالح';

  @override
  String get fileConflictTitle => 'الملف موجود بالفعل';

  @override
  String fileConflictContent(String filename) {
    return 'الملف $filename موجود بالفعل. ماذا تريد أن تفعل؟';
  }

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionOverwrite => 'الكتابة فوقه';

  @override
  String get actionRename => 'إعادة تسمية';

  @override
  String queueFileProgress(int current, int total) {
    return 'الملف $current من $total';
  }

  @override
  String queueDoneSummary(int ok, int total) {
    return 'اكتمل $ok من $total';
  }

  @override
  String queueFailuresSummary(int failed, int total) {
    return 'فشل $failed من $total';
  }

  @override
  String get aboutTitle => 'حول';

  @override
  String get aboutContent =>
      'يعمل هذا التطبيق دون اتصال تمامًا ولا يجمع أي بيانات شخصية.';

  @override
  String get dragDropHintSingle => 'أفلِت ملف 3DS ROM هنا';

  @override
  String get dragDropHintBatch => 'أفلِت ملفات 3DS ROM هنا';

  @override
  String get dragDropHintRom => 'أفلِت ملف ROM هنا';

  @override
  String get dragDropHintPatch => 'أفلِت ملف الرقعة هنا';

  @override
  String get dragDropHintHash => 'أفلِت ملفًا هنا لحساب التجزئة';

  @override
  String get dragDropOnly3ds => 'ملفات .3ds فقط مدعومة';

  @override
  String get dragDropSubtext => 'حرّر زر الفأرة للإفلات';

  @override
  String get romFile => 'ملف ROM الأساسي';

  @override
  String get patchFile =>
      'ملف الرقعة (.ips، .ups، .bps، .ppf، .aps، .ebp، .dps، .xdelta)';

  @override
  String get btnBrowseRom => 'استعراض ROM';

  @override
  String get btnBrowsePatch => 'استعراض الرقعة';

  @override
  String get btnPatch => 'تطبيق الرقعة';

  @override
  String get errNoPatchSelected => 'لم يتم تحديد رقعة';

  @override
  String get statusPatching => 'جارٍ تطبيق الرقعة...';

  @override
  String get fileToHash => 'الملف المراد تجزئته';

  @override
  String get statusHashing => 'جارٍ حساب قيم التجزئة...';

  @override
  String get ignoreChecksum => 'تجاهل المجموع الاختباري';

  @override
  String get ignoreChecksumSubtitle => 'تخطّي التحقق من ROM والرقعة';

  @override
  String get errUnsupportedPatch => 'صيغة رقعة غير مدعومة';

  @override
  String patchReportFormat(String format) {
    return 'الصيغة: $format';
  }

  @override
  String get patchReportNoChecksums =>
      'لا تحتوي هذه الصيغة على مجاميع اختبارية مضمّنة للتحقق.';

  @override
  String get checkOutcomePassed => 'ناجح';

  @override
  String get checkOutcomeSkipped => 'تم تخطّيه';

  @override
  String get tabChd => 'CHD';

  @override
  String get tabSwitch => 'Switch';

  @override
  String get chdCreate => 'إنشاء CHD';

  @override
  String get chdExtract => 'استخراج CHD';

  @override
  String get btnCreate => 'إنشاء';

  @override
  String get btnExtract => 'استخراج';

  @override
  String get btnMerge => 'دمج';

  @override
  String get btnUnmerge => 'إلغاء الدمج';

  @override
  String get btnCompress => 'ضغط';

  @override
  String get btnDecompress => 'فك الضغط';

  @override
  String get chdCreateHint => 'أفلِت ملف .cue أو .iso هنا';

  @override
  String get chdExtractHint => 'أفلِت ملف .chd هنا';

  @override
  String get chdDiscType => 'نوع القرص';

  @override
  String get chdDiscTypeCd => 'CD';

  @override
  String get chdDiscTypeDvd => 'DVD';

  @override
  String get chdBinNeedsCue =>
      'ملف .bin هو مسار خام — أضِف ورقة .cue الخاصة به بدلاً منه.';

  @override
  String get switchMergeTab => 'دمج';

  @override
  String get switchSplitTab => 'إلغاء دمج';

  @override
  String get switchCompressTab => 'ضغط';

  @override
  String get switchDecompressTab => 'فك ضغط';

  @override
  String get switchMergeHint =>
      'أفلِت ملفات .nsp / .xci الأساسية والتحديثية هنا';

  @override
  String get switchUnmergeHint => 'أفلِت ملف .nsp مدموجًا هنا';

  @override
  String get switchCompressHint => 'أفلِت ملف .nsp هنا';

  @override
  String get switchDecompressHint => 'أفلِت ملف .nsz هنا';

  @override
  String get switchKeysRequired => 'ملف prod.keys مطلوب للضغط';

  @override
  String get keysFile => 'ملف prod.keys';

  @override
  String get btnBrowseKeys => 'استعراض المفاتيح';

  @override
  String get compressionLevel => 'مستوى الضغط';

  @override
  String get statusCompressing => 'جارٍ الضغط...';

  @override
  String get statusExtracting => 'جارٍ الاستخراج...';

  @override
  String get statusMerging => 'جارٍ الدمج...';

  @override
  String get statusUnmerging => 'جارٍ إلغاء الدمج...';

  @override
  String get statusDecompressing => 'جارٍ فك الضغط...';

  @override
  String unmergeSavedMessage(int count, String dir) {
    return 'تمت كتابة $count ملف NSP إلى $dir';
  }

  @override
  String unmergeMissingNcaWarning(int count) {
    return '$count عنوان يشير إلى ملفات NCA مفقودة من ملف NSP المصدر';
  }

  @override
  String get patchCompatibilityChecking => 'جارٍ التحقق من توافق ROM...';

  @override
  String get patchCompatibilityCompatible => 'الرقعة متوافقة مع ملف ROM المحدد';

  @override
  String get patchCompatibilityIncompatible =>
      'تحذير: المجموع الاختباري لـ ROM غير مطابق. قد تكون هذه الرقعة غير متوافقة.';

  @override
  String get patchCompatibilityUnverifiable =>
      'لا تدعم صيغة الرقعة هذه التحقق المسبق';

  @override
  String get btnShare => 'مشاركة';

  @override
  String savedToFile(String name) {
    return 'تم الحفظ: $name';
  }

  @override
  String get alreadyDecryptedMessage =>
      'تم فك تشفيره مسبقًا — لم يُنشأ ملف جديد';

  @override
  String get clearCache => 'مسح ذاكرة التخزين المؤقت';

  @override
  String get clearCacheSubtitle => 'إزالة الملفات المؤقتة والمخزّنة';

  @override
  String get cacheCleared => 'تم مسح ذاكرة التخزين المؤقت';

  @override
  String get btnSave => 'حفظ';

  @override
  String get btnShowInFolder => 'إظهار في المجلد';

  @override
  String get statusCancelling => 'جارٍ الإلغاء…';

  @override
  String get errInvalidFileType => 'نوع ملف غير صالح للإجراء المحدد';

  @override
  String get keysRequired3ds => 'ملف 3dskeys.txt مطلوب لهذه العملية';

  @override
  String copiedToClipboard(String label) {
    return 'تم نسخ $label إلى الحافظة';
  }

  @override
  String get chdCodecsTitle => 'خوارزميات الضغط';

  @override
  String get chdCodecsHelper => 'مفصولة بفواصل: cdlz، cdzl، cdfl، cdzs، none';

  @override
  String get chdHunkTitle => 'حجم القطعة (بايت)';

  @override
  String get chdHunkHelper => 'اتركه فارغًا للقيمة الافتراضية';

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
  String get tabArchive => 'أرشيف';

  @override
  String get archiveFormat => 'الصيغة';

  @override
  String get archiveCompressHint => 'أفلت أي ملف هنا للضغط';

  @override
  String get archiveDecompressHint => 'أفلت ملف ‎.zip / .gz / .zst هنا';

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
