// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Final ROM';

  @override
  String get tabSingleFile => 'Fichier unique';

  @override
  String get tabThreeDs => '3DS';

  @override
  String get tabBatchMode => 'Mode par lots';

  @override
  String get tabPatcher => 'Patcheur';

  @override
  String get tabHasher => 'Hachage';

  @override
  String get btnDecrypt => 'Déchiffrer';

  @override
  String get btnEncrypt => 'Chiffrer';

  @override
  String get btnCancel => 'Annuler';

  @override
  String get btnClearQueue => 'Effacer';

  @override
  String get btnBrowse => 'Parcourir';

  @override
  String get btnBrowseFolder => 'Dossier';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get trimPadding => 'Rogner le remplissage final (Déchiffrement)';

  @override
  String get trimPaddingDesc =>
      'Supprime le remplissage 0xFF vide à la fin du fichier pour gagner de l\'espace.';

  @override
  String get outputHandling => 'Gestion de la sortie';

  @override
  String get outputHandlingNewFile => 'Créer un nouveau fichier';

  @override
  String get outputHandlingOverwrite => 'Écraser l\'original (Destructif)';

  @override
  String get outputLocation => 'Emplacement de sortie';

  @override
  String get outputLocationNextToSource => 'À côté du fichier source';

  @override
  String get outputLocationCustom => 'Dossier personnalisé';

  @override
  String get outputLocationAppDocs =>
      'Dossier de l\'appareil (stockage de l\'app)';

  @override
  String get conflictBehavior => 'Si la sortie existe';

  @override
  String get conflictAsk => 'Demander';

  @override
  String get conflictOverwrite => 'Écraser';

  @override
  String get conflictRename => 'Renommer automatiquement';

  @override
  String get parallelism => 'Parallélisme';

  @override
  String get parallelismDesc => 'Fichiers traités simultanément';

  @override
  String get themeMode => 'Apparence';

  @override
  String get themeSystem => 'Paramètre du système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get dynamicColor => 'Utiliser les couleurs dynamiques Material You';

  @override
  String get language => 'Langue';

  @override
  String get languageSystem => 'Paramètre du système';

  @override
  String get statusIdle => 'Inactif';

  @override
  String get statusDone => 'Terminé';

  @override
  String get statusError => 'Erreur';

  @override
  String get statusSaving => 'Enregistrement...';

  @override
  String statusFileSelected(String size) {
    return '$size Mio';
  }

  @override
  String trimMessage(String saved) {
    return '$saved octets de remplissage rognés';
  }

  @override
  String batchSummary(int success, int failed, String time) {
    return '$success réussi(s), $failed échoué(s) (en $time s)';
  }

  @override
  String batchProgress(int current, int total) {
    return '$current sur $total traités';
  }

  @override
  String get errNoFileSelected => 'Aucun fichier sélectionné';

  @override
  String get errOutputFolderNotSelected => 'Dossier de sortie non sélectionné';

  @override
  String get confirmOverwriteTitle => 'Écraser l\'original ?';

  @override
  String get confirmOverwriteContent =>
      'Cela écrasera de manière destructive le fichier ROM original. Voulez-vous vraiment continuer ?';

  @override
  String get btnYes => 'Oui';

  @override
  String get btnNo => 'Non';

  @override
  String get errInvalidRom => 'ROM 3DS non valide';

  @override
  String get fileConflictTitle => 'Le fichier existe déjà';

  @override
  String fileConflictContent(String filename) {
    return 'Le fichier $filename existe déjà. Que voulez-vous faire ?';
  }

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionOverwrite => 'Écraser';

  @override
  String get actionRename => 'Renommer';

  @override
  String queueFileProgress(int current, int total) {
    return 'Fichier $current sur $total';
  }

  @override
  String queueDoneSummary(int ok, int total) {
    return '$ok sur $total terminés';
  }

  @override
  String queueFailuresSummary(int failed, int total) {
    return '$failed sur $total en échec';
  }

  @override
  String get aboutTitle => 'À propos';

  @override
  String get aboutContent =>
      'Cette application fonctionne entièrement hors ligne et ne collecte aucune donnée personnelle.';

  @override
  String get dragDropHintSingle => 'Déposez ici le fichier ROM .3ds';

  @override
  String get dragDropHintBatch => 'Déposez ici les fichiers ROM .3ds';

  @override
  String get dragDropHintRom => 'Déposez ici le fichier ROM';

  @override
  String get dragDropHintPatch => 'Déposez ici le fichier de correctif';

  @override
  String get dragDropHintHash => 'Déposez ici un fichier à hacher';

  @override
  String get dragDropOnly3ds => 'Seuls les fichiers .3ds sont pris en charge';

  @override
  String get dragDropSubtext => 'Relâchez la souris pour déposer';

  @override
  String get romFile => 'Fichier ROM de base';

  @override
  String get patchFile =>
      'Fichier de correctif (.ips, .ups, .bps, .ppf, .aps, .ebp, .dps, .xdelta)';

  @override
  String get btnBrowseRom => 'Parcourir la ROM';

  @override
  String get btnBrowsePatch => 'Parcourir le correctif';

  @override
  String get btnPatch => 'Appliquer le correctif';

  @override
  String get errNoPatchSelected => 'Aucun correctif sélectionné';

  @override
  String get statusPatching => 'Application du correctif...';

  @override
  String get fileToHash => 'Fichier à hacher';

  @override
  String get statusHashing => 'Calcul des hachages...';

  @override
  String get ignoreChecksum => 'Ignorer la somme de contrôle';

  @override
  String get ignoreChecksumSubtitle =>
      'Ignorer la vérification de la ROM et du correctif';

  @override
  String get errUnsupportedPatch => 'Format de correctif non pris en charge';

  @override
  String patchReportFormat(String format) {
    return 'Format : $format';
  }

  @override
  String get patchReportNoChecksums =>
      'Ce format ne contient pas de sommes de contrôle intégrées à vérifier.';

  @override
  String get checkOutcomePassed => 'Réussi';

  @override
  String get checkOutcomeSkipped => 'Ignoré';

  @override
  String get tabChd => 'CHD';

  @override
  String get tabSwitch => 'Switch';

  @override
  String get chdCreate => 'Créer un CHD';

  @override
  String get chdExtract => 'Extraire le CHD';

  @override
  String get btnCreate => 'Créer';

  @override
  String get btnExtract => 'Extraire';

  @override
  String get btnMerge => 'Fusionner';

  @override
  String get btnUnmerge => 'Défusionner';

  @override
  String get btnCompress => 'Compresser';

  @override
  String get btnDecompress => 'Décompresser';

  @override
  String get chdCreateHint => 'Déposez ici un fichier .cue ou .iso';

  @override
  String get chdExtractHint => 'Déposez ici un fichier .chd';

  @override
  String get chdDiscType => 'Type de disque';

  @override
  String get chdDiscTypeCd => 'CD';

  @override
  String get chdDiscTypeDvd => 'DVD';

  @override
  String get chdBinNeedsCue =>
      'Un .bin est une piste brute — ajoutez plutôt sa feuille .cue.';

  @override
  String get switchMergeTab => 'Fusionner';

  @override
  String get switchSplitTab => 'Défusionner';

  @override
  String get switchCompressTab => 'Compresser';

  @override
  String get switchDecompressTab => 'Décompresser';

  @override
  String get switchMergeHint =>
      'Déposez ici les fichiers de base et de mise à jour .nsp / .xci';

  @override
  String get switchUnmergeHint => 'Déposez ici un fichier .nsp fusionné';

  @override
  String get switchCompressHint => 'Déposez ici un fichier .nsp';

  @override
  String get switchDecompressHint => 'Déposez ici un fichier .nsz';

  @override
  String get switchKeysRequired => 'prod.keys est requis pour la compression';

  @override
  String get keysFile => 'Fichier prod.keys';

  @override
  String get btnBrowseKeys => 'Parcourir les clés';

  @override
  String get compressionLevel => 'Niveau de compression';

  @override
  String get statusCompressing => 'Compression...';

  @override
  String get statusExtracting => 'Extraction...';

  @override
  String get statusMerging => 'Fusion...';

  @override
  String get statusUnmerging => 'Défusion...';

  @override
  String get statusDecompressing => 'Décompression...';

  @override
  String unmergeSavedMessage(int count, String dir) {
    return '$count fichiers NSP écrits dans $dir';
  }

  @override
  String unmergeMissingNcaWarning(int count) {
    return '$count titre(s) référencent des NCA absents du NSP source';
  }

  @override
  String get patchCompatibilityChecking =>
      'Vérification de la compatibilité de la ROM...';

  @override
  String get patchCompatibilityCompatible =>
      'Le correctif est compatible avec la ROM sélectionnée';

  @override
  String get patchCompatibilityIncompatible =>
      'Avertissement : la somme de contrôle de la ROM ne correspond pas. Ce correctif peut être incompatible.';

  @override
  String get patchCompatibilityUnverifiable =>
      'Ce format de correctif ne prend pas en charge la vérification préalable';

  @override
  String get btnShare => 'Partager';

  @override
  String savedToFile(String name) {
    return 'Enregistré : $name';
  }

  @override
  String get alreadyDecryptedMessage =>
      'Déjà déchiffré — aucun nouveau fichier créé';

  @override
  String get clearCache => 'Vider le cache';

  @override
  String get clearCacheSubtitle =>
      'Supprimer les fichiers temporaires et en cache';

  @override
  String get cacheCleared => 'Cache vidé';

  @override
  String get btnSave => 'Enregistrer';

  @override
  String get btnShowInFolder => 'Afficher dans le dossier';

  @override
  String get statusCancelling => 'Annulation…';

  @override
  String get errInvalidFileType =>
      'Type de fichier non valide pour l\'action sélectionnée';

  @override
  String get keysRequired3ds => '3dskeys.txt est requis pour cette opération';

  @override
  String copiedToClipboard(String label) {
    return '$label copié dans le presse-papiers';
  }

  @override
  String get chdCodecsTitle => 'Codecs de compression';

  @override
  String get chdCodecsHelper =>
      'Séparés par des virgules : cdlz, cdzl, cdfl, cdzs, none';

  @override
  String get chdHunkTitle => 'Taille de hunk (octets)';

  @override
  String get chdHunkHelper => 'Laisser vide pour la valeur par défaut';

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
  String get archiveCompressHint => 'Déposez un fichier ici pour le compresser';

  @override
  String get archiveDecompressHint =>
      'Déposez un fichier .zip / .gz / .zst ici';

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
