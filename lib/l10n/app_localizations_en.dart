// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Dartotsu';

  @override
  String get appTagline => 'The NEW Best App For\nTracking Anime & Manga';

  @override
  String get anilist => 'AniList';

  @override
  String get mal => 'MyAnimeList';

  @override
  String get simkl => 'Simkl';

  @override
  String get trakt => 'Trakt';

  @override
  String get kitsu => 'Kitsu';

  @override
  String get comick => 'Comick';

  @override
  String get mangaBaka => 'MangaBaka';

  @override
  String get mangaUpdates => 'MangaUpdates';

  @override
  String get discord => 'Discord';

  @override
  String get loadMore => 'Load more';

  @override
  String get login => 'Login';

  @override
  String get continueAsGuest => 'Continue as guest';

  @override
  String get getStarted => 'Get Started';

  @override
  String get loginWithToken => 'Login with token';

  @override
  String get pasteTokenHint => 'Paste your access token';

  @override
  String loginTo(String service) {
    return 'Login to $service';
  }

  @override
  String get settings => 'Settings';

  @override
  String get account => 'Account';

  @override
  String get about => 'About';

  @override
  String get language => 'Language';

  @override
  String get animationSpeed => 'Animations';

  @override
  String get animationSpeedDesc =>
      'Speed of transitions and entrance effects across the app';

  @override
  String get animationSpeedOff => 'Off';

  @override
  String extension(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Extensions',
      one: 'Extension',
    );
    return '$_temp0';
  }

  @override
  String get unknownSource => 'Unknown Source';

  @override
  String get install => 'Install';

  @override
  String get update => 'Update';

  @override
  String get uninstall => 'Uninstall';

  @override
  String get updateInstallCancelled =>
      'Install cancelled. If Android said the app conflicts with the installed one, the signature differs: uninstall the current version first, then install the update';

  @override
  String updateInstallFailed(String error) {
    return 'Update failed: $error';
  }

  @override
  String get appLock => 'App lock';

  @override
  String get appLockDesc =>
      'Ask for a passcode when the app opens or comes back after a while';

  @override
  String get appLockBiometric => 'Unlock with biometrics';

  @override
  String get appLockBiometricDesc =>
      'Use your fingerprint or face instead of typing the passcode';

  @override
  String get appLockBiometricReason => 'Unlock Dartotsu';

  @override
  String get appLockDelay => 'Lock when idle';

  @override
  String get appLockDelayAlways => 'Always';

  @override
  String get appLockDelayNever => 'Never';

  @override
  String appLockDelayAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return 'After $_temp0';
  }

  @override
  String get appLockUseBiometric => 'Use biometrics';

  @override
  String get appLockUnlock => 'Enter your passcode';

  @override
  String get appLockWrong => 'Wrong passcode';

  @override
  String appLockWait(String seconds) {
    return 'Too many tries, wait ${seconds}s';
  }

  @override
  String get appLockNew => 'Choose a passcode';

  @override
  String get appLockNewHint => '4 to 8 digits';

  @override
  String get appLockConfirm => 'Enter it again';

  @override
  String get appLockMismatch => 'The passcodes do not match';

  @override
  String get appLockOn => 'Passcode set';

  @override
  String get appLockRemoveTitle => 'Enter your passcode to turn the lock off';

  @override
  String get installFailed => 'Install failed';

  @override
  String get updateFailed => 'Update failed';

  @override
  String extensionUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count updates available',
      one: '1 update available',
    );
    return '$_temp0';
  }

  @override
  String get updateAll => 'Update all';

  @override
  String extensionsUpdated(int done, int total) {
    return '$done of $total extensions updated';
  }

  @override
  String get updateConflictTitle => 'Update not installed';

  @override
  String updateConflictBody(String names) {
    return '$names could not be installed over the existing version. This usually means the installed copy was signed differently. Uninstall it and install the new version?';
  }

  @override
  String get updateConflictAction => 'Uninstall and reinstall';

  @override
  String get noSourceSettings => 'Source doesn\'t have any settings';

  @override
  String get addPluginRepository => 'Add Plugin Repository';

  @override
  String get pluginIndexUrlHint => 'Plugin index URL';

  @override
  String get addRepository => 'Add Repository';

  @override
  String get importRepositoryFile => 'Import a file';

  @override
  String get pluginRepoUpdated => 'Plugin repository updated';

  @override
  String get pluginRepoUpdateFailed => 'Failed to refresh plugin repository';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get save => 'Save';

  @override
  String get reset => 'Reset';

  @override
  String get clear => 'Clear';

  @override
  String get test => 'Test';

  @override
  String get testing => 'Testing…';

  @override
  String get resolving => 'Resolving…';

  @override
  String get none => 'None';

  @override
  String get selectMediaService => 'Select Media Service';

  @override
  String get manageServices => 'Media services';

  @override
  String get manageServicesDesc =>
      'Reorder the services and choose which ones show in the picker';

  @override
  String get manageServicesHint =>
      'Drag to reorder, switch off the ones you don\'t use';

  @override
  String get pickColor => 'Pick a color';

  @override
  String get colorPickerCustom => 'Custom';

  @override
  String get colorPickerTransparent => 'Transparent';

  @override
  String get ltr => 'Left To Right';

  @override
  String get searchSettings => 'Search settings';

  @override
  String nothingMatches(String query) {
    return 'Nothing matches \"$query\"';
  }

  @override
  String searchCategory(String category) {
    return 'Search $category';
  }

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsAppearanceDesc => 'Theme, colours, glass mode';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsGeneralDesc => 'Language and behaviour';

  @override
  String get settingsNetwork => 'Network';

  @override
  String get settingsNetworkDesc => 'User agent, certificates, DNS and proxy';

  @override
  String get settingsAccountDesc => 'Tracking service and sign-in';

  @override
  String get settingsUpdates => 'Updates';

  @override
  String get amoledBlack => 'AMOLED black';

  @override
  String get amoledBlackDesc => 'Pure black surfaces on dark mode';

  @override
  String get immersiveMode => 'Immersive mode';

  @override
  String get immersiveModeDesc =>
      'Hide the system bars across the app. Swipe from an edge to show them';

  @override
  String get glassMode => 'Glass mode';

  @override
  String get glassModeDesc => 'Frosted surfaces over your library art';

  @override
  String get shelfFrame => 'Frame around sections';

  @override
  String get shelfFrameDesc =>
      'Show a card behind each shelf, or let the rows sit directly on the page';

  @override
  String get settingsExtensionsDesc =>
      'Source managers, repositories and extension options';

  @override
  String get settingsAddons => 'Addons';

  @override
  String get customPath => 'Custom storage path';

  @override
  String get stories => 'Stories';

  @override
  String get watchOrder => 'Watch order';

  @override
  String get watchOrderOpenSite => 'Open on chiaki.site';

  @override
  String get watchOrderUnavailable => 'No watch order was found for this title';

  @override
  String get watchOrderOpenFailed => 'Couldn\'t open that title';

  @override
  String get watchOrderCurrent => 'You are here';

  @override
  String get watchOrderCredit => 'Watch orders by chiaki.site';

  @override
  String get customPathDesc => 'Where app data is kept. Long-press to reset';

  @override
  String get selectDirectory => 'Select directory';

  @override
  String get differentCacheManager => 'Alternative image cache';

  @override
  String get differentCacheManagerDesc =>
      'Use a different cache manager for images';

  @override
  String get settingsSync => 'Sync settings';

  @override
  String get settingsSyncDesc =>
      'Keep your settings the same on every device. They are stored in a private gist in your GitHub account';

  @override
  String get settingsSyncSwitch => 'Sync on change';

  @override
  String get settingsSyncModeGithub => 'GitHub';

  @override
  String get settingsSyncSignIn => 'Sign in with GitHub';

  @override
  String get settingsSyncToken => 'Use a personal access token';

  @override
  String get settingsSyncTokenDesc =>
      'Create one at github.com/settings/tokens with only the gist permission';

  @override
  String get settingsSyncTokenField => 'Token';

  @override
  String settingsSyncSignedIn(Object user) {
    return 'Signed in as $user';
  }

  @override
  String get settingsSyncSignOut => 'Sign out';

  @override
  String get settingsSyncSignInFailed => 'Could not sign in to GitHub';

  @override
  String get dcSampleWatching => 'Watching';

  @override
  String get dcSampleReading => 'Reading';

  @override
  String get dcSampleBrowsing => 'Browsing';

  @override
  String get dcSampleLive => 'Right now';

  @override
  String get dcLiveNothing =>
      'Nothing is showing right now. Open a title, start an episode or a chapter and it appears here.';

  @override
  String get dcMemberList => 'In the member list';

  @override
  String get dcSignOut => 'Sign out';

  @override
  String get dcConnect => 'Connect Discord';

  @override
  String get dcConnectDesc =>
      'Opens Discord’s authorize page and adds Dartotsu under Authorized Apps. Discord asks to update your presence. Only a refresh token is saved, not your account token.';

  @override
  String get dcConnectFailed => 'Could not connect Discord';

  @override
  String get dcConnectedSnack => 'Discord connected';

  @override
  String get dcDisconnect => 'Disconnect';

  @override
  String get dcDisconnectedSnack => 'Discord disconnected';

  @override
  String get dcUseToken => 'Use a token instead';

  @override
  String get dcRouteDesktop => 'Through the Discord desktop app';

  @override
  String get dcRouteHeadless => 'Through your account';

  @override
  String get dcRouteGateway => 'Through your account, live';

  @override
  String get dcRouteLinked => 'Connected app';

  @override
  String get dcRouteNone => 'Not connected';

  @override
  String get dcStatusNeedsToken =>
      'Needs a Discord token. Connecting the app does not set your online status.';

  @override
  String get dcAccountOnly => 'Needs a signed-in account';

  @override
  String get dcStatusSection => 'Status';

  @override
  String get dcControlStatus => 'Control my status';

  @override
  String get dcControlStatusDesc =>
      'Keeps a live connection to Discord while Rich Presence is on, so Dartotsu can set your status.';

  @override
  String get dcStatusOnline => 'Online';

  @override
  String get dcStatusIdle => 'Idle';

  @override
  String get dcStatusDnd => 'Do not disturb';

  @override
  String get dcStatusInvisible => 'Invisible';

  @override
  String get dcCustomStatus => 'Custom status';

  @override
  String get dcCustomStatusHint => 'What are you up to?';

  @override
  String get dcActivitySection => 'Activity';

  @override
  String get dcShowWatching => 'Show while watching';

  @override
  String get dcShowReading => 'Show while reading';

  @override
  String get dcListening => 'Listening';

  @override
  String get dcCompeting => 'Competing';

  @override
  String get dcActivityName => 'Activity name';

  @override
  String get dcNameApp => 'Dartotsu';

  @override
  String get dcNameTitle => 'Title';

  @override
  String get dcNameCustom => 'Custom';

  @override
  String get dcCustomNameHint => 'Name shown after “Watching”';

  @override
  String get dcStatusText => 'Status text';

  @override
  String get dcStatusTextDesc => 'What the member list shows next to your name';

  @override
  String get dcDisplayName => 'Name';

  @override
  String get dcDisplayState => 'State';

  @override
  String get dcDisplayDetails => 'Details';

  @override
  String get dcTextSection => 'Text';

  @override
  String get dcDetails => 'Top line';

  @override
  String get dcState => 'Bottom line';

  @override
  String get dcTemplateHint => 'Empty uses the default';

  @override
  String get dcVariables => 'Tap to insert a value';

  @override
  String get dcImagesSection => 'Images';

  @override
  String get dcLargeImage => 'Large image';

  @override
  String get dcLargeAuto => 'Auto';

  @override
  String get dcLargeCover => 'Cover';

  @override
  String get dcLargeLogo => 'Logo';

  @override
  String get dcSmallImage => 'Small image';

  @override
  String get dcSmallAuto => 'Logo';

  @override
  String get dcSmallNone => 'None';

  @override
  String get dcTimerStyle => 'Timer style';

  @override
  String get dcTimerAuto => 'Auto';

  @override
  String get dcTimerElapsed => 'Elapsed';

  @override
  String get dcTimerRemaining => 'Remaining';

  @override
  String get dcButtonsSection => 'Buttons';

  @override
  String get dcButtonMedia => 'Link to the title';

  @override
  String get dcButtonApp => 'Link to Dartotsu';

  @override
  String get dcButtonCustom => 'Custom button';

  @override
  String get dcButtonLabel => 'Label';

  @override
  String get dcButtonUrl => 'Link';

  @override
  String get dcPrivacySection => 'Privacy';

  @override
  String get dcPrivateText => 'Private text';

  @override
  String get dcPrivateHint => 'Something private';

  @override
  String get dcTokenWarning =>
      'Signing in uses your account token. Discord’s rules discourage this, so use it at your own risk.';

  @override
  String get dcConnected => 'Connected';

  @override
  String get dcConnection => 'Connection';

  @override
  String get dcMethodDesktop => 'Discord desktop app';

  @override
  String get dcMethodDesktopDesc =>
      'Used automatically when nothing else is connected. Discord has to be open on this computer.';

  @override
  String get dcMethodToken => 'Account token';

  @override
  String get dcInUse => 'In use';

  @override
  String get dcRecommended => 'Recommended';

  @override
  String dcSignedInAs(String name) {
    return 'Signed in as $name';
  }

  @override
  String get settingsSyncOn => 'On';

  @override
  String get settingsSyncCustom => 'Custom';

  @override
  String get settingsSyncChangedHeader => 'Changed settings';

  @override
  String get settingsSyncNoneChanged =>
      'You haven\'t changed any of these yet, so there is nothing to sync.';

  @override
  String get settingsSyncChangedOnly =>
      'Only settings you have changed are stored. Everything else uses its default on every device. The cloud icon shows what is already on the server.';

  @override
  String get settingsSyncOffCategory =>
      'Not syncing. These stay on this device and the server copy is left as it is.';

  @override
  String get settingsSyncPartsNote =>
      'Per device. Off keeps each device\'s own value, so a phone and a TV can differ.';

  @override
  String get settingsSyncPartSubtitles => 'Subtitle size and colours';

  @override
  String get settingsSyncPartSubtitlesDesc =>
      'Size, weight, colours and position';

  @override
  String get settingsSyncPartPictureColors => 'Picture colours';

  @override
  String get settingsSyncPartPictureColorsDesc =>
      'Brightness, contrast, saturation, gamma, hue and HDR';

  @override
  String get settingsSyncPartPalette => 'Theme colours';

  @override
  String get settingsSyncPartPaletteDesc =>
      'Theme, accent colour and OLED black';

  @override
  String get settingsSyncCatOther => 'Watch, read and services';

  @override
  String get settingsSyncTitles => 'Watch progress and titles';

  @override
  String settingsSyncTitlesCount(Object records, Object resume) {
    return '$records titles and $resume resume entries on the server';
  }

  @override
  String get settingsSyncTitlesNone => 'Nothing uploaded yet';

  @override
  String get settingsSyncTitlesNote =>
      'Watch and read positions, the resume shelf, your local lists, bookmarks, highlights and per-title options. Source matches and streams stay on each device because they depend on your extensions. Titles upload at most every 45 seconds.';

  @override
  String get settingsSyncConnect => 'Not connected';

  @override
  String get settingsSyncConnectDesc =>
      'Sign in with GitHub to keep your settings the same on every device.';

  @override
  String get settingsSyncFailedTitle => 'Sync failed';

  @override
  String get settingsSyncPaused => 'Paused';

  @override
  String get settingsSyncPausedDesc =>
      'Nothing is uploaded or downloaded while this is off.';

  @override
  String get settingsSyncUpToDate => 'Up to date';

  @override
  String get settingsSyncRetry => 'Retry';

  @override
  String get settingsSyncAccount => 'GitHub account';

  @override
  String get settingsSyncAccountDesc =>
      'Your data goes to a private gist in your own account.';

  @override
  String get settingsSyncWaiting => 'Waiting for you to approve on GitHub';

  @override
  String get settingsSyncCopyCode => 'Tap the code to copy it';

  @override
  String get settingsSyncCancel => 'Cancel';

  @override
  String get settingsSyncStatSettings => 'Settings';

  @override
  String get settingsSyncStatTitles => 'Titles';

  @override
  String get settingsSyncStatShelf => 'Resume';

  @override
  String settingsSyncUploaded(Object time, Object device) {
    return 'Uploaded $time from $device';
  }

  @override
  String settingsSyncChanged(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changed',
      one: '1 changed',
      zero: 'Nothing changed yet',
    );
    return '$_temp0';
  }

  @override
  String get settingsSyncSecrets => 'Accounts and passwords';

  @override
  String get settingsSyncSecretsDesc =>
      'Sync your sign-ins (AniList, MAL, Kitsu, Simkl, MangaBaka, MangaUpdates), API keys and app lock between your devices. They are encrypted with a passphrase that stays on your devices, so GitHub never sees them.';

  @override
  String get settingsSyncSecretsOn => 'Accounts are synced and encrypted';

  @override
  String get settingsSyncSecretsOnDesc =>
      'Signing out on one device does not sign you out on the others.';

  @override
  String get settingsSyncSecretsBroken =>
      'The passphrase no longer matches the one on the server. Enter it again to keep syncing accounts.';

  @override
  String get settingsSyncPassphraseSet => 'Set a passphrase';

  @override
  String get settingsSyncPassphraseEnter => 'Enter your passphrase';

  @override
  String get settingsSyncPassphraseField => 'Passphrase';

  @override
  String get settingsSyncPassphraseConfirm => 'Repeat the passphrase';

  @override
  String get settingsSyncPassphraseNew =>
      'Choose a passphrase of at least 6 characters. It is not stored anywhere but your devices and cannot be recovered. If you forget it, delete the server copy and start again.';

  @override
  String get settingsSyncPassphraseExisting =>
      'Enter the passphrase you chose on your other device. Accounts on this device will be replaced by the synced ones.';

  @override
  String get settingsSyncPassphraseWrong => 'Wrong passphrase';

  @override
  String get settingsSyncPassphraseMismatch => 'The passphrases do not match';

  @override
  String get settingsSyncPassphraseShort => 'Use at least 6 characters';

  @override
  String get settingsSyncSecretsStop => 'Stop syncing accounts';

  @override
  String get settingsSyncSecretsDelete => 'Delete from GitHub';

  @override
  String get settingsSyncSecretsDeleteMessage =>
      'This removes the encrypted accounts file from your gist. Other devices keep their sign-ins and can set a new passphrase.';

  @override
  String get settingsSyncWhat => 'What to sync';

  @override
  String get settingsSyncServerEmpty => 'Nothing uploaded yet';

  @override
  String get settingsSyncThisDevice => 'this device';

  @override
  String settingsSyncCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settings on the server',
      one: '1 setting on the server',
      zero: 'Nothing on the server',
    );
    return '$_temp0';
  }

  @override
  String get settingsSyncNow => 'Sync now';

  @override
  String get settingsSyncRunning => 'Syncing…';

  @override
  String get settingsSyncNever => 'Not synced yet';

  @override
  String settingsSyncLast(Object time) {
    return 'Last synced $time';
  }

  @override
  String get settingsSyncScope =>
      'Only settings that work the same everywhere are synced. Accounts, tokens, folders, extensions, notifications, Discord, updates and window size stay on each device.';

  @override
  String get backupAndRestore => 'Backup and restore';

  @override
  String get backupAndRestoreDesc => 'Save or load your preferences';

  @override
  String get backup => 'Backup';

  @override
  String get restore => 'Restore';

  @override
  String get loadExtensionsIcon => 'Load extension icons';

  @override
  String get autoUpdateRuntimes => 'Update extension runtimes automatically';

  @override
  String get autoUpdateRuntimesDesc =>
      'Download new Aniyomi, CloudStream and other runtime versions in the background. Off, an update icon appears next to the manager instead.';

  @override
  String get loadExtensionsIconDesc =>
      'Show source icons in the extension lists';

  @override
  String get sectionStorage => 'Storage';

  @override
  String get sectionManagers => 'Managers';

  @override
  String get sectionOptions => 'Options';

  @override
  String get backupTabBackup => 'Back up';

  @override
  String get backupTabRestore => 'Restore';

  @override
  String backupSummary(Object keys, Object categories) {
    return '$keys settings in $categories categories';
  }

  @override
  String backupLastBackup(Object time) {
    return 'Last backup $time';
  }

  @override
  String get backupNever => 'No backup yet';

  @override
  String get backupSelectAll => 'Select all';

  @override
  String get backupClearAll => 'Clear';

  @override
  String backupKeys(Object count) {
    return '$count settings';
  }

  @override
  String get backupPasswordRequired => 'Password (required for account data)';

  @override
  String get backupProtectedNeedsPassword =>
      'Set a password to back up account data, or untick it';

  @override
  String get backupProtectedSkipped =>
      'This backup has no password, so its account data was skipped';

  @override
  String get backupPassword => 'Password (optional)';

  @override
  String get backupPasswordHint => 'Leave empty to use the default';

  @override
  String get backupSensitive => 'Includes login tokens. Keep this file private';

  @override
  String get backupCreate => 'Create backup';

  @override
  String backupSaved(Object name) {
    return 'Backup saved to $name';
  }

  @override
  String backupFailed(Object error) {
    return 'Backup failed: $error';
  }

  @override
  String get backupPickFile => 'Choose a backup file';

  @override
  String get backupPickFileDesc => 'Pick a .json file made by Dartotsu';

  @override
  String get backupChooseAnother => 'Choose another file';

  @override
  String get backupCreatedAt => 'Created';

  @override
  String get backupAppVersion => 'App version';

  @override
  String get backupDevice => 'Device';

  @override
  String get backupAccounts => 'Accounts';

  @override
  String get backupSize => 'Size';

  @override
  String get backupEncrypted => 'Password protected';

  @override
  String get backupUnlock => 'Unlock';

  @override
  String get backupWrongPassword =>
      'Could not read this file. Check the password';

  @override
  String get backupRestoreSelected => 'Restore selected';

  @override
  String backupRestoreConfirm(Object count) {
    return 'Restore $count settings? Existing values in these categories are overwritten.';
  }

  @override
  String get backupRestored => 'Restored. Restart the app to apply everything';

  @override
  String backupRestoreFailed(Object error) {
    return 'Restore failed: $error';
  }

  @override
  String get backupSelectOne => 'Select at least one category';

  @override
  String get backupCatTheme => 'Appearance';

  @override
  String get backupCatThemeDesc => 'Theme, colors, glass, fonts and card style';

  @override
  String get backupCatCommon => 'General';

  @override
  String get backupCatCommonDesc =>
      'Language, storage, network and extension options';

  @override
  String get backupCatPlayer => 'Player';

  @override
  String get backupCatPlayerDesc => 'Player preferences';

  @override
  String get backupCatReader => 'Reader';

  @override
  String get backupCatReaderDesc => 'Reader preferences';

  @override
  String get backupCatProtected => 'Accounts';

  @override
  String get backupCatProtectedDesc => 'Login tokens and sign-in data';

  @override
  String get backupCatOther => 'Services and feeds';

  @override
  String get backupCatOtherDesc => 'Feed layouts, lists and service options';

  @override
  String get logFile => 'Log file';

  @override
  String get logFileDesc => 'Share the app log, or copy its path on Linux';

  @override
  String get logDelete => 'Delete log files';

  @override
  String get logDeleteDesc => 'Clear the saved app logs to free up space';

  @override
  String logDeleted(String size) {
    return 'Deleted $size of logs';
  }

  @override
  String get missingSequel => 'Missing Sequel';

  @override
  String get rising => 'Rising';

  @override
  String get stacks => 'Stacks';

  @override
  String get stacksAll => 'All';

  @override
  String get stacksFeatured => 'Featured';

  @override
  String get stacksMine => 'Yours';

  @override
  String get stacksSaved => 'Saved';

  @override
  String get stacksFollowing => 'Following';

  @override
  String get stacksEmpty => 'No stacks here yet';

  @override
  String get stacksSignIn => 'Sign in to MangaBaka to see your stacks';

  @override
  String get stacksScopeNeeded =>
      'Your stacks need a new permission. Sign in to MangaBaka again to allow it.';

  @override
  String get stacksSignInAgain => 'Sign in again';

  @override
  String get stacksCouldntLoad => 'Couldn\'t load the stacks';

  @override
  String stackSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 series',
    );
    return '$_temp0';
  }

  @override
  String stackSavesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saves',
      one: '1 save',
    );
    return '$_temp0';
  }

  @override
  String stackBy(String name) {
    return 'by $name';
  }

  @override
  String get stackSpoilers => 'Spoilers';

  @override
  String get stackEmptyEntries => 'This stack is empty';

  @override
  String get stackSave => 'Save stack';

  @override
  String get stackUnsave => 'Remove from saved';

  @override
  String get stackSavedToast => 'Saved to your stacks';

  @override
  String get stackRemovedToast => 'Removed from your saved stacks';

  @override
  String userStacks(String name) {
    return 'Stacks by $name';
  }

  @override
  String get newsTitle => 'News';

  @override
  String get newsEmpty => 'No news right now';

  @override
  String get newsCouldntLoad => 'Couldn\'t load the news';

  @override
  String get logFileCopied => 'Log path copied';

  @override
  String get donateSheetTitle => 'Enjoying Dartotsu?';

  @override
  String get donateSheetMessage =>
      'Dartotsu is built and maintained by one person. If it is useful to you, consider supporting development.';

  @override
  String get donateLater => 'Maybe later';

  @override
  String get glassBackground => 'Glass background';

  @override
  String get glassBackgroundDesc =>
      'Your profile banner unless you set an image link';

  @override
  String get glassBackgroundHint => 'Image link (leave empty for your banner)';

  @override
  String get followCover => 'Follow cover';

  @override
  String get followCoverDesc =>
      'Colors follow the background, and the cover on detail pages';

  @override
  String get followCoverMediaOnly => 'Only for media';

  @override
  String get followCoverMediaOnlyDesc =>
      'Only follow the cover on media pages, everywhere else keeps the normal colors';

  @override
  String get cardStyle => 'Card style';

  @override
  String get cardStyleDesc => 'Title placement, size, progress and badges';

  @override
  String get customFont => 'Font';

  @override
  String get customFontDesc =>
      'Default, a file from your device, or Google Fonts';

  @override
  String get customFontError => 'Couldn\'t load that font file';

  @override
  String get googleFontError => 'Couldn\'t download that font';

  @override
  String get yourFonts => 'Your fonts';

  @override
  String get addFontFile => 'Add font file…';

  @override
  String get browseGoogleFonts => 'Browse Google Fonts…';

  @override
  String get searchGoogleFonts => 'Search Google Fonts';

  @override
  String get defaultFont => 'Default';

  @override
  String get materialYou => 'Material You';

  @override
  String get materialYouDesc => 'Dynamic colour from the system';

  @override
  String get jsonTheme => 'Custom theme file';

  @override
  String get jsonThemeDesc =>
      'Live colours from ~/.config/dartotsu/theme.json (a custom script, or your own edits)';

  @override
  String get themeMode => 'Theme mode';

  @override
  String get mode => 'Mode';

  @override
  String get trackingService => 'Tracking service';

  @override
  String get signOut => 'Sign out';

  @override
  String get signIn => 'Sign in';

  @override
  String get notSignedIn => 'Not signed in';

  @override
  String signOutOf(String service) {
    return 'Sign out of $service?';
  }

  @override
  String get checkForUpdates => 'Check for updates';

  @override
  String get checkForUpdatesDesc => 'Notify on a new GitHub release';

  @override
  String get updateChannel => 'Update channel';

  @override
  String get channel => 'Channel';

  @override
  String get stable => 'Stable';

  @override
  String get preRelease => 'Pre-release';

  @override
  String get alpha => 'Alpha';

  @override
  String get checkNow => 'Check now';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get settingDefault => 'Default';

  @override
  String currentlyUsing(String value) {
    return 'Currently: $value';
  }

  @override
  String get dnsOverHttps => 'DNS-over-HTTPS';

  @override
  String get dnsDefault => 'Default (Cloudflare)';

  @override
  String get proxy => 'Proxy';

  @override
  String get proxyProtocol => 'Type';

  @override
  String get proxyHost => 'Host';

  @override
  String get proxyPort => 'Port';

  @override
  String get proxyUsername => 'Username';

  @override
  String get proxyPassword => 'Password';

  @override
  String get optional => 'Optional';

  @override
  String get clearCookies => 'Clear cookies';

  @override
  String get clearCookiesDesc => 'Remove every stored cookie';

  @override
  String notImplementedArea(String area) {
    return '$area — coming soon';
  }

  @override
  String notImplementedService(String service) {
    return '$service doesn\'t support this yet.';
  }

  @override
  String get couldNotLoadResults => 'Couldn\'t load results';

  @override
  String get updateCheckFailed => 'Couldn\'t check for updates';

  @override
  String get highRefreshRate => 'High refresh rate';

  @override
  String get highRefreshRateDesc =>
      'Use the highest refresh rate your screen supports';

  @override
  String get imageSave => 'Save image';

  @override
  String imageSavedTo(String path) {
    return 'Saved to $path';
  }

  @override
  String get imageActionFailed => 'Couldn\'t download the image';

  @override
  String get imageTitleCover => 'Cover';

  @override
  String get imageTitlePage => 'Page';

  @override
  String get imageTitleBanner => 'Banner';

  @override
  String get imageTitleAvatar => 'Profile picture';

  @override
  String get verifyTls => 'Verify certificates';

  @override
  String get verifyTlsDesc =>
      'Reject servers with invalid HTTPS certificates. Turn off only for a source that uses a self-signed one';

  @override
  String get clearCookiesConfirm =>
      'Remove all stored cookies? This may sign you out of some sources.';

  @override
  String get version => 'Version';

  @override
  String get gitHub => 'GitHub';

  @override
  String get gitHubDesc => 'Source, issues and releases';

  @override
  String get discordDesc => 'Community and support';

  @override
  String get supportDeveloper => 'Support the developer';

  @override
  String get buyMeCoffee => 'Buy me a coffee';

  @override
  String get upiId => 'UPI ID';

  @override
  String get upiCopied => 'UPI ID copied';

  @override
  String get donateDesc => 'Support development';

  @override
  String get contributors => 'Contributors';

  @override
  String get contributorsDesc => 'The people who built Dartotsu';

  @override
  String get contributorsLoadFailed => 'Couldn\'t load contributors';

  @override
  String get forks => 'Forks';

  @override
  String get forksDesc => 'Projects built on top of Dartotsu';

  @override
  String get forksEmpty => 'No forks found';

  @override
  String get sectionColors => 'Colors';

  @override
  String get sectionDisplay => 'Display';

  @override
  String get sectionStyle => 'Style';

  @override
  String get sectionCommunity => 'Community';

  @override
  String get sectionAppInfo => 'App Info';

  @override
  String get sectionRequests => 'Requests';

  @override
  String get sectionDnsProxy => 'DNS & Proxy';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingLanguageBody =>
      'Choose the language Dartotsu is shown in. You can change it later in Settings.';

  @override
  String get onboardingPaletteTitle => 'Make it yours';

  @override
  String get onboardingPaletteBody =>
      'Pick a palette. Every accent, from cards to the player, follows it.';

  @override
  String get themeModeAuto => 'Auto';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get onboardingSyncTitle => 'Sync your library';

  @override
  String get onboardingSyncBody =>
      'Sign in with AniList to bring your lists, progress and scores with you. Or skip and browse as a guest.';

  @override
  String get onboardingOpenLinks => 'Open AniList and repo links in Dartotsu';

  @override
  String get onboardingPermsTitle => 'Permissions';

  @override
  String get onboardingPermsBody =>
      'Allow these now so downloads, updates and alerts work without interruptions. You can change them later in system settings.';

  @override
  String get permNotifications => 'Notifications';

  @override
  String get permNotificationsDesc =>
      'Download progress, new episodes and replies';

  @override
  String get permStorage => 'All files access';

  @override
  String get permStorageDesc => 'Save downloads to the public Dartotsu folder';

  @override
  String get permInstall => 'Install updates';

  @override
  String get permInstallDesc => 'Let Dartotsu install its own app updates';

  @override
  String get permBattery => 'Unrestricted battery';

  @override
  String get permBatteryDesc => 'Keep long downloads running in the background';

  @override
  String get permGrant => 'Allow';

  @override
  String get linkOpenInApp => 'Open links in Dartotsu';

  @override
  String get linkOpenInAppDesc => 'Let AniList and repo links open the app';

  @override
  String get reviewsTitle => 'Reviews';

  @override
  String get reviewsEmpty => 'No reviews yet';

  @override
  String get reviewsFailed => 'Couldn\'t load reviews';

  @override
  String get reviewHelpfulQuestion => 'Was this review helpful?';

  @override
  String get reviewVoteFailed => 'Couldn\'t save your vote';

  @override
  String reviewHelpful(int n, int total) {
    return '$n of $total found this helpful';
  }

  @override
  String get calendarTitle => 'Airing schedule';

  @override
  String get calendarToday => 'Today';

  @override
  String get calendarEmpty => 'Nothing airs this day';

  @override
  String get calendarFailed => 'Couldn\'t load the schedule';

  @override
  String calendarChapter(int n) {
    return 'Chapter $n';
  }

  @override
  String get calendarExpected => 'Expected';

  @override
  String get castReceiverFailed => 'The Chromecast did not start its player';

  @override
  String get castPlaybackFailed => 'The device could not play this stream';

  @override
  String get shortcutNothingToContinue => 'Nothing to continue yet';

  @override
  String shortcutNoCalendar(String service) {
    return '$service has no calendar';
  }

  @override
  String calendarEpisode(int n) {
    return 'Episode $n';
  }

  @override
  String get shareAnalytics => 'Share anonymous usage data';

  @override
  String get shareAnalyticsDesc =>
      'Anonymous user counts and crash reports. No account or personal data';

  @override
  String get linkOpenAnilist => 'Open AniList links in Dartotsu';

  @override
  String get linkOpenAnilistDesc =>
      'Turn on link handling so anilist.co links open the app';

  @override
  String get linkSettingsFailed => 'Could not open the system settings';

  @override
  String get discordRichPresence => 'Rich Presence';

  @override
  String get discordBrowsing => 'Show browsing activity';

  @override
  String get discordBrowsingDesc =>
      'Also show the tab, page or profile you are looking at, not only what you watch or read.';

  @override
  String get discordActivityType => 'Activity type';

  @override
  String get discordActivityTypeDesc =>
      'How Discord words it: \"Watching …\" or \"Playing …\". Auto uses Watching for anime and Playing for everything else.';

  @override
  String get discordWatching => 'Watching';

  @override
  String get discordPlaying => 'Playing';

  @override
  String get discordCovers => 'Show covers';

  @override
  String get discordCoversDesc =>
      'Cover art and the Dartotsu icon on the card.';

  @override
  String get discordTimer => 'Show timer';

  @override
  String get discordTimerDesc => 'Elapsed or remaining time under the title.';

  @override
  String get discordButtons => 'Show buttons';

  @override
  String get discordButtonsDesc =>
      '\"View anime / manga\" and \"Open Dartotsu\" buttons.';

  @override
  String get discordHideTitles => 'Hide titles';

  @override
  String get discordHideTitlesDesc =>
      'Replace anime and manga names (and their cover and link) with \"Something private\".';

  @override
  String get discordHideAdult => 'Hide adult titles';

  @override
  String get discordHideAdultDesc =>
      'Show nothing on Discord while you view, watch or read an adult title.';

  @override
  String get pressBackAgain => 'Press back again to quit';

  @override
  String get readerWidePages => 'Wide pages';

  @override
  String get readerWideOff => 'Show as they are';

  @override
  String get readerWideSplit => 'Split in two';

  @override
  String get readerWideRotate => 'Rotate to fit';

  @override
  String get readerWideInvert => 'Other way round';

  @override
  String get readerWideInvertDesc =>
      'Read the other half first, or rotate the other way';

  @override
  String get readerTint => 'Custom color filter';

  @override
  String get readerTintStrength => 'Filter strength';

  @override
  String get readerTintStrengthDesc => '0 turns the filter off';

  @override
  String get readerFlash => 'Flash on page change';

  @override
  String get readerFlashDesc => 'Helps e-ink screens clear ghosting';

  @override
  String get readerFlashDuration => 'Flash length';

  @override
  String get readerFlashEvery => 'Flash every few pages';

  @override
  String get readerFlashColor => 'Flash color';

  @override
  String get readerFlashBlack => 'Black';

  @override
  String get readerFlashWhite => 'White';

  @override
  String get readerFlashBoth => 'White, then black';

  @override
  String get listSearchHint => 'Search this list';

  @override
  String get listSort => 'Sort';

  @override
  String get listFilter => 'Filter';

  @override
  String get listRandom => 'Random title';

  @override
  String get listReverse => 'Reverse order';

  @override
  String get listSortDefault => 'List order';

  @override
  String get listSortScore => 'Your score';

  @override
  String get listSortTitle => 'Title';

  @override
  String get listSortUpdated => 'Last updated';

  @override
  String get listSortProgress => 'Progress';

  @override
  String get listSortReleased => 'Release date';

  @override
  String get listSortAverage => 'Average score';

  @override
  String get listFilterFormat => 'Format';

  @override
  String get listFilterStatus => 'Status';

  @override
  String get listFilterGenres => 'Genres';

  @override
  String get listFilterClear => 'Clear filters';

  @override
  String get listNoMatches => 'Nothing in this list matches';

  @override
  String get discordLogin => 'Log in to Discord';

  @override
  String get discordToken => 'Discord token';

  @override
  String get discordTokenSavedSnack => 'Discord token saved';

  @override
  String get discordTokenRemovedSnack => 'Discord token removed';

  @override
  String get discordRichPresenceRow => 'Discord Rich Presence';

  @override
  String get discordRichPresenceRowOn => 'On · tap to change how it looks';

  @override
  String get discordRichPresenceRowOff =>
      'Show what you are doing on your Discord profile';

  @override
  String get loginCancelled => 'Login cancelled';

  @override
  String get invalidToken => 'Invalid token';

  @override
  String loginFailed(String error) {
    return 'Login failed: $error';
  }

  @override
  String get malLoginFailed => 'MyAnimeList login failed';

  @override
  String get kitsuLoginFailed =>
      'Kitsu login failed. Check your email and password.';

  @override
  String get kitsuLoginTitle => 'Sign in to Kitsu';

  @override
  String get emailOrUsername => 'Email or username';

  @override
  String get password => 'Password';

  @override
  String get kitsuProfile => 'Kitsu profile';

  @override
  String get mangaBakaLoginFailed => 'MangaBaka login failed';

  @override
  String get comickLoginFailed => 'Comick login failed';

  @override
  String get tagline => 'Tagline';

  @override
  String get trending => 'Trending';

  @override
  String get anticipated => 'Anticipated';

  @override
  String get watchlist => 'Watchlist';

  @override
  String get recommendedShows => 'Recommended Shows';

  @override
  String get recommendedMovies => 'Recommended Movies';

  @override
  String get boxOffice => 'Box Office';

  @override
  String get popularMovies => 'Popular Movies';

  @override
  String get popularShows => 'Popular Shows';

  @override
  String get anticipatedMovies => 'Anticipated Movies';

  @override
  String get anticipatedShows => 'Anticipated Shows';

  @override
  String get trendingShows => 'Trending Shows';

  @override
  String get mostWatchedThisWeek => 'Most Watched This Week';

  @override
  String get sortMostViewed => 'Most viewed';

  @override
  String get sortMostFollowed => 'Most followed';

  @override
  String get sortLatestUpdates => 'Latest updates';

  @override
  String get translationStatusLabel => 'Translation';

  @override
  String get weeklySchedule => 'Weekly Schedule';

  @override
  String get mostFollowed => 'Most Followed';

  @override
  String get latestUpdates => 'Latest Updates';

  @override
  String get trendingAnime => 'Trending Anime';

  @override
  String get topRatedAnime => 'Top Rated Anime';

  @override
  String get mostFollowedAnime => 'Most Followed Anime';

  @override
  String get comickProfile => 'Comick profile';

  @override
  String get refreshFromComick => 'Refresh from Comick';

  @override
  String get mangaBakaProfile => 'MangaBaka profile';

  @override
  String get refreshFromMangaBaka => 'Refresh from MangaBaka';

  @override
  String get mangaUpdatesLoginTitle => 'Sign in to MangaUpdates';

  @override
  String get mangaUpdatesProfile => 'MangaUpdates profile';

  @override
  String get mangaUpdatesAnimeStart => 'Anime adaptation starts';

  @override
  String get mangaUpdatesAnimeEnd => 'Anime adaptation ends';

  @override
  String get refreshFromMangaUpdates => 'Refresh from MangaUpdates';

  @override
  String get usernameOnly => 'Username';

  @override
  String get releases => 'Releases';

  @override
  String get artistsLabel => 'Artists';

  @override
  String get authorsLabel => 'Authors';

  @override
  String get publishersLabel => 'Publishers';

  @override
  String get licensedLabel => 'Licensed';

  @override
  String get contentRatingLabel => 'Content rating';

  @override
  String get yesLabel => 'Yes';

  @override
  String get noLabel => 'No';

  @override
  String get ratingSteps => 'Rating steps';

  @override
  String get hideNsfw => 'Hide NSFW';

  @override
  String get hideNsfwSourcesDesc =>
      'Hide sources marked 18+ from the feeds and the source picker. They stay installed.';

  @override
  String get hideNsfwDesc =>
      'Keep adult titles out of feeds and search, and list your own adult entries under Hidden Media.';

  @override
  String get kitsuAccountOptions => 'Kitsu account options';

  @override
  String get mangaBakaAccountOptions => 'MangaBaka account options';

  @override
  String get comickClientId => 'Comick Client ID';

  @override
  String get comickClientIdDesc => 'Custom client ID registered on comick.dev';

  @override
  String get traktClientId => 'Trakt Client ID';

  @override
  String get traktClientIdDesc =>
      'Sign in with your own Trakt app instead of the built-in one';

  @override
  String get traktCreateApp => 'Create a Trakt app';

  @override
  String get traktCreateAppDesc => 'Opens your apps on trakt.tv';

  @override
  String get traktSetupTitle => 'Set up Trakt';

  @override
  String traktSetupHelp(String uris) {
    return 'Trakt needs your own app to sign in. Create one on trakt.tv and add these Redirect URIs, one per line:\n\n$uris\n\nThen paste its Client ID below.';
  }

  @override
  String get traktClientIdMissing => 'Enter your Trakt Client ID to sign in';

  @override
  String traktRedirectHelp(String uris) {
    return 'On trakt.tv/oauth/applications create an app and add these Redirect URIs, one per line:\n\n$uris\n\nThen paste its Client ID here, save and sign in again.';
  }

  @override
  String get couldNotUpdateKitsuSettings =>
      'Could not update your Kitsu settings';

  @override
  String get titleCanonical => 'Canonical';

  @override
  String get titleRomanized => 'Romanized';

  @override
  String get titleLocalized => 'Localized';

  @override
  String get ratingSystem => 'Rating system';

  @override
  String get ratingSimple => 'Simple (3 faces)';

  @override
  String get ratingRegular => 'Regular (5 stars)';

  @override
  String get ratingAdvanced => 'Advanced (10 points)';

  @override
  String get contentFilter => 'Content filter';

  @override
  String get contentSfw => 'Safe for work only';

  @override
  String get contentSometimes => 'Mature content in searches';

  @override
  String get contentEverywhere => 'Mature content everywhere';

  @override
  String get shareToGlobal => 'Share to global feed';

  @override
  String get shareToGlobalDesc =>
      'Let your activity appear in Kitsu\'s global feed.';

  @override
  String get memberSince => 'Member since';

  @override
  String get location => 'Location';

  @override
  String get accountType => 'Account type';

  @override
  String get accountSupporter => 'Supporter';

  @override
  String get accountFree => 'Free';

  @override
  String get accountDetails => 'Account details';

  @override
  String get refreshFromKitsu => 'Refresh from Kitsu';

  @override
  String get simklReadOnly => 'Simkl granted read-only access';

  @override
  String get incognitoEditsBlocked => 'Incognito: list edits are blocked';

  @override
  String serviceError(String service, String error) {
    return '$service: $error';
  }

  @override
  String get incognitoProgressNotSaved => 'Incognito: progress not saved';

  @override
  String progressSet(int progress) {
    return 'Progress set to $progress';
  }

  @override
  String removedFromList(String title) {
    return 'Removed $title from your list';
  }

  @override
  String get following => 'Following';

  @override
  String get followsMutual => 'Mutual';

  @override
  String get followsNotMutual => 'Not mutual';

  @override
  String get homeSections => 'Home sections';

  @override
  String get homeSectionsHint =>
      'Drag to reorder. Hidden sections are never fetched.';

  @override
  String get customListDeleteFailed => 'Failed to delete custom list';

  @override
  String get customListsSaveFailed => 'Failed to save custom lists';

  @override
  String get customListsSaved => 'Custom lists saved';

  @override
  String get listName => 'List name';

  @override
  String get addList => 'Add list';

  @override
  String get voiceActors => 'Voice actors';

  @override
  String voiceActorsIn(String name) {
    return 'Voice actors · $name';
  }

  @override
  String get animeAppearances => 'Anime appearances';

  @override
  String get mangaAppearances => 'Manga appearances';

  @override
  String get voicedCharacters => 'Voiced characters';

  @override
  String get animeCredits => 'Anime credits';

  @override
  String get mangaCredits => 'Manga credits';

  @override
  String get mainProductions => 'Main productions';

  @override
  String get otherWorks => 'Other works';

  @override
  String get prequel => 'Prequel';

  @override
  String get sequel => 'Sequel';

  @override
  String get previousSeason => 'Previous season';

  @override
  String get thisSeason => 'This season';

  @override
  String get nextSeason => 'Next season';

  @override
  String get voiceRoles => 'Voice roles';

  @override
  String get staffPositions => 'Staff positions';

  @override
  String get mangaWorks => 'Manga works';

  @override
  String get malProfile => 'MyAnimeList profile';

  @override
  String get refreshFromMal => 'Refresh from MyAnimeList';

  @override
  String get repullProfileCounts => 'Re-pull your profile and counts';

  @override
  String get refreshed => 'Refreshed';

  @override
  String get simklProfile => 'Simkl profile';

  @override
  String get traktProfile => 'Trakt profile';

  @override
  String get refreshFromSimkl => 'Refresh from Simkl';

  @override
  String get refreshFromTrakt => 'Refresh from Trakt';

  @override
  String get repullProfileLibrary => 'Re-pull your profile and library';

  @override
  String get simklSignInToSearch => 'Sign in to Simkl to search';

  @override
  String get dropRate => 'Drop rate';

  @override
  String get simklAttribution =>
      'Data and artwork provided by Simkl. View on Simkl';

  @override
  String get traktAttribution =>
      'Data and artwork provided by Trakt. View on Trakt';

  @override
  String get listsLiked => 'Liked';

  @override
  String get listsYours => 'Yours';

  @override
  String get traktVip => 'VIP';

  @override
  String get traktVipMember => 'Trakt VIP Member';

  @override
  String get onHold => 'On hold';

  @override
  String get scoredBy => 'Scored by';

  @override
  String get planToWatch => 'Plan to watch';

  @override
  String get planToRead => 'Plan to read';

  @override
  String get timesRewatched => 'Times rewatched';

  @override
  String get timesReread => 'Times reread';

  @override
  String get comments => 'Comments';

  @override
  String get moviesAndSeries => 'Movies & Series';

  @override
  String get simklMoviesOnly => 'Movies & series only';

  @override
  String get simklMoviesOnlyDesc =>
      'Replaces the Anime tab: Movies first, then Shows with a couple of anime rows';

  @override
  String get trackingOnly => 'Tracking only';

  @override
  String get signedIn => 'Signed in';

  @override
  String get searchLanguage => 'Search language';

  @override
  String get savedToList => 'Saved to your list';

  @override
  String get removedFromYourList => 'Removed from your list';

  @override
  String get retry => 'Retry';

  @override
  String get synopsis => 'Synopsis';

  @override
  String get details => 'Details';

  @override
  String get addToList => 'Add to List';

  @override
  String get trailer => 'Trailer';

  @override
  String get trailerQuality => 'Trailer quality';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get detailStale =>
      'AniList could not be reached. This is saved information and may be outdated.';

  @override
  String get copyLink => 'Copy link';

  @override
  String get openInBrowser => 'Open in browser';

  @override
  String viewOnSource(String source) {
    return 'View on $source';
  }

  @override
  String episodeAirsIn(int ep, String time) {
    return 'Episode $ep airs in $time';
  }

  @override
  String nextEpisodeIn(String time) {
    return 'Next episode in $time';
  }

  @override
  String chapterExpectedIn(int chapter, String time) {
    return 'Chapter $chapter expected in about $time';
  }

  @override
  String get logPathCopied => 'Log file path copied to clipboard';

  @override
  String get animeSource => 'Anime source';

  @override
  String get mangaSource => 'Manga source';

  @override
  String get popular => 'Popular';

  @override
  String get allCustomLists => 'All custom lists';

  @override
  String get simklTitleLanguage => 'Anime title language';

  @override
  String get titleLanguageEnglish => 'English';

  @override
  String get titleLanguageRomaji => 'Romaji';

  @override
  String get simklListsTrending => 'Trending';

  @override
  String get simklListsMostLiked => 'Most liked';

  @override
  String get simklListsMostFollowed => 'Most followed';

  @override
  String get simklListsOfficial => 'Official';

  @override
  String simklListTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titles',
      one: '1 title',
    );
    return '$_temp0';
  }

  @override
  String get people => 'People';

  @override
  String get mostComments => 'Most comments';

  @override
  String get alphabetical => 'Alphabetical';

  @override
  String get latest => 'Latest';

  @override
  String get saved => 'Saved';

  @override
  String get nothingMatched => 'Nothing matched';

  @override
  String get nothingSavedFromSource => 'Nothing saved from this source yet';

  @override
  String get sourceReturnedNothing => 'This source returned nothing';

  @override
  String get checkConnectionOrSource =>
      'Check your connection or try another source.';

  @override
  String get tryDifferentSearch => 'Try a different search term.';

  @override
  String get savedTitlesAppearHere =>
      'Titles you add to your list appear here.';

  @override
  String get tryOtherFeed => 'Try the other feed or search instead.';

  @override
  String searchSource(String source) {
    return 'Search $source';
  }

  @override
  String get animeExtensions => 'Anime Extensions';

  @override
  String get mangaExtensions => 'Manga Extensions';

  @override
  String get nothingHereYet => 'Nothing here yet';

  @override
  String get savedOnDeviceUntilLogin =>
      'Everything below is saved on this device until you do.';

  @override
  String get yourProfile => 'Your profile';

  @override
  String get activity => 'Activity';

  @override
  String get extensions => 'Extensions';

  @override
  String get logOut => 'Log out';

  @override
  String get logIn => 'Log in';

  @override
  String get logOutConfirm => 'Are you sure you want to log out?';

  @override
  String get incognitoMode => 'Incognito mode';

  @override
  String get alsoBlockListEdits => 'Also block list edits';

  @override
  String get offlineMode => 'Offline mode';

  @override
  String get switchService => 'Switch service';

  @override
  String logOutOf(String name) {
    return 'Log out of $name';
  }

  @override
  String get loggedIn => 'Logged in';

  @override
  String get notifications => 'Notifications';

  @override
  String get nothingNew => 'Nothing new';

  @override
  String get thisWeek => 'This week';

  @override
  String get listOnly => 'List Only';

  @override
  String get notInList => 'Not In List';

  @override
  String get filter => 'Filter';

  @override
  String get searchResults => 'Search Results';

  @override
  String get recentSearches => 'Recent searches';

  @override
  String get searchOrSetFilter => 'Search or set a filter';

  @override
  String get filters => 'Filters';

  @override
  String get showLess => 'Show less';

  @override
  String get showAll => 'Show all';

  @override
  String get apply => 'Apply';

  @override
  String get preview => 'Preview';

  @override
  String get preset => 'Preset';

  @override
  String get cardNormal => 'Normal';

  @override
  String get cardOnCard => 'On card';

  @override
  String get cardInCard => 'In card';

  @override
  String get size => 'Size';

  @override
  String get cardWidth => 'Card width';

  @override
  String get compact => 'Compact';

  @override
  String get coverAndTitleOnly => 'Cover and title only';

  @override
  String get titleLines => 'Title lines';

  @override
  String get shape => 'Shape';

  @override
  String get posterShape => 'Poster shape';

  @override
  String get cornerRadius => 'Corner radius';

  @override
  String get off => 'Off';

  @override
  String get topLeft => 'Top left';

  @override
  String get topRight => 'Top right';

  @override
  String get bottomLeft => 'Bottom left';

  @override
  String get bottomRight => 'Bottom right';

  @override
  String get overlays => 'Overlays';

  @override
  String get progressCount => 'Progress / count';

  @override
  String get pill => 'Pill';

  @override
  String get bar => 'Bar';

  @override
  String get outside => 'Outside';

  @override
  String get scoreBadge => 'Score badge';

  @override
  String get airingDot => 'Airing dot';

  @override
  String get updateAvailable => 'Update available';

  @override
  String get notInstalled => 'Not installed';

  @override
  String get done => 'Done';

  @override
  String get searchOrEnterUrl => 'Search or enter URL';

  @override
  String get refresh => 'Refresh';

  @override
  String get animePlanetRank => 'Rank';

  @override
  String get animePlanetMagazine => 'Magazine';

  @override
  String get animePlanetRefreshLists => 'Refresh your lists';

  @override
  String get animePlanetRefreshListsDesc =>
      'Read your Anime-Planet lists again';

  @override
  String get animePlanetLocalNote =>
      'Sign in to save changes to your Anime-Planet account. Until then they stay on this device';

  @override
  String get share => 'Share';

  @override
  String get characters => 'Characters';

  @override
  String get staff => 'Staff';

  @override
  String get readMore => 'Read more';

  @override
  String get couldNotLoadList => 'Could not load the list';

  @override
  String get logInToFavourite => 'Log in to add favourites';

  @override
  String get alsoKnownAs => 'Also known as';

  @override
  String get hideSpoilerNames => 'Hide spoiler names';

  @override
  String get showSpoilerNames => 'Show spoiler names';

  @override
  String get favourited => 'Favourited';

  @override
  String get favourite => 'Favourite';

  @override
  String get couldNotOpenTitle => 'Could not open this title';

  @override
  String get nobodyHereYet => 'Nobody here yet';

  @override
  String get noMatches => 'No matches';

  @override
  String get gridView => 'Grid view';

  @override
  String get fullWidth => 'Full width';

  @override
  String get userNotFound => 'User not found';

  @override
  String get couldNotUpdateFollow => 'Could not update follow';

  @override
  String followedUser(String name) {
    return 'Followed $name';
  }

  @override
  String unfollowedUser(String name) {
    return 'Unfollowed $name';
  }

  @override
  String get messages => 'Messages';

  @override
  String get logInToSeeMessages => 'Log in to see your messages';

  @override
  String get editActivity => 'Edit activity';

  @override
  String get newActivity => 'New activity';

  @override
  String get editMessage => 'Edit message';

  @override
  String get writeMessage => 'Write a message';

  @override
  String get editReply => 'Edit reply';

  @override
  String get posted => 'Posted';

  @override
  String get couldNotPost => 'Could not post';

  @override
  String get nothingToPreview => 'Nothing to preview';

  @override
  String get writeSomethingHint =>
      'Write something… AniList markdown works here';

  @override
  String get privateMessage => 'Private message';

  @override
  String get post => 'Post';

  @override
  String get nothingHere => 'Nothing here';

  @override
  String get noAnimeProgress => 'No anime progress';

  @override
  String get noMangaProgress => 'No manga progress';

  @override
  String get noMessages => 'No messages';

  @override
  String get writeMessageHint => 'Write a message…';

  @override
  String get shareSomethingHint => 'Share something…';

  @override
  String get all => 'All';

  @override
  String get anime => 'Anime';

  @override
  String get manga => 'Manga';

  @override
  String get count => 'Count';

  @override
  String get hoursWatched => 'Hours watched';

  @override
  String get chaptersRead => 'Chapters read';

  @override
  String get meanScore => 'Mean score';

  @override
  String get noStatsYet => 'No stats yet';

  @override
  String get totalEntries => 'Total entries';

  @override
  String get episodesWatched => 'Episodes watched';

  @override
  String get daysWatched => 'Days watched';

  @override
  String get volumesRead => 'Volumes read';

  @override
  String get standardDeviation => 'Standard deviation';

  @override
  String get showMore => 'Show more';

  @override
  String get followsYou => 'Follows you';

  @override
  String get nobodyYet => 'Nobody yet';

  @override
  String get logInToLike => 'Log in to like';

  @override
  String get failedToLikeActivity => 'Failed to like activity';

  @override
  String get deleteActivityConfirm => 'Delete activity?';

  @override
  String get deletedActivity => 'Deleted activity';

  @override
  String get failedToDeleteActivity => 'Failed to delete activity';

  @override
  String get subscribed => 'Subscribed';

  @override
  String get unsubscribed => 'Unsubscribed';

  @override
  String get failedToUpdateSubscription => 'Failed to update subscription';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get likedBy => 'Liked by';

  @override
  String get follow => 'Follow';

  @override
  String get nameCopied => 'Name copied';

  @override
  String get followsEachOther => 'Follows each other';

  @override
  String get unfollow => 'Unfollow';

  @override
  String get userIdCopied => 'User id copied';

  @override
  String get shareProfile => 'Share profile';

  @override
  String get copyUserId => 'Copy user id';

  @override
  String get failedToDelete => 'Failed to delete';

  @override
  String get failedToLike => 'Failed to like';

  @override
  String get replies => 'Replies';

  @override
  String get reply => 'Reply';

  @override
  String get noRepliesYet => 'No replies yet';

  @override
  String get favouriteAnime => 'Favourite anime';

  @override
  String get favouriteManga => 'Favourite manga';

  @override
  String get favouriteCharacters => 'Favourite characters';

  @override
  String get favouriteStaff => 'Favourite staff';

  @override
  String get favouriteStudios => 'Favourite studios';

  @override
  String get noFavouritesYet => 'No favourites yet';

  @override
  String get yourStory => 'Your story';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get justNow => 'Just now';

  @override
  String get openImage => 'Open image';

  @override
  String get hideSpoiler => 'Hide spoiler';

  @override
  String get showSpoiler => 'Show spoiler';

  @override
  String get status => 'Status';

  @override
  String get score => 'Score';

  @override
  String get started => 'Started';

  @override
  String get completed => 'Completed';

  @override
  String get private => 'Private';

  @override
  String get hideFromStatusLists => 'Hide from status lists';

  @override
  String get totalRepeats => 'Total repeats';

  @override
  String get other => 'Other';

  @override
  String get customLists => 'Custom lists';

  @override
  String get activeDays => 'Active days';

  @override
  String get longestStreak => 'Longest streak';

  @override
  String get currentStreak => 'Current streak';

  @override
  String get tapOrHoverDay => 'Tap or hover a day';

  @override
  String get less => 'Less';

  @override
  String get more => 'More';

  @override
  String epIn(int ep, String time) {
    return 'Ep $ep in $time';
  }

  @override
  String get sectionLoading => 'Loading';

  @override
  String get querySize => 'Query size';

  @override
  String get querySizeDesc =>
      'One big query loads every row (and a whole profile) in a single request. Split queries send a small request per row or per profile part: each is quick and parts appear as they arrive.';

  @override
  String get oneBig => 'One big';

  @override
  String get split => 'Split';

  @override
  String get sectionSocial => 'Social';

  @override
  String get systemNotifications => 'System notifications';

  @override
  String get feedLayout => 'Feed layout';

  @override
  String sectionsShown(int shown, int total) {
    return '$shown of $total shown — tap to pick and reorder';
  }

  @override
  String labelSections(String label) {
    return '$label sections';
  }

  @override
  String get accountOptions => 'Account options';

  @override
  String get anilistAccountOptions => 'AniList account options';

  @override
  String get sectionPrivacy => 'Privacy';

  @override
  String get hidePrivateEntries => 'Hide private entries';

  @override
  String get hidePrivateEntriesDesc =>
      'Keep entries marked private on AniList out of the feed';

  @override
  String get anilistExcludeList => 'Exclude your list';

  @override
  String get anilistExcludeListDesc =>
      'Keep titles already on your AniList out of the anime and manga pages and the recommended row';

  @override
  String get anilistProfile => 'AniList profile';

  @override
  String get refreshFromAnilist => 'Refresh from AniList';

  @override
  String get couldNotUpdateAnilistSettings =>
      'Could not update AniList settings';

  @override
  String get sectionNames => 'Names';

  @override
  String get titleLanguage => 'Title language';

  @override
  String get titleLanguageDesc =>
      'How titles are written everywhere, e.g. Attack on Titan / Shingeki no Kyojin / 進撃の巨人.';

  @override
  String get staffCharacterNames => 'Staff and character names';

  @override
  String get sectionLists => 'Lists';

  @override
  String get scoreFormat => 'Score format';

  @override
  String get sortListsBy => 'Sort lists by';

  @override
  String labelCustomLists(String label) {
    return '$label custom lists';
  }

  @override
  String customListsCount(int count) {
    return '$count lists — tap to add or remove';
  }

  @override
  String get mergeActivities => 'Merge activities';

  @override
  String minutesCount(int count) {
    return '$count mins';
  }

  @override
  String get timezone => 'Timezone';

  @override
  String get notSet => 'Not set';

  @override
  String get airingNotifications => 'Airing notifications';

  @override
  String get airingNotificationsDesc =>
      'Get notified when an episode of a followed show airs';

  @override
  String get displayAdultContent => 'Display adult content';

  @override
  String get displayAdultContentDesc =>
      'Include 18+ titles in browse, search and feeds';

  @override
  String get restrictMessages => 'Restrict messages to following';

  @override
  String get restrictMessagesDesc => 'Only people you follow can message you';

  @override
  String get sectionServices => 'Services';

  @override
  String get novel => 'Novel';

  @override
  String labelService(String label) {
    return '$label service';
  }

  @override
  String nameSettings(String name) {
    return '$name settings';
  }

  @override
  String extensionBridgeOptions(String name) {
    return 'Options from the $name extension bridge';
  }

  @override
  String extensionServiceFailed(String name, String error) {
    return '$name could not start: $error';
  }

  @override
  String get importLists => 'Import lists';

  @override
  String get importListsDesc =>
      'From Aniyomi, Mihon / Tachiyomi or Kotatsu backups';

  @override
  String get exportLists => 'Export lists';

  @override
  String get exportListsDesc => 'To an Aniyomi, Mihon or Kotatsu backup';

  @override
  String get sectionBrowse => 'Browse';

  @override
  String get readingTab => 'Reading tab';

  @override
  String get readingTabDesc => 'Which extensions the last tab shows';

  @override
  String get firstTab => 'First tab';

  @override
  String get firstTabDesc =>
      'Which extensions the first tab shows. Pick manga here and novel on the reading tab to drop anime from the bar';

  @override
  String get novelExtensions => 'Novel Extensions';

  @override
  String get defaultFeed => 'Default feed';

  @override
  String get defaultFeedDesc => 'Which list a source opens with';

  @override
  String noServiceSupports(String type) {
    return 'No service supports $type';
  }

  @override
  String sourcesLoading(String name, int loaded, int installed) {
    return '$name · $loaded of $installed sources loading';
  }

  @override
  String noExtensionServiceSupportsHere(String type) {
    return 'No extension service supports $type here.';
  }

  @override
  String get loadDataFrom => 'Load data from';

  @override
  String noInstalledSourcesYet(String type) {
    return 'No installed $type sources yet.';
  }

  @override
  String extensionNotInstalled(String name) {
    return 'The extension for $name is not installed';
  }

  @override
  String get thisSource => 'this source';

  @override
  String failedToAddRepository(String error) {
    return 'Failed to add repository: $error';
  }

  @override
  String installedType(String type) {
    return 'Installed $type';
  }

  @override
  String availableType(String type) {
    return 'Available $type';
  }

  @override
  String noInstalledExtensions(String type) {
    return 'No installed $type extensions';
  }

  @override
  String noAvailableExtensions(String type) {
    return 'No available $type extensions';
  }

  @override
  String get nothingToShowYet => 'Nothing to show yet';

  @override
  String get addTitlesHint =>
      'Add some titles to your list and they\'ll appear here.';

  @override
  String get couldntLoad => 'Couldn\'t load';

  @override
  String get progressStyleHint =>
      'Pill and bar overlay the poster; outside shows the same count as plain text instead — pick one.';

  @override
  String get nixManagedUpdate =>
      'This build is managed by Nix — run \"nix flake update\" on your flake and rebuild instead of updating from here';

  @override
  String autoUpdateFailed(String error) {
    return 'Automatic update failed ($error) — opening the download page instead';
  }

  @override
  String get unknownPreference => 'Unknown preference';

  @override
  String unsupportedPreferenceType(String type) {
    return 'Unsupported preference type $type';
  }

  @override
  String get notYetReleased => 'Not Yet Released';

  @override
  String get notStarted => 'Not Started';

  @override
  String get country => 'Country';

  @override
  String get sort => 'Sort';

  @override
  String get chooseBackupDialog => 'Choose an Aniyomi, Mihon or Kotatsu backup';

  @override
  String get importListsHint =>
      'Bring a library over from Aniyomi, Mihon / Tachiyomi or Kotatsu. Titles, covers, progress and categories are kept.';

  @override
  String get chooseBackupFile => 'Choose backup file';

  @override
  String importAnimeCount(int count) {
    return 'Import $count anime';
  }

  @override
  String importMangaCount(int count) {
    return 'Import $count manga';
  }

  @override
  String get mergeWithExisting => 'Merge with existing lists';

  @override
  String get mergeWithExistingDesc =>
      'Keeps what you already have; off replaces matching titles';

  @override
  String get chooseAnother => 'Choose another';

  @override
  String get import => 'Import';

  @override
  String animeCount(int count) {
    return '$count anime';
  }

  @override
  String mangaCount(int count) {
    return '$count manga';
  }

  @override
  String savedPath(String path) {
    return 'Saved $path';
  }

  @override
  String exportFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String get nothingInLocalLists => 'Nothing in your local lists yet.';

  @override
  String exportsSummary(int anime, int manga) {
    return 'Exports $anime anime and $manga manga from your local lists. Kotatsu only supports manga.';
  }

  @override
  String get saveToFolder => 'Save to folder';

  @override
  String get formatAnimeManga => 'Anime and manga · .tachibk';

  @override
  String get formatMangaTachibk => 'Manga only · .tachibk';

  @override
  String get formatMangaZip => 'Manga only · .zip';

  @override
  String get genres => 'Genres';

  @override
  String get relations => 'Relations';

  @override
  String get recommendations => 'Recommendations';

  @override
  String get openings => 'Openings';

  @override
  String get endings => 'Endings';

  @override
  String get background => 'Background';

  @override
  String get links => 'Links';

  @override
  String get rank => 'Rank';

  @override
  String get members => 'Members';

  @override
  String get favorites => 'Favorites';

  @override
  String get episodes => 'Episodes';

  @override
  String get chapters => 'Chapters';

  @override
  String get volumes => 'Volumes';

  @override
  String get format => 'Format';

  @override
  String get source => 'Source';

  @override
  String get duration => 'Duration';

  @override
  String minutesPerEpisode(int minutes) {
    return '$minutes min per ep';
  }

  @override
  String get rating => 'Rating';

  @override
  String get studio => 'Studio';

  @override
  String get serialization => 'Serialization';

  @override
  String get season => 'Season';

  @override
  String get year => 'Year';

  @override
  String get filterAny => 'Any';

  @override
  String get broadcast => 'Broadcast';

  @override
  String get aired => 'Aired';

  @override
  String get published => 'Published';

  @override
  String get popularity => 'Popularity';

  @override
  String get community => 'Community';

  @override
  String get watching => 'Watching';

  @override
  String get reading => 'Reading';

  @override
  String get dropped => 'Dropped';

  @override
  String get unfinished => 'Unfinished';

  @override
  String get planned => 'Planned';

  @override
  String get trailers => 'Trailers';

  @override
  String get ratings => 'Ratings';

  @override
  String get originalTitle => 'Original';

  @override
  String get titleLabel => 'Title';

  @override
  String get votes => 'Votes';

  @override
  String get watchedStat => 'Watched';

  @override
  String get runtime => 'Runtime';

  @override
  String get director => 'Director';

  @override
  String get network => 'Network';

  @override
  String get certification => 'Certification';

  @override
  String get airs => 'Airs';

  @override
  String get budget => 'Budget';

  @override
  String get revenue => 'Revenue';

  @override
  String get released => 'Released';

  @override
  String get tags => 'Tags';

  @override
  String get author => 'Author';

  @override
  String get born => 'Born';

  @override
  String get died => 'Died';

  @override
  String get birthplace => 'Birthplace';

  @override
  String get department => 'Department';

  @override
  String get website => 'Website';

  @override
  String get established => 'Established';

  @override
  String get manhwa => 'Manhwa';

  @override
  String get manhua => 'Manhua';

  @override
  String get novels => 'Novels';

  @override
  String get thisMonth => 'This month';

  @override
  String get movies => 'Movies';

  @override
  String get shows => 'Shows';

  @override
  String get moviesWatched => 'Movies Watched';

  @override
  String get showsWatched => 'Shows Watched';

  @override
  String get moviesCollected => 'Movies Collected';

  @override
  String get showsCollected => 'Shows Collected';

  @override
  String get rewatching => 'Rewatching';

  @override
  String get rereading => 'Rereading';

  @override
  String get watchedStatus => 'Watched';

  @override
  String get planning => 'Planning';

  @override
  String get paused => 'Paused';

  @override
  String get watch => 'Watch';

  @override
  String get read => 'Read';

  @override
  String get finished => 'Finished';

  @override
  String get releasing => 'Releasing';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get hiatus => 'Hiatus';

  @override
  String get remove => 'Remove';

  @override
  String syncToService(String service) {
    return 'Sync to $service';
  }

  @override
  String syncedToService(String service) {
    return 'Synced to $service';
  }

  @override
  String get latestReleases => 'Latest Releases';

  @override
  String get topRated => 'Top Rated';

  @override
  String localSection(String title) {
    return '$title · Local';
  }

  @override
  String get localEntryNote =>
      'This title is only in your local list on this device. Editing is turned off here because it could clash with your account list; you can still remove it.';

  @override
  String get cardPresetPoster => 'Poster';

  @override
  String get cardPresetCard => 'Card';

  @override
  String get cardPresetCozy => 'Cozy';

  @override
  String get sortTopRated => 'Top rated';

  @override
  String get sortMostPopular => 'Most popular';

  @override
  String get sortTrending => 'Trending';

  @override
  String get sortNewest => 'Newest';

  @override
  String get sortAz => 'A–Z';

  @override
  String get sortMostFavourited => 'Most favourited';

  @override
  String get anyCountry => 'Any country';

  @override
  String get orderScore => 'Score';

  @override
  String get orderTitle => 'Title';

  @override
  String get orderLastUpdated => 'Last Updated';

  @override
  String get orderLastAdded => 'Last Added';

  @override
  String get never => 'Never';

  @override
  String get always => 'Always';

  @override
  String get scorePoint100 => '100 Point';

  @override
  String get scorePoint10Decimal => '10 Point Decimal';

  @override
  String get scorePoint10 => '10 Point';

  @override
  String get scorePoint5 => '5 Star';

  @override
  String get scorePoint3 => '3 Point Smiley';

  @override
  String hoursCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String weeksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String get resumeTitle => 'Resume';

  @override
  String get resumeSourceMissing => 'Install this title\'s source to resume';

  @override
  String get resumeRemove => 'Remove from resume';

  @override
  String resumeAt(String time) {
    return '$time left';
  }

  @override
  String resumePage(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get continueWatching => 'Continue Watching';

  @override
  String splitSection(String section, String kind) {
    return '$section · $kind';
  }

  @override
  String get continueReading => 'Continue Reading';

  @override
  String get favouriteAnimeSection => 'Favourite Anime';

  @override
  String get favouriteMangaSection => 'Favourite Manga';

  @override
  String get plannedAnime => 'Planned Anime';

  @override
  String get plannedManga => 'Planned Manga';

  @override
  String get completedAnime => 'Completed Anime';

  @override
  String get completedManga => 'Completed Manga';

  @override
  String get hiddenMedia => 'Hidden Media';

  @override
  String get recentUpdates => 'Recent Updates';

  @override
  String get trendingNow => 'Trending Now';

  @override
  String get popularThisSeason => 'Popular This Season';

  @override
  String get trendingMovies => 'Trending Movies';

  @override
  String get topRatedSeries => 'Top Rated Series';

  @override
  String get mostFavouriteSeries => 'Most Favourite Series';

  @override
  String get popularAnime => 'Popular Anime';

  @override
  String get trendingManhwa => 'Trending Manhwa';

  @override
  String get trendingNovels => 'Trending Novels';

  @override
  String get topRatedManga => 'Top Rated Manga';

  @override
  String get mostFavouriteManga => 'Most Favourite Manga';

  @override
  String get popularManga => 'Popular Manga';

  @override
  String get topMovies => 'Top Movies';

  @override
  String get topOna => 'Top ONA';

  @override
  String get topOva => 'Top OVA';

  @override
  String get mostPopular => 'Most Popular';

  @override
  String get mostFavourite => 'Most Favourite';

  @override
  String get upcoming => 'Upcoming';

  @override
  String get topManga => 'Top Manga';

  @override
  String get topManhwa => 'Top Manhwa';

  @override
  String get topManhua => 'Top Manhua';

  @override
  String get topNovels => 'Top Novels';

  @override
  String get topOneShots => 'Top One-shots';

  @override
  String get trendingMoviesToday => 'Trending Movies Today';

  @override
  String get trendingShowsToday => 'Trending Shows Today';

  @override
  String get trendingMoviesWeek => 'Trending Movies This Week';

  @override
  String get trendingShowsWeek => 'Trending Shows This Week';

  @override
  String get mostWatchedMoviesMonth => 'Most Watched Movies This Month';

  @override
  String get mostWatchedShowsMonth => 'Most Watched Shows This Month';

  @override
  String get trendingThisWeek => 'Trending This Week';

  @override
  String get mostWatchedThisMonth => 'Most Watched This Month';

  @override
  String get repoLinksAdded => 'Repo links added';

  @override
  String repoLinkConfirm(String url) {
    return 'Add this repository?\n\n$url\n\nOnly add repositories from sources you trust.';
  }

  @override
  String get errorGettingAnilistData => 'Error getting data from AniList.';

  @override
  String get navInfo => 'INFO';

  @override
  String get navComments => 'COMMENTS';

  @override
  String get playerNotAvailable => 'The player is not available yet';

  @override
  String deepLinkInitialError(String error) {
    return 'Error getting initial deep link: $error';
  }

  @override
  String deepLinkOpenError(String error) {
    return 'Error Opening link: $error';
  }

  @override
  String linkCantBeOpened(String link) {
    return 'This link can\'t be opened: $link';
  }

  @override
  String linkOpenError(String error) {
    return 'Error opening link: $error';
  }

  @override
  String get progress => 'Progress';

  @override
  String get notes => 'Notes';

  @override
  String serviceNotFound(String id) {
    return 'Service \"$id\" not found';
  }

  @override
  String get glassEffectEnabled => 'Glass effect enabled';

  @override
  String get glassEffectDisabled => 'Glass effect disabled';

  @override
  String get materialYouEnabled => 'Material You enabled';

  @override
  String get materialYouDisabled => 'Material You disabled';

  @override
  String get darkModeEnabled => 'Dark mode enabled';

  @override
  String get darkModeDisabled => 'Dark mode disabled';

  @override
  String get animeList => 'Anime list';

  @override
  String get mangaList => 'Manga list';

  @override
  String ownerAnimeList(String owner) {
    return '$owner\'s anime list';
  }

  @override
  String ownerMangaList(String owner) {
    return '$owner\'s manga list';
  }

  @override
  String get loadingList => 'Loading list';

  @override
  String get earlier => 'Earlier';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String minutesAgoShort(int count) {
    return '${count}m ago';
  }

  @override
  String hoursAgoShort(int count) {
    return '${count}h ago';
  }

  @override
  String daysAgoShort(int count) {
    return '${count}d ago';
  }

  @override
  String weeksAgoShort(int count) {
    return '${count}w ago';
  }

  @override
  String get couldntLoadSource => 'Couldn\'t load this source';

  @override
  String get followers => 'Followers';

  @override
  String couldntLoadTitle(String title) {
    return 'Couldn\'t load $title';
  }

  @override
  String userTitle(String name, String title) {
    return '$name · $title';
  }

  @override
  String get couldntLoadProfile => 'Couldn\'t load this profile';

  @override
  String get profile => 'Profile';

  @override
  String get feed => 'Feed';

  @override
  String get stats => 'Stats';

  @override
  String get received => 'Received';

  @override
  String get sent => 'Sent';

  @override
  String get global => 'Global';

  @override
  String get couldntLoadPage => 'Couldn\'t load this page';

  @override
  String get couldntLoadAllDetails => 'Couldn\'t load all details';

  @override
  String get series => 'Series';

  @override
  String get studios => 'Studios';

  @override
  String get users => 'Users';

  @override
  String repositoriesTitle(String type) {
    return '$type Repositories';
  }

  @override
  String get repositoryUrl => 'Repository URL';

  @override
  String get downloadingRepository => 'Downloading repository…';

  @override
  String get noRepositories => 'No repositories added';

  @override
  String repoExtensionsCount(String count) {
    return '$count extensions';
  }

  @override
  String get searchExtensions => 'Search extensions...';

  @override
  String deletePluginTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get deletePluginMessage =>
      'Are you sure you want to delete this plugin?';

  @override
  String pluginDeleted(String name) {
    return '$name deleted';
  }

  @override
  String pluginNotInRepo(String name) {
    return '$name is not available in the configured repo';
  }

  @override
  String get pluginFetchFailed => 'Failed to fetch plugin info';

  @override
  String installPluginTitle(String name) {
    return 'Install $name';
  }

  @override
  String get installedState => 'Installed';

  @override
  String updatePluginTitle(String name) {
    return 'Update $name';
  }

  @override
  String get errorLabel => 'Error:';

  @override
  String get stackTraceDetails => 'Details (Stack Trace)';

  @override
  String get shareLogFile => 'Share log file';

  @override
  String get copyLogs => 'Copy Logs';

  @override
  String noListToEdit(String service) {
    return '$service has no list to edit';
  }

  @override
  String get couldNotReadFile => 'Could not read that file';

  @override
  String importedSummary(int anime, int manga) {
    return 'Imported $anime anime and $manga manga';
  }

  @override
  String alreadyThere(int count) {
    return ' · $count already there';
  }

  @override
  String get airingNow => 'Airing now';

  @override
  String get topRatedMovies => 'Top rated movies';

  @override
  String get koreanDramas => 'Korean Dramas';

  @override
  String get chineseDramas => 'Chinese Dramas';

  @override
  String get japaneseDramas => 'Japanese Dramas';

  @override
  String get thaiDramas => 'Thai Dramas';

  @override
  String get turkishDramas => 'Turkish Dramas';

  @override
  String get miniSeries => 'Mini Series';

  @override
  String get topRatedShows => 'Top rated shows';

  @override
  String get recommendedSection => 'Recommended';

  @override
  String get syncRow => 'Sync lists';

  @override
  String get syncRowDesc =>
      'Mirror one service\'s list onto your other accounts';

  @override
  String get syncTitle => 'Sync';

  @override
  String get syncMainService => 'Main service';

  @override
  String get syncMainServiceDesc =>
      'Its list is the source of truth; every other signed-in service is updated to match';

  @override
  String get syncAuto => 'Auto sync';

  @override
  String get syncAutoDesc =>
      'Fetch and sync in the background when the app opens and every 30 minutes';

  @override
  String get syncAddMissing => 'Add missing entries';

  @override
  String get syncAddMissingDesc =>
      'Also add entries the other service doesn\'t have yet';

  @override
  String get syncDelete => 'Delete what the main service doesn\'t have';

  @override
  String get syncDeleteDesc =>
      'Remove entries from the other services that are not on the main list. Only entries that can be matched to a title are removed, so things like Simkl movies and series stay';

  @override
  String get syncDeleteTitle => 'Delete entries?';

  @override
  String syncDeleteConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '1 entry',
    );
    return '$_temp0 that are not on your main list will be deleted from the other services. This cannot be undone.';
  }

  @override
  String get syncDeleteAction => 'Delete';

  @override
  String get syncToDelete => 'To delete';

  @override
  String get syncDeletedNote => 'Will be deleted';

  @override
  String get syncOnlyForward => 'Keep further progress';

  @override
  String get syncOnlyForwardDesc =>
      'Don\'t lower the progress of a service that is already ahead';

  @override
  String get animePlanetWontWatch => 'Won\'t watch';

  @override
  String get animePlanetWontRead => 'Won\'t read';

  @override
  String get animePlanetNewList => 'New list name';

  @override
  String get syncPrivate => 'Private entries';

  @override
  String get syncPrivateDesc =>
      'What to do with entries you keep private. A service with a private option gets them private; others would show them publicly';

  @override
  String get syncPrivateModeAsk => 'Ask';

  @override
  String get syncPrivateModeSync => 'Sync them';

  @override
  String get syncPrivateModeSkip => 'Skip them';

  @override
  String get syncPrivateTitle => 'Private entries';

  @override
  String syncPrivateAsk(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries are private',
      one: '1 entry is private',
    );
    return '$_temp0. Services with a private option (AniList, Kitsu, MangaBaka) will get them as private; the other services have no private option and would show them publicly. Sync them? Your answer is remembered; change it under Sync options.';
  }

  @override
  String get syncPrivateInclude => 'Sync them';

  @override
  String get syncPrivateSkip => 'Skip them';

  @override
  String get syncFetch => 'Fetch';

  @override
  String get syncFetchAgain => 'Fetch again';

  @override
  String get syncAll => 'Sync all';

  @override
  String get syncStop => 'Stop';

  @override
  String get syncResume => 'Resume';

  @override
  String get syncNothingToSync => 'This service can\'t be synced for this type';

  @override
  String get syncNoTargets => 'Sign in to another service to sync with';

  @override
  String get syncLoadingMap => 'Loading ID mapping';

  @override
  String get syncComparing => 'Comparing lists';

  @override
  String get syncIntro =>
      'Pick a main service and press Fetch. Each service is queried once for your list, then compared with the main one.';

  @override
  String get syncStateSynced => 'Synced';

  @override
  String get syncStateOutdated => 'Out of sync';

  @override
  String get syncStateMissing => 'Not in list';

  @override
  String get syncStateUnmapped => 'No match';

  @override
  String syncPaused(String time) {
    return 'Waiting for the rate limit, resumes in $time';
  }

  @override
  String syncOnlyIn(int count, String name) {
    return '$count only on $name, left untouched';
  }

  @override
  String syncProgressOf(int done, int total) {
    return '$done of $total';
  }

  @override
  String get syncNothingHere => 'Nothing to show';

  @override
  String syncLimits(int used, int max, String window) {
    return '$used of $max requests used this $window';
  }

  @override
  String get syncMinute => 'minute';

  @override
  String get syncDay => 'day';

  @override
  String get syncNotInList => 'Not in list yet';

  @override
  String get syncCleared => 'Plan cleared';

  @override
  String get syncClear => 'Clear';

  @override
  String get syncOptions => 'Options';

  @override
  String get syncShared => 'Shares its entry with another item';

  @override
  String syncNotFound(String service) {
    return 'Not found on $service';
  }

  @override
  String syncService(String service, int count) {
    return 'Sync $service ($count)';
  }

  @override
  String get syncOnEdit => 'Sync changes instantly';

  @override
  String get syncOnEditDesc =>
      'Push every progress update and list edit to your other signed-in services right away';

  @override
  String syncRemoved(String services) {
    return 'Removed from $services';
  }

  @override
  String syncPushed(String services) {
    return 'Synced to $services';
  }

  @override
  String syncPushFailed(String service, String error) {
    return '$service: $error';
  }

  @override
  String get syncRateLimited => 'Rate limited, try again in a moment';

  @override
  String get syncAhead => 'Whichever is ahead';

  @override
  String get syncAheadDesc =>
      'Two-way: for every title the entry that is furthest along wins and is copied to all your other services';

  @override
  String syncAheadFrom(String service) {
    return 'From $service';
  }

  @override
  String get syncConfirm => 'Review before syncing';

  @override
  String get syncConfirmDesc =>
      'Show what Sync all will change and how many requests it needs';

  @override
  String get syncPreviewTitle => 'Ready to sync';

  @override
  String syncPreviewLine(int updates, int adds) {
    return '$updates updates, $adds to add';
  }

  @override
  String syncPreviewRequests(int count) {
    return 'About $count requests';
  }

  @override
  String syncPreviewLookups(int count) {
    return '$count ids need a lookup first';
  }

  @override
  String get syncPreviewNothing => 'Nothing to change';

  @override
  String get syncStart => 'Start';

  @override
  String get syncRetry => 'Retry';

  @override
  String get syncSkip => 'Skip this item';

  @override
  String get syncInclude => 'Include this item again';

  @override
  String get syncSkippedLabel => 'Skipped';

  @override
  String get syncChanges => 'Differences';

  @override
  String get syncChangeStatus => 'Status';

  @override
  String get syncChangeProgress => 'Progress';

  @override
  String get syncChangeScore => 'Score';

  @override
  String get syncChangeDates => 'Dates';

  @override
  String get syncChangeRepeat => 'Rewatch count';

  @override
  String get syncFailedReason => 'Why it failed';

  @override
  String get syncSkippedHint =>
      'Skipped items are left alone, even after fetching again';

  @override
  String get commentsRules => 'Commenting rules';

  @override
  String get commentsRulesBody =>
      'BREAK ANY RULE = YOU\'RE GONE\n\n1. No racism, discrimination or hate speech\n2. No spamming or self-promotion\n3. Absolutely no NSFW content\n4. English only, no exceptions\n5. No impersonation, harassment or abuse\n6. No illegal content or extreme disrespect towards any fandom\n7. Do not request or share repositories or extensions\n8. Spoilers only with spoiler tags and a warning\n9. No sexualising or inappropriate comments about minor characters\n10. If it\'s wrong, don\'t post it!';

  @override
  String get commentsRulesAccept => 'I understand';

  @override
  String get commentsSortNewest => 'Newest';

  @override
  String get commentsSortOldest => 'Oldest';

  @override
  String get commentsSortHighest => 'Highest rated';

  @override
  String get commentsSortLowest => 'Lowest rated';

  @override
  String commentsEpisodeShort(int number) {
    return 'Ep $number';
  }

  @override
  String commentsChapterShort(int number) {
    return 'Ch $number';
  }

  @override
  String get commentsFilterEpisodeTitle => 'Filter by episode';

  @override
  String get commentsFilterChapterTitle => 'Filter by chapter';

  @override
  String get commentsFilterTagTitle => 'Enter an episode or chapter number';

  @override
  String get commentsFilterHint => 'Number';

  @override
  String get commentsFilterApply => 'Filter';

  @override
  String get commentsFilterClear => 'Show all';

  @override
  String get commentsPlaceholder => 'Add a comment…';

  @override
  String commentsReplyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String get commentsSend => 'Send';

  @override
  String get commentsTagButton => 'Tag';

  @override
  String commentsTagTitle(String label) {
    return 'Tag $label (optional)';
  }

  @override
  String get commentsTagEpisode => 'episode';

  @override
  String get commentsTagChapter => 'chapter';

  @override
  String commentsTagRange(int total) {
    return '1–$total';
  }

  @override
  String commentsTagNumber(String label) {
    return '$label number';
  }

  @override
  String commentsTagTooHigh(int total) {
    return 'Tag cannot exceed the total ($total)';
  }

  @override
  String get commentsNoTag => 'No tag';

  @override
  String get commentsSpoiler => 'Spoiler';

  @override
  String get commentsGif => 'GIF';

  @override
  String get commentsGifSearch => 'Search GIFs';

  @override
  String get commentsGifEmpty => 'No GIFs found';

  @override
  String get commentsEmptyText => 'Comment cannot be empty';

  @override
  String get commentsBannedYou => 'You are banned from commenting';

  @override
  String get commentsEdited => 'Comment edited';

  @override
  String get commentsDeleted => 'Comment deleted';

  @override
  String get commentsDeletedPlaceholder => '[deleted]';

  @override
  String get commentsReported => 'Comment reported';

  @override
  String get commentsUserBanned => 'User banned';

  @override
  String get commentsReport => 'Report';

  @override
  String get commentsReportAsk => 'Report this comment to the moderators?';

  @override
  String get commentsDelete => 'Delete';

  @override
  String get commentsDeleteAsk => 'This comment will be removed for everyone.';

  @override
  String get commentsBan => 'Ban';

  @override
  String get commentsBanAsk => 'Ban this user from commenting?';

  @override
  String get commentsCopy => 'Copy';

  @override
  String get commentsViewReply => 'View 1 reply';

  @override
  String commentsViewReplies(int count) {
    return 'View $count replies';
  }

  @override
  String get commentsHideReplies => 'Hide replies';

  @override
  String get commentsLoadMore => 'Load more comments';

  @override
  String get commentsEmpty => 'No comments yet';

  @override
  String get commentsEmptyFiltered => 'No comments for this filter';

  @override
  String get commentsSignIn => 'Sign in to AniList to read and write comments';

  @override
  String get commentsSignInMessage =>
      'Comments are shared between every service and use your AniList account.';

  @override
  String get commentsUnavailable => 'Comments aren\'t available for this title';

  @override
  String get commentsUnavailableMessage =>
      'It couldn\'t be matched to an AniList entry.';

  @override
  String get commentsDisabled => 'Comments are turned off';

  @override
  String get commentsDisabledMessage =>
      'You can turn them back on in Settings › General.';

  @override
  String get commentsOffline => 'Couldn\'t load comments';

  @override
  String get commentsSingleTitle => 'Showing one comment';

  @override
  String get commentsShowAll => 'Show all comments';

  @override
  String get commentsSettingsHeader => 'Comments';

  @override
  String get commentsSettingEnabled => 'Comments';

  @override
  String get commentsSettingEnabledDesc =>
      'Show the Comments tab on titles and sign in to the comment server with your AniList account';

  @override
  String get commentsSettingAlerts => 'Reply notifications';

  @override
  String get commentsSettingAlertsDesc =>
      'Notify me when someone replies to my comments';

  @override
  String get commentsNoticeReplyTitle => 'New comment reply';

  @override
  String commentsNoticeReply(String name) {
    return '$name replied to your comment';
  }

  @override
  String get commentsNoticeWarningTitle => 'You received a warning';

  @override
  String get commentsNoticeWarning => 'Be more thoughtful with your comments';

  @override
  String get commentsNoticeUpdateTitle => 'Update from Dantotsu';

  @override
  String get barcodeTitle => 'Scan a barcode';

  @override
  String get barcodeTooltip => 'Find a manga or novel from its barcode';

  @override
  String get barcodeIntro =>
      'Point the camera at the barcode on the back of a volume, or type its ISBN.';

  @override
  String get barcodeIntroManual =>
      'Type the ISBN printed above the barcode on the back of a volume.';

  @override
  String get barcodeIsbnHint => 'ISBN';

  @override
  String get barcodeInvalid => 'That is not a valid ISBN';

  @override
  String barcodeNotFound(String isbn) {
    return 'No book found for $isbn';
  }

  @override
  String get barcodeCameraDenied =>
      'The camera is not available. Allow camera access or type the ISBN instead.';

  @override
  String get themesTitle => 'Openings & endings';

  @override
  String get themesPlayVideo => 'Play video';

  @override
  String get themesPlayAudio => 'Play audio only';

  @override
  String get themesOpenSite => 'Open on AnimeThemes';

  @override
  String get themesCredit => 'Themes from AnimeThemes';

  @override
  String get themesVersions => 'Versions';

  @override
  String get sauceTitle => 'Find the source';

  @override
  String get sauceIntro =>
      'Upload a manga page or an artwork, or paste its link, to find where it comes from.';

  @override
  String get sauceKeyTitle => 'SauceNAO API key';

  @override
  String get sauceKeyHint => 'Optional, raises the daily search limit';

  @override
  String get sauceKeyDesc => 'Get a free key at saucenao.com/user.php';

  @override
  String get sauceOpen => 'Open source';

  @override
  String get sauceCredit => 'Image search by SauceNAO';

  @override
  String get sauceEmpty => 'No match found';

  @override
  String get sauceTooltip => 'Find the source of a manga page or artwork';

  @override
  String get trendzTitle => 'Anime charts';

  @override
  String get trendzAnime => 'Anime';

  @override
  String get trendzFemale => 'Female characters';

  @override
  String get trendzMale => 'Male characters';

  @override
  String get trendzCouple => 'Couples';

  @override
  String get trendzOpening => 'Opening themes';

  @override
  String get trendzEnding => 'Ending themes';

  @override
  String get trendzCredit => 'Weekly charts by AniTrendz';

  @override
  String get trendzNew => 'NEW';

  @override
  String get trendzEmpty => 'The chart is empty';

  @override
  String get shareCard => 'Share card';

  @override
  String get shareCardList => 'Share list card';

  @override
  String get shareCardSaved => 'Card saved';

  @override
  String get shareCardFailed => 'Could not make the card';

  @override
  String get shareCardListEmpty => 'Your list has nothing to share yet';

  @override
  String get shareCardTop => 'My top picks';

  @override
  String themesEpisodes(String eps) {
    return 'Episodes $eps';
  }

  @override
  String sauceSimilarity(String percent) {
    return '$percent% match';
  }

  @override
  String trendzWeek(String week, String season) {
    return 'Week $week · $season';
  }

  @override
  String trendzVotes(String count) {
    return '$count votes';
  }

  @override
  String trendzPeak(String rank) {
    return 'Peak #$rank';
  }

  @override
  String trendzWeeks(String count) {
    return '$count weeks in the top ten';
  }

  @override
  String get imageSearchTitle => 'Search by image';

  @override
  String get imageSearchTooltip => 'Find an anime from a screenshot';

  @override
  String get imageSearchIntro =>
      'Pick a screenshot or paste an image link and trace.moe will find the episode and the moment it comes from.';

  @override
  String get imageSearchPick => 'Choose image';

  @override
  String get imageSearchLinkHint => 'Paste an image link';

  @override
  String get imageSearchGo => 'Search';

  @override
  String get imageSearchEmpty => 'No match found';

  @override
  String get imageSearchAdult => '18+';

  @override
  String imageSearchEpisode(String number) {
    return 'Episode $number';
  }

  @override
  String imageSearchAt(String time) {
    return 'at $time';
  }

  @override
  String get imageSearchPreview => 'Preview clip';

  @override
  String imageSearchSimilarity(int percent) {
    return '$percent% match';
  }

  @override
  String get imageSearchCredit => 'Powered by trace.moe';

  @override
  String get imageSearchOpenFailed => 'Couldn\'t open this title';

  @override
  String get groups => 'Groups';

  @override
  String get groupsYours => 'Your groups';

  @override
  String get groupsPopular => 'Popular';

  @override
  String get groupsNew => 'New';

  @override
  String get groupsFeatured => 'Featured';

  @override
  String get groupsSearch => 'Search groups';

  @override
  String get groupsAll => 'All';

  @override
  String get groupsEmpty => 'No groups found';

  @override
  String get groupsEmptyYours => 'You haven\'t joined any groups yet';

  @override
  String get groupsSignIn => 'Sign in to see the groups you joined';

  @override
  String groupsMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

  @override
  String get groupsJoin => 'Join';

  @override
  String get groupsJoined => 'Joined';

  @override
  String get groupsLeave => 'Leave group';

  @override
  String get groupsLeaveAsk =>
      'You\'ll stop seeing this group\'s posts in your feed.';

  @override
  String get groupsJoinFailed =>
      'Couldn\'t join this group, it may be invite only';

  @override
  String get groupsLeaveFailed => 'Couldn\'t leave this group';

  @override
  String get groupsPosts => 'Posts';

  @override
  String get groupsMembersTab => 'Members';

  @override
  String get groupsAbout => 'About';

  @override
  String get groupsRules => 'Rules';

  @override
  String get groupsPrivacyOpen => 'Open';

  @override
  String get groupsPrivacyRestricted => 'Restricted';

  @override
  String get groupsPrivacyClosed => 'Closed';

  @override
  String get groupsAdult => '18+';

  @override
  String get groupsRoleAdmin => 'Admin';

  @override
  String get groupsRoleMod => 'Mod';

  @override
  String get groupsCouldntLoad => 'Couldn\'t load this group';

  @override
  String get groupsNewPost => 'Post to group';

  @override
  String get groupsPostHint => 'Share something with the group';

  @override
  String get groupsOpenInBrowser => 'Open in browser';

  @override
  String get groupsCategory => 'Category';

  @override
  String get groupsLanguage => 'Language';

  @override
  String get groupsCreated => 'Created';

  @override
  String groupsLeaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leaders',
      one: '1 leader',
    );
    return '$_temp0';
  }

  @override
  String get groupsPrivacy => 'Privacy';

  @override
  String get notificationsAll => 'All';

  @override
  String get notificationsAiring => 'Airing';

  @override
  String get notificationsMedia => 'New titles';

  @override
  String get notificationsReplies => 'Replies';

  @override
  String get notificationsMentions => 'Mentions';

  @override
  String get notificationsMessages => 'Messages';

  @override
  String get notificationsLikes => 'Likes';

  @override
  String get notificationsFollows => 'Follows';

  @override
  String get notificationsNoServices =>
      'No signed-in service has notifications';

  @override
  String get notificationsNoServicesMessage =>
      'Sign in to a service that sends notifications and they will show up here.';

  @override
  String get notificationsEmptyKind => 'Nothing in this category yet';

  @override
  String get notificationsCommentsEmpty => 'No comment notifications';

  @override
  String get notificationsCommentsEmptyMessage =>
      'Replies to your comments and announcements from Dantotsu show up here.';

  @override
  String get notificationsSettings => 'Notification settings';

  @override
  String get notificationsPollTitle => 'Check for new notifications';

  @override
  String notificationsPollDesc(int minutes) {
    return 'Every $minutes minutes while the app is open';
  }

  @override
  String get notificationsNotifyAbout => 'Notify me about';

  @override
  String get notificationsCommentsHeader => 'Comment notifications';

  @override
  String systemNotificationsDescFor(String service) {
    return 'Show a system notification for each unread $service notification while the app is running.';
  }

  @override
  String get notificationsTestSent => 'Test notification sent';

  @override
  String get notificationsTestDenied =>
      'Notifications are not allowed for Dartotsu. Turn them on in system settings.';

  @override
  String get notificationsTestHint => 'Long press to send a test notification';

  @override
  String get notificationsTestSample => 'This is a test notification';

  @override
  String commentsNoticeReplyIn(String name, String media) {
    return '$name replied to your comment in $media';
  }

  @override
  String get imageSearchNotLink => 'That doesn\'t look like a link';

  @override
  String get imageSearchQuota => 'Search quota exceeded';

  @override
  String get imageSearchBusy => 'Too many requests, try again in a moment';

  @override
  String imageSearchFailed(int code) {
    return 'Search failed ($code)';
  }

  @override
  String notificationsNewCount(int count) {
    return '$count new notifications';
  }

  @override
  String get reactionsTitle => 'Reactions';

  @override
  String get reactionsNeedEntry =>
      'Add this title to your list before reacting';

  @override
  String get reactionsAdd => 'Add a reaction';

  @override
  String get reactionsHint => 'What did you think? (short and spoiler-free)';

  @override
  String get reactionsPost => 'Post';

  @override
  String get reactionsFailed => 'Couldn\'t update the reaction';

  @override
  String get settingsWatch => 'Watch & read';

  @override
  String get settingsWatchDesc =>
      'Anime, manga and novel options, local play and shared defaults';

  @override
  String get watchSettingsLayout => 'Episode list';

  @override
  String get watchSettingsSources => 'Sources';

  @override
  String get watchSettingsMetadata => 'Episode details';

  @override
  String get watchLayout => 'Layout';

  @override
  String get watchListView => 'List';

  @override
  String get watchGridView => 'Grid';

  @override
  String get watchCompactView => 'Compact';

  @override
  String get watchDefaultLayoutDesc =>
      'How episodes and chapters are laid out until you change it for a title';

  @override
  String get watchChunkSize => 'Range size';

  @override
  String get watchChunkSizeDesc =>
      'How many episodes or chapters each range tab holds';

  @override
  String get watchShowDescription => 'Show descriptions';

  @override
  String get watchShowDescriptionDesc =>
      'Show the episode summary under each title in the list layout';

  @override
  String get watchShowFiller => 'Show filler episodes';

  @override
  String get watchShowFillerDesc =>
      'Turn off to hide episodes marked as filler';

  @override
  String get watchBlurUnwatched => 'Hide spoiler thumbnails';

  @override
  String get watchBlurUnwatchedDesc =>
      'Blur the thumbnail of episodes you have not watched yet';

  @override
  String get watchResumeShelf => 'Resume shelf';

  @override
  String get watchResumeShelfDesc => 'Show the Resume row on Home';

  @override
  String get watchMarkOnLongPress => 'Long press marks progress';

  @override
  String get watchMarkOnLongPressDesc =>
      'Long press an episode or chapter to mark it watched or unwatched';

  @override
  String get watchMatching => 'Source matching';

  @override
  String get watchMatchingDesc =>
      'Closest takes the best search result. Exact only accepts a near-identical title and leaves the rest for you to pick.';

  @override
  String get watchMatchClosest => 'Closest match';

  @override
  String get watchMatchExact => 'Exact match only';

  @override
  String get watchMetadataDesc =>
      'Where episode titles, summaries, thumbnails, air dates and filler flags come from. Drag to set priority; the first source with a value wins.';

  @override
  String get watchMetaAniZipDesc =>
      'Episode titles, summaries, stills and air dates';

  @override
  String get watchMetaKitsuDesc =>
      'Episode titles, descriptions and thumbnails';

  @override
  String get watchMetaSimklDesc =>
      'Episode titles, descriptions, stills and air dates';

  @override
  String get watchMetaAniListDesc =>
      'Streaming episode titles, thumbnails and the airing schedule';

  @override
  String get watchMetaTenraiDesc =>
      'MyAnimeList episode titles, air dates, filler and recap flags through Tenrai';

  @override
  String get watchClearMetadata => 'Refresh episode details';

  @override
  String get watchClearMetadataDesc =>
      'Forget the cached episode details so they are fetched again';

  @override
  String get watchMetadataCleared => 'Episode details will be fetched again';

  @override
  String watchEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Episodes',
      one: '1 Episode',
    );
    return '$_temp0';
  }

  @override
  String watchChapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Chapters',
      one: '1 Chapter',
    );
    return '$_temp0';
  }

  @override
  String watchEpisodeNumber(String number) {
    return 'Episode $number';
  }

  @override
  String watchChapterNumber(String number) {
    return 'Chapter $number';
  }

  @override
  String get watchSearching => 'Searching…';

  @override
  String watchSearchingFor(String term) {
    return 'Searching: $term';
  }

  @override
  String watchSelected(String title) {
    return 'Selected: $title';
  }

  @override
  String watchFound(String title) {
    return 'Found: $title';
  }

  @override
  String get watchNothingFound => 'Nothing found on this source';

  @override
  String get watchSearchFailed => 'The source search failed';

  @override
  String get watchLoadFailed => 'Couldn\'t load the list';

  @override
  String get watchSignInToTrack => 'Sign in to track your progress';

  @override
  String watchInstallSource(String action) {
    return 'Install an extension to start $action';
  }

  @override
  String get watchSourceMissing => 'This source isn\'t installed';

  @override
  String get watchWrongTitle => 'Wrong title?';

  @override
  String get watchSearchAgain => 'Search again';

  @override
  String watchSearchSource(String source) {
    return 'Search $source';
  }

  @override
  String get watchSource => 'Source';

  @override
  String get sourceTags => 'Tags';

  @override
  String get sourceTagsHint =>
      'Tag what this source is for. A title lists the sources tagged for it first, then untagged ones. 18+ sources only show for adult titles.';

  @override
  String get sourceTagAnime => 'Anime';

  @override
  String get sourceTagMovies => 'Movies & Series';

  @override
  String get sourceTagAdult => '18+';

  @override
  String get sourceHiddenByTags => 'Hidden by tags';

  @override
  String get watchOptions => 'Options';

  @override
  String get watchSelect => 'Select';

  @override
  String get watchSelectAll => 'Select all';

  @override
  String watchSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get watchNoneDownloaded => 'None of the selected items are downloaded';

  @override
  String get watchReverse => 'Reverse order';

  @override
  String get watchScanlators => 'Groups';

  @override
  String get watchResetOptions => 'Reset these options';

  @override
  String get watchContinue => 'Continue';

  @override
  String get watchStart => 'Start';

  @override
  String get watchPlay => 'Play';

  @override
  String get watchRead => 'Read';

  @override
  String get watchMarkWatched => 'Mark watched';

  @override
  String get watchMarkUnwatched => 'Mark unwatched';

  @override
  String get watchMarkRead => 'Mark read';

  @override
  String get watchMarkUnread => 'Mark unread';

  @override
  String get watchFiller => 'Filler';

  @override
  String get watchRecap => 'Recap';

  @override
  String get watchNoEpisodes => 'No episodes found';

  @override
  String get watchNoChapters => 'No chapters found';

  @override
  String get watchSourceTools => 'Source tools';

  @override
  String get watchSourceSettings => 'Source settings';

  @override
  String get watchOpenWebView => 'Open in web view';

  @override
  String get watchOpenWebViewDesc =>
      'Solve a Cloudflare check or log in; the cookies are shared with the source requests';

  @override
  String watchCookieCount(int count, String host) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cookies saved for $host',
      one: '1 cookie saved for $host',
      zero: 'No cookies saved for $host',
    );
    return '$_temp0';
  }

  @override
  String watchClearanceActive(String time) {
    return 'Cloudflare clearance active, $time';
  }

  @override
  String get watchClearanceMissing => 'No Cloudflare clearance cookie';

  @override
  String get watchClearanceSession => 'lasts until the app closes';

  @override
  String get watchAgentShared =>
      'Requests use the web view\'s user agent, which Cloudflare checks';

  @override
  String get watchAgentCustom =>
      'A custom user agent is set, so a Cloudflare clearance from the web view may be rejected';

  @override
  String get watchTestConnection => 'Test connection';

  @override
  String get watchSolveChallenge => 'Solve it';

  @override
  String watchProbeOk(int code) {
    return 'Reachable (HTTP $code)';
  }

  @override
  String get watchProbeChallenge => 'Cloudflare is still asking for a check';

  @override
  String watchProbeBlocked(int code) {
    return 'Blocked by the site (HTTP $code)';
  }

  @override
  String get watchProbeFailed => 'The site could not be reached';

  @override
  String get watchClearCookies => 'Clear cookies for this site';

  @override
  String get watchCookiesCleared => 'Cookies cleared';

  @override
  String get watchFailTimeout => 'The check didn\'t finish in time';

  @override
  String get watchFailBlocked =>
      'The site blocked this device (access denied). A check won\'t help';

  @override
  String get watchFailTurnstile =>
      'This check needs a tap that the background solver can\'t do';

  @override
  String get watchFailLoad =>
      'The page didn\'t load. Check the connection and the site address';

  @override
  String get watchFailRejected =>
      'The site rejected the clearance it just gave. Try again or clear the cookies';

  @override
  String get watchFailDismissed => 'The check was closed before it finished';

  @override
  String get watchFailCooldown =>
      'You closed the check a moment ago. Press Solve it to try again';

  @override
  String get watchFailQuiet =>
      'The check needs you, and the app was working on its own';

  @override
  String get watchFailWebView => 'The background web view couldn\'t start';

  @override
  String get watchFailUnavailable => 'There is no screen to show the check on';

  @override
  String get watchStatusReady => 'Ready';

  @override
  String get watchStatusChallenge => 'Cloudflare check needed';

  @override
  String get watchStatusBlocked => 'Blocked by the site';

  @override
  String get watchStatusOffline => 'Can\'t reach the site';

  @override
  String get watchStatusUntested => 'Not tested yet';

  @override
  String get watchStatusTesting => 'Testing the connection…';

  @override
  String get watchStatusSolving => 'Passing the Cloudflare check…';

  @override
  String watchSolvedBackground(int seconds) {
    return 'Cloudflare check passed in the background ($seconds s)';
  }

  @override
  String get watchSolvedByUser => 'Cloudflare check passed';

  @override
  String watchClearanceIssued(String time) {
    return 'earned $time';
  }

  @override
  String get watchClearanceStale =>
      'The clearance was earned with another user agent, so it isn\'t sent. Test the connection to get a new one';

  @override
  String get watchSectionSession => 'Session';

  @override
  String get watchSectionTools => 'Tools';

  @override
  String get watchMetaSource => 'Episode details from';

  @override
  String get watchMetaAuto => 'Automatic';

  @override
  String get watchMetaOff => 'Off';

  @override
  String get playerSettingsTitle => 'Player settings';

  @override
  String get playerSectionPlayback => 'Playback';

  @override
  String get playerSectionSkip => 'Skipping';

  @override
  String get playerSectionGestures => 'Controls';

  @override
  String get playerSectionSubtitles => 'Subtitles';

  @override
  String get playerSectionShaders => 'Shaders';

  @override
  String get playerSectionEngine => 'Engine';

  @override
  String get playerSectionMpv => 'mpv';

  @override
  String get playerSpeed => 'Playback speed';

  @override
  String get localSource => 'Local files';

  @override
  String get localMissing =>
      'This file or folder is no longer in your Local folder';

  @override
  String get playerStickyStage => 'Sticky video';

  @override
  String get playerStickyStageDesc =>
      'Keep the video fixed at the top while you scroll the episodes and comments below';

  @override
  String get playerCursedSpeed => 'Extra speeds';

  @override
  String get playerCursedSpeedDesc => 'Add speeds up to 10x to the list';

  @override
  String get playerResize => 'Resize mode';

  @override
  String get playerFitFit => 'Fit';

  @override
  String get playerFitCover => 'Cover';

  @override
  String get playerFitStretch => 'Stretch';

  @override
  String get playerSkipDuration => 'Skip button length';

  @override
  String get playerSkipDurationDesc =>
      'Seconds the skip button jumps outside openings and endings';

  @override
  String get playerSeekDuration => 'Double tap seek';

  @override
  String get playerSeekDurationDesc =>
      'Seconds to jump on a double tap or arrow key';

  @override
  String get playerAutoPlay => 'Play next automatically';

  @override
  String get playerAutoPlayDesc => 'Start the next episode when this one ends';

  @override
  String get playerResume => 'Resume where you left off';

  @override
  String get playerResumeDesc => 'Continue an episode from its last position';

  @override
  String get playerAutoRotate => 'Rotate to fullscreen';

  @override
  String get playerAutoRotateDesc =>
      'Turning the phone sideways opens the fullscreen player. Off keeps the player page upright';

  @override
  String get playerOrientation => 'Orientation';

  @override
  String get playerOrientationAuto => 'Follow the device';

  @override
  String get playerOrientationLandscape => 'Landscape';

  @override
  String get playerOrientationPortrait => 'Portrait';

  @override
  String get playerAutoSkipOpening => 'Skip openings';

  @override
  String get playerAutoSkipEnding => 'Skip endings';

  @override
  String get playerAutoSkipRecap => 'Skip recaps';

  @override
  String get playerAutoSkipDesc =>
      'Jump past it as soon as it starts, using AniSkip and stream timestamps';

  @override
  String get playerDisableSkips => 'Disable skips';

  @override
  String get playerDisableSkipsDesc =>
      'No AniSkip or stream timestamps, chapter marks or skip submissions in the player';

  @override
  String get playerSkipOnce => 'Skip once only';

  @override
  String get playerSkipOnceDesc =>
      'Don\'t skip the same part again if you seek back into it';

  @override
  String get playerAdjustBrightness => 'Brightness gesture';

  @override
  String get playerAdjustBrightnessDesc =>
      'Swipe up and down on the right half of the screen';

  @override
  String get playerAdjustVolume => 'Volume gesture';

  @override
  String get playerAdjustVolumeDesc =>
      'Swipe up and down on the left half of the screen';

  @override
  String get playerHoldToSpeed => 'Hold to speed up';

  @override
  String get playerHoldToSpeedDesc =>
      'Press and hold the video to play faster, drag sideways to change the speed';

  @override
  String get playerThumbless => 'Thicker seek bar';

  @override
  String get playerThumblessDesc => 'A thick bar without a thumb';

  @override
  String get playerShowSubtitles => 'Show subtitles';

  @override
  String get playerShowSubtitlesDesc => 'Turn off to hide every subtitle track';

  @override
  String get playerSubtitleLanguage => 'Preferred subtitle language';

  @override
  String get playerSubtitleSize => 'Subtitle size';

  @override
  String get playerSubtitleWeight => 'Subtitle weight';

  @override
  String get playerSubtitleBottom => 'Subtitle bottom padding';

  @override
  String get playerSubtitleFont => 'Subtitle font';

  @override
  String get playerSubtitleColor => 'Subtitle colour';

  @override
  String get playerSubtitleBackground => 'Subtitle background';

  @override
  String get playerSubtitleOutline => 'Subtitle outline';

  @override
  String get playerSubtitleOutlineWidth => 'Subtitle outline width';

  @override
  String get playerSubtitlePreview => 'Subtitle preview';

  @override
  String get playerSubtitlePreviewText => 'Subtitle preview text';

  @override
  String get playerLibass => 'Use libass';

  @override
  String get playerLibassDesc =>
      'Render styled .ass subtitles. The size, colour and font above then no longer apply';

  @override
  String get playerShaders => 'Shaders';

  @override
  String get playerShadersEnable => 'Enable shaders';

  @override
  String get playerShadersEnableDesc =>
      'Upscale and clean the picture with GLSL shaders such as Anime4K';

  @override
  String get playerShadersOff => 'Shaders off';

  @override
  String get playerShadersMissing => 'Anime4K is not installed';

  @override
  String get playerShadersMissingDesc =>
      'Download the Anime4K shader pack (about 0.8 MB) to use the built-in modes.';

  @override
  String get playerShadersDownload => 'Download Anime4K';

  @override
  String get playerPictureSave => 'Save this frame';

  @override
  String get playerPictureOriginal => 'Original';

  @override
  String get playerPictureOriginalDesc =>
      'The frame as the video has it, without shaders or colors';

  @override
  String get playerPictureProcessed => 'With shaders and colors';

  @override
  String get playerPictureProcessedDesc => 'The frame as you see it now';

  @override
  String get playerPictureSaved => 'Frame saved';

  @override
  String get playerPictureSaveFailed => 'Could not save the frame';

  @override
  String get playerShadersPreview => 'Preview on this frame';

  @override
  String get playerShadersUse => 'Use this';

  @override
  String get playerPicture => 'Picture';

  @override
  String get playerColors => 'Colors';

  @override
  String get playerColorDefault => 'Default';

  @override
  String get playerColorVivid => 'Vivid';

  @override
  String get playerColorPop => 'Anime pop';

  @override
  String get playerColorSoft => 'Soft';

  @override
  String get playerColorCinematic => 'Cinematic';

  @override
  String get playerColorBright => 'Bright';

  @override
  String get playerColorNight => 'Night';

  @override
  String get playerColorMono => 'Mono';

  @override
  String get playerColorCustom => 'Custom';

  @override
  String get playerColorBrightness => 'Brightness';

  @override
  String get playerColorContrast => 'Contrast';

  @override
  String get playerColorSaturation => 'Saturation';

  @override
  String get playerColorGamma => 'Gamma';

  @override
  String get playerColorHue => 'Hue';

  @override
  String get playerColorReset => 'Reset';

  @override
  String get playerColorAdjust => 'Adjust';

  @override
  String get playerShadersOriginal => 'Original';

  @override
  String get playerShadersPreviewFailed => 'Couldn\'t grab a frame to preview';

  @override
  String get playerShadersSoftware =>
      'Shaders need hardware rendering, and the player is using software rendering. Turn Software rendering off in Player settings.';

  @override
  String get playerSoftwareRender => 'Software rendering';

  @override
  String get playerSoftwareRenderDesc =>
      'Only for a black video. Shaders don\'t work with it. Applies the next time the player opens';

  @override
  String get playerShadersCustomFiles => 'Your shaders';

  @override
  String get playerShadersCustom => 'Custom shaders';

  @override
  String get playerShadersImport => 'Import .glsl';

  @override
  String get playerShadersNone =>
      'Import your own .glsl or .hook files and tick them to chain them';

  @override
  String get playerShadersBadFile => 'Choose a .glsl or .hook shader file';

  @override
  String get playerDecoder => 'Decoder';

  @override
  String get playerDecoderAuto => 'Auto';

  @override
  String get playerDecoderAutoSafe => 'Auto (safe)';

  @override
  String get playerDecoderSoftware => 'Software';

  @override
  String get playerDecoderHardware => 'Hardware';

  @override
  String get playerDecoderHardwarePlus => 'Hardware+';

  @override
  String get playerVideoOutput => 'Video output';

  @override
  String get playerAudioChannels => 'Audio channels';

  @override
  String get playerBuffer => 'Buffer size (MB)';

  @override
  String get playerBufferDesc => 'Memory the player may use to buffer a stream';

  @override
  String get playerUseMpvConf => 'Use mpv.conf';

  @override
  String get playerUseMpvConfDesc =>
      'Apply the options in your mpv.conf when playback starts';

  @override
  String get playerMpvConf => 'mpv.conf';

  @override
  String get playerMpvConfEdit => 'Edit the mpv configuration';

  @override
  String get playerMpvConfDesc =>
      'One option per line, like --hwdec=auto in a normal mpv.conf. Profiles in [brackets] are ignored.';

  @override
  String get playerMpvConfSaved => 'mpv.conf saved';

  @override
  String get playerUseScripts => 'Use mpv scripts';

  @override
  String get playerUseScriptsDesc =>
      'Load the plugins from the scripts folder. They need a libmpv build with Lua or JavaScript support';

  @override
  String get playerScripts => 'mpv scripts';

  @override
  String get playerScriptsManage => 'Add, remove and switch plugins';

  @override
  String get playerScriptsAdd => 'Add script';

  @override
  String get playerScriptsDesc =>
      'Lua, JavaScript and native plugins placed here are loaded when playback starts.';

  @override
  String get playerScriptsNone => 'No scripts yet';

  @override
  String get playerScriptsBadFile => 'Choose a .lua, .js or native plugin file';

  @override
  String get playerTuning => 'Advanced video tuning';

  @override
  String get playerTuningDesc =>
      'Override sync, caching, scaling and tone mapping. Wrong values can hurt playback';

  @override
  String get playerVideoSync => 'Video sync';

  @override
  String get playerInterpolation => 'Frame interpolation';

  @override
  String get playerInterpolationDesc =>
      'Smooth motion, needs display-resample sync';

  @override
  String get playerPitch => 'Pitch correction';

  @override
  String get playerPitchDesc => 'Keep voices natural at other speeds';

  @override
  String get playerCacheSeconds => 'Cache (seconds)';

  @override
  String get playerReadahead => 'Read ahead (seconds)';

  @override
  String get playerThreads => 'Decoder threads';

  @override
  String get playerDeband => 'Deband';

  @override
  String get playerDebandDesc => 'Reduce colour banding in gradients';

  @override
  String get playerDebandIterations => 'Deband iterations';

  @override
  String get playerDebandThreshold => 'Deband threshold';

  @override
  String get playerCorrectDownscaling => 'Correct downscaling';

  @override
  String get playerSigmoid => 'Sigmoid upscaling';

  @override
  String get playerScale => 'Upscaler';

  @override
  String get playerCscale => 'Chroma upscaler';

  @override
  String get playerDscale => 'Downscaler';

  @override
  String get playerToneMapping => 'Tone mapping';

  @override
  String get playerTargetPeak => 'Target peak';

  @override
  String get playerOpenFiles => 'Open video files';

  @override
  String get playerOpenFilesDesc => 'Play files from this device';

  @override
  String get playerOpenFolder => 'Open a folder';

  @override
  String get playerOpenFolderDesc =>
      'Play every video in a folder as a playlist';

  @override
  String get playerNetworkStream => 'Network stream';

  @override
  String get playerNetworkStreamDesc => 'Open a direct video or HLS link';

  @override
  String get playerStreamUrl => 'Stream URL';

  @override
  String get playerStreamReferer => 'Referer (optional)';

  @override
  String get playerTorrent => 'Torrent';

  @override
  String get playerTorrentDesc => 'Stream a magnet link or .torrent file';

  @override
  String get playerMagnetLink => 'Magnet link or torrent URL';

  @override
  String get playerPickTorrent => 'Choose a .torrent file';

  @override
  String get playerTorrentMissing =>
      'Install the torrent addon from Settings > Addons first';

  @override
  String get playerNoVideos => 'No playable videos found';

  @override
  String get playerReset => 'Reset player settings';

  @override
  String get playerResetDesc => 'Restore every player option to its default';

  @override
  String get playerResetConfirm => 'Reset all player settings?';

  @override
  String get playerResetDone => 'Player settings reset';

  @override
  String get playerQuality => 'Quality';

  @override
  String get streamGroupSub => 'Sub';

  @override
  String get streamGroupHardSub => 'Hard Sub';

  @override
  String get streamGroupSoftSub => 'Soft Sub';

  @override
  String get streamGroupDub => 'Dub';

  @override
  String get streamGroupRaw => 'Raw';

  @override
  String get streamGroupOther => 'Other';

  @override
  String streamsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count streams',
      one: '1 stream',
    );
    return '$_temp0';
  }

  @override
  String get playerStreams => 'Streams';

  @override
  String get playerStreamFailedNext =>
      'That stream won\'t play, trying the next one';

  @override
  String get playerAutoSelect => 'Auto select stream';

  @override
  String get playerAutoSelectDesc =>
      'Pick the stream most like your last choice for this title';

  @override
  String get playerLoadingStreams => 'Looking for streams…';

  @override
  String get playerNoStreams => 'This episode has no streams';

  @override
  String get playerNoStreamsTitle => 'No streams found';

  @override
  String get playerFailed => 'Playback failed';

  @override
  String get playerTorrentNeeded => 'This stream is a torrent';

  @override
  String get playerTorrentNeededDesc =>
      'Install the torrent addon to play magnet links and .torrent files';

  @override
  String get playerOpenAddons => 'Open addons';

  @override
  String get playerTryAnotherStream => 'Try another stream';

  @override
  String get playerEpisodes => 'Episodes';

  @override
  String get playerLock => 'Lock controls';

  @override
  String get playerFullscreen => 'Fullscreen';

  @override
  String get readerChapters => 'Chapters';

  @override
  String get readerSettingsTitle => 'Reader settings';

  @override
  String get readerPreviousChapter => 'Previous chapter';

  @override
  String get readerNextChapter => 'Next chapter';

  @override
  String get readerFirstChapter => 'This is the first chapter';

  @override
  String get readerLastChapter => 'You\'re all caught up';

  @override
  String get readerFailed => 'Couldn\'t open this chapter';

  @override
  String get readerOpenBook => 'Open a book';

  @override
  String get readerOpenBookDesc =>
      'Read an epub (novel reader) or a PDF (manga reader) from your files';

  @override
  String get readerNoText => 'This chapter has no text';

  @override
  String get readerPerTitle => 'Only for this title';

  @override
  String get readerPerTitleDesc =>
      'Keep these reader settings for this title only';

  @override
  String get readerSectionReading => 'Reading';

  @override
  String get readerSectionControls => 'Controls';

  @override
  String get readerSectionDisplay => 'Display';

  @override
  String get readerSectionNovel => 'Novel';

  @override
  String get readerMode => 'Reading mode';

  @override
  String get readerModeAuto => 'Auto (by series type)';

  @override
  String get readerModeRtl => 'Right to left';

  @override
  String get readerModeLtr => 'Left to right';

  @override
  String get readerModeVertical => 'Vertical pages';

  @override
  String get readerModeWebtoon => 'Webtoon';

  @override
  String get readerModeContinuous => 'Continuous scroll';

  @override
  String get readerScale => 'Image scale';

  @override
  String get readerScaleFit => 'Fit screen';

  @override
  String get readerScaleWidth => 'Fit width';

  @override
  String get readerScaleHeight => 'Fit height';

  @override
  String get readerScaleOriginal => 'Original size';

  @override
  String get readerScaleSmart => 'Smart fit';

  @override
  String get readerDoublePage => 'Double pages';

  @override
  String get readerDoublePageDesc => 'Show two pages side by side in landscape';

  @override
  String get readerDoubleTapZoom => 'Double tap to zoom';

  @override
  String get readerDoubleTapZoomDesc =>
      'Zoom a page in and out with a double tap';

  @override
  String get readerAnimate => 'Page animation';

  @override
  String get readerAnimateDesc => 'Animate page turns';

  @override
  String get readerSidePadding => 'Side padding';

  @override
  String get readerSidePaddingDesc => 'Space beside the pages in percent';

  @override
  String get readerPageGap => 'Page gap';

  @override
  String get readerPageGapDesc => 'Space between pages';

  @override
  String get readerAutoNext => 'Continue into the next chapter';

  @override
  String get readerAutoNextDesc =>
      'Load the next chapter while you read the end of this one';

  @override
  String get readerPreload => 'Preload pages';

  @override
  String get readerPreloadDesc => 'How many pages to download ahead';

  @override
  String get readerTapZones => 'Tap zones';

  @override
  String get readerTapDefault => 'Default';

  @override
  String get readerTapLShaped => 'L-shaped';

  @override
  String get readerTapKindle => 'Kindle-like';

  @override
  String get readerTapEdge => 'Edges only';

  @override
  String get readerTapOff => 'Disabled';

  @override
  String get readerInvertTaps => 'Invert tap zones';

  @override
  String get readerInvertTapsDesc => 'Swap the previous and next areas';

  @override
  String get readerBackground => 'Background';

  @override
  String get readerBackgroundBlack => 'Black';

  @override
  String get readerBackgroundGray => 'Gray';

  @override
  String get readerBackgroundWhite => 'White';

  @override
  String get readerBackgroundTheme => 'App theme';

  @override
  String get readerFilter => 'Color filter';

  @override
  String get readerFilterNone => 'None';

  @override
  String get readerFilterGrayscale => 'Grayscale';

  @override
  String get readerFilterInvert => 'Invert';

  @override
  String get readerFilterSepia => 'Sepia';

  @override
  String get readerFilterQuality => 'Image filter quality';

  @override
  String get readerFilterQualityNone => 'None (Nearest neighbor)';

  @override
  String get readerFilterQualityLow => 'Low (Bilinear)';

  @override
  String get readerFilterQualityMedium => 'Medium (Trilinear)';

  @override
  String get readerFilterQualityHigh => 'High (Bicubic)';

  @override
  String get readerFilterQualityLanczos => 'Lanczos (Rust high quality)';

  @override
  String get readerDim => 'Dim';

  @override
  String get readerDimDesc => 'Darken the pages';

  @override
  String get readerPageNumber => 'Page number';

  @override
  String get readerPageNumberDesc => 'Show the page number while reading';

  @override
  String get readerFullscreen => 'Fullscreen';

  @override
  String get readerFullscreenDesc => 'Hide the system bars';

  @override
  String get readerCropBorders => 'Crop borders';

  @override
  String get readerCropBordersDesc =>
      'Trim blank white or black margins from pages';

  @override
  String get readerLongPressSave => 'Hold a page to save it';

  @override
  String get readerLongPressSaveDesc =>
      'Long press a page to open save, share and copy options';

  @override
  String get readerVolumeKeys => 'Volume keys turn pages';

  @override
  String get readerVolumeKeysDesc =>
      'Volume down goes forward, volume up goes back';

  @override
  String get readerBookmarks => 'Bookmarks';

  @override
  String get readerBookmarkAdd => 'Add bookmark';

  @override
  String get readerBookmarkRemove => 'Remove bookmark';

  @override
  String get readerBookmarksEmpty => 'No bookmarks yet';

  @override
  String readerBookmarkPage(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get readerAutoScroll => 'Auto scroll';

  @override
  String get readerAutoScrollStop => 'Stop auto scroll';

  @override
  String get readerAutoScrollSpeed => 'Auto scroll speed';

  @override
  String get readerAutoScrollSpeedDesc =>
      'How fast pages scroll or turn on their own';

  @override
  String get readerKeepOn => 'Keep screen on';

  @override
  String get readerKeepOnDesc =>
      'Stop the screen from turning off while reading';

  @override
  String get readerOrientation => 'Orientation';

  @override
  String get readerOrientationFree => 'Free';

  @override
  String get readerOrientationPortrait => 'Portrait';

  @override
  String get readerOrientationLandscape => 'Landscape';

  @override
  String get readerSaveProgress => 'Save progress';

  @override
  String get readerSaveProgressDesc =>
      'Remember your page and mark chapters as read';

  @override
  String get readerReset => 'Reset reader settings';

  @override
  String get readerResetDesc => 'Back to the defaults';

  @override
  String get readerResetConfirm => 'Reset every reader setting to its default?';

  @override
  String get novelSize => 'Text size';

  @override
  String get novelFont => 'Font';

  @override
  String get novelLineHeight => 'Line height';

  @override
  String get novelParagraph => 'Paragraph spacing';

  @override
  String get novelMargin => 'Margins';

  @override
  String get novelTheme => 'Reader theme';

  @override
  String get novelThemeApp => 'App theme';

  @override
  String get novelThemeLight => 'Light';

  @override
  String get novelThemeSepia => 'Sepia';

  @override
  String get novelThemeDark => 'Dark';

  @override
  String get novelThemeBlack => 'Black';

  @override
  String get novelAlign => 'Text alignment';

  @override
  String get novelAlignDesc => 'Left, center, justify, or right';

  @override
  String get novelAlignLeft => 'Left';

  @override
  String get novelAlignCenter => 'Center';

  @override
  String get novelAlignJustify => 'Justify';

  @override
  String get novelAlignRight => 'Right';

  @override
  String get novelJustify => 'Justify text';

  @override
  String get novelJustifyDesc => 'Align text to both edges';

  @override
  String get trackProgressTitle => 'Save progress?';

  @override
  String trackProgressAnime(String name) {
    return 'Track $name on your list as you watch? Choose \"This device only\" to keep it local, or No to save nothing.';
  }

  @override
  String trackProgressManga(String name) {
    return 'Track $name on your list when you finish a chapter? Choose \"This device only\" to keep it local, or No to save nothing.';
  }

  @override
  String trackProgressAnimeLocal(String name) {
    return 'Save your progress on $name to your list on this device as you watch?';
  }

  @override
  String trackProgressMangaLocal(String name) {
    return 'Save your progress on $name to your list on this device when you finish a chapter?';
  }

  @override
  String get downloadClearQueue => 'Clear queue';

  @override
  String downloadClearQueueConfirm(int count) {
    return 'Cancel all $count downloads in the queue? What was already downloaded is deleted.';
  }

  @override
  String downloadSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get downloadSelectAll => 'Select all';

  @override
  String get downloadDeleteSelected => 'Delete selected';

  @override
  String downloadDeleteSelectedConfirm(int count) {
    return 'Delete $count downloads? Their files are removed from the device.';
  }

  @override
  String get castTitle => 'Cast to device';

  @override
  String get castSearching => 'Looking for devices on your network…';

  @override
  String get castNoDevices =>
      'No devices found. Make sure the TV or Chromecast is on the same Wi-Fi, then search again.';

  @override
  String get castRefresh => 'Search again';

  @override
  String get castFailed => 'Could not start casting';

  @override
  String get castStop => 'Stop casting';

  @override
  String castNowCasting(String name) {
    return 'Casting to $name';
  }

  @override
  String get castProtocolChromecast => 'Chromecast';

  @override
  String get castProtocolDlna => 'DLNA / Smart TV';

  @override
  String get castProtocolRoku => 'Roku';

  @override
  String get castRokuNote => 'Roku can\'t report or change the position';

  @override
  String get castControls => 'Controls';

  @override
  String get castVolume => 'TV volume';

  @override
  String castSkipPart(String name) {
    return 'Skip $name';
  }

  @override
  String get trackProgressRememberSeries => 'Remember for this series';

  @override
  String get trackProgressYes => 'Save';

  @override
  String get trackProgressReset =>
      'Save progress prompt reset for this type, it will ask again';

  @override
  String get trackProgressNo => 'No';

  @override
  String get trackProgressOff => 'Off';

  @override
  String get trackProgressLocal => 'This device only';

  @override
  String get trackProgressSettingAnime => 'Track anime progress';

  @override
  String get trackProgressSettingManga => 'Track manga and novel progress';

  @override
  String get trackProgressSettingDesc =>
      'What to do when you open an episode or finish a chapter';

  @override
  String get trackProgressAsk => 'Ask';

  @override
  String get trackProgressAlways => 'Always';

  @override
  String get dantotsuImport => 'Import from Dantotsu';

  @override
  String get dantotsuImportDesc =>
      'Read a Dantotsu settings backup (.ani, or encrypted .sani)';

  @override
  String get dantotsuPick => 'Choose a Dantotsu backup';

  @override
  String get dantotsuNothing => 'Nothing in this file can be imported';

  @override
  String get dantotsuApply => 'Import selected';

  @override
  String dantotsuDone(int done, int total) {
    return 'Imported $done of $total';
  }

  @override
  String get dantotsuGroupAccounts => 'Accounts';

  @override
  String get dantotsuGroupAppearance => 'Appearance';

  @override
  String get dantotsuGroupExtensions => 'Extensions';

  @override
  String get dantotsuGroupApp => 'App';

  @override
  String get dantotsuGroupPlayer => 'Player';

  @override
  String get dantotsuAnilist => 'AniList login';

  @override
  String get dantotsuMal => 'MyAnimeList login';

  @override
  String get dantotsuDiscord => 'Discord Rich Presence token';

  @override
  String get dantotsuTheme => 'Theme';

  @override
  String get themePickerTitle => 'Theme';

  @override
  String get dantotsuReposAnime => 'Anime extension repositories';

  @override
  String get dantotsuReposManga => 'Manga extension repositories';

  @override
  String get dantotsuReposNovel => 'Novel extension repositories';

  @override
  String get dantotsuUpdates => 'Update check';

  @override
  String get dantotsuComments => 'Comments';

  @override
  String get dantotsuActivity => 'AniList notification polling';

  @override
  String get dantotsuDns => 'DNS provider';

  @override
  String get dantotsuPlayer => 'Player speed and subtitle colours';

  @override
  String get dantotsuWarning =>
      'This file holds login tokens. Keep it private.';

  @override
  String get novelIndent => 'Indent paragraphs';

  @override
  String get novelIndentDesc => 'Start each paragraph with a first-line indent';

  @override
  String get novelLetterSpacing => 'Letter spacing';

  @override
  String get novelSectionTranslate => 'Translation';

  @override
  String get sectionExperimental => 'Experimental';

  @override
  String get kitsuGraphqlDetail => 'Faster detail pages (GraphQL)';

  @override
  String get kitsuGraphqlDetailDesc =>
      'Load a title with its characters, staff and your entry in one request';

  @override
  String get togetherTitle => 'Watch together';

  @override
  String get togetherIntro =>
      'Paste the room link your friend sent you. You join straight away and the player opens when they start watching.';

  @override
  String togetherLinkConfirm(String room) {
    return 'Join the room $room? The host chooses what plays and the player opens by itself when they start watching.';
  }

  @override
  String get togetherJoin => 'Join';

  @override
  String get togetherName => 'Your name';

  @override
  String get togetherConnecting => 'Connecting…';

  @override
  String get togetherLeave => 'Leave room';

  @override
  String get togetherYou => 'You';

  @override
  String get togetherNoChat => 'No messages yet';

  @override
  String get togetherChatHint => 'Message';

  @override
  String get togetherCopyInvite => 'Copy invite';

  @override
  String get togetherShareInvite => 'Share invite';

  @override
  String togetherShareText(String link) {
    return 'Watch with me on Dartotsu: $link';
  }

  @override
  String get togetherInviteCopied => 'Server and room copied';

  @override
  String get togetherConnectionLost => 'Connection lost';

  @override
  String togetherConnectedTo(String room) {
    return 'Connected to $room';
  }

  @override
  String togetherFailed(String error) {
    return 'Couldn\'t connect: $error';
  }

  @override
  String togetherJoined(String name) {
    return '$name joined';
  }

  @override
  String togetherLeft(String name) {
    return '$name left';
  }

  @override
  String togetherPaused(String name) {
    return '$name paused';
  }

  @override
  String togetherResumed(String name) {
    return '$name resumed';
  }

  @override
  String togetherSeeked(String name, String time) {
    return '$name jumped to $time';
  }

  @override
  String get togetherFollowFailed =>
      'Couldn\'t open the host\'s episode. Open it yourself.';

  @override
  String get togetherJoinRole => 'Join a room';

  @override
  String get togetherOpenHost => 'Open host\'s episode';

  @override
  String get togetherShowChat => 'Show live chat';

  @override
  String get togetherWaitingHost => 'Waiting for the host to start an episode';

  @override
  String get togetherRoomLink => 'Room link';

  @override
  String get togetherBadLink => 'That isn\'t a room link';

  @override
  String get togetherHostClosed => 'The host closed the room';

  @override
  String get togetherNowPlaying => 'Now playing';

  @override
  String togetherWatchingCount(int count) {
    return '$count watching';
  }

  @override
  String togetherWantsPause(String user) {
    return '$user wants to pause';
  }

  @override
  String togetherWantsResume(String user) {
    return '$user wants to resume';
  }

  @override
  String get togetherChip => 'Together';

  @override
  String get togetherSettingsDesc => 'Join a friend\'s room with a link';

  @override
  String get novelBilingual => 'Show original and translation';

  @override
  String get novelBilingualDesc =>
      'Each paragraph shows the original text with its translation below it';

  @override
  String get novelTranslateTo => 'Translate to';

  @override
  String get novelTranslateOff => 'Off';

  @override
  String get novelSectionSpeech => 'Text to speech';

  @override
  String get novelSpeechRate => 'Speech speed';

  @override
  String get novelSpeechPitch => 'Speech pitch';

  @override
  String get novelSpeak => 'Read aloud';

  @override
  String get novelSpeakStop => 'Stop reading aloud';

  @override
  String get novelTranslate => 'Translate chapter';

  @override
  String get novelTranslateShowOriginal => 'Show original';

  @override
  String novelTranslateFailed(String error) {
    return 'Translation failed: $error';
  }

  @override
  String get novelSpeechUnavailable =>
      'Text to speech is not available on this device';

  @override
  String get novelSpeechVoice => 'Voice';

  @override
  String get novelSpeechVoiceDefault => 'System default';

  @override
  String get novelSpeakPrevious => 'Previous line';

  @override
  String get novelSpeakNext => 'Next line';

  @override
  String get novelTapPaging => 'Tap edges to turn page';

  @override
  String get novelTapPagingDesc =>
      'Tap the left or right side to scroll a page, the middle shows the controls';

  @override
  String get novelPaged => 'Page turning';

  @override
  String get novelPagedDesc =>
      'Split the chapter into pages and swipe or tap to turn them instead of scrolling';

  @override
  String novelPageOf(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String get novelPaginating => 'Laying out pages';

  @override
  String get novelTools => 'Contents, search and highlights';

  @override
  String get novelContents => 'Contents';

  @override
  String get novelContentsEmpty => 'This chapter has no headings';

  @override
  String get novelSearch => 'Search';

  @override
  String get novelSearchHint => 'Search in this chapter';

  @override
  String get novelSearchNone => 'No matches';

  @override
  String novelSearchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches',
      one: '1 match',
    );
    return '$_temp0';
  }

  @override
  String get novelHighlights => 'Highlights';

  @override
  String get novelHighlightsEmpty =>
      'Select some text and tap Highlight to keep it here';

  @override
  String get novelHighlight => 'Highlight';

  @override
  String get novelHighlightNote => 'Note';

  @override
  String get novelHighlightNoteHint => 'Add a note';

  @override
  String get novelHighlightRemove => 'Remove highlight';

  @override
  String get novelHighlightFailed =>
      'Couldn\'t match that selection to the text';

  @override
  String novelMinutesLeft(int count) {
    return '$count min left';
  }

  @override
  String get novelBold => 'Bold text';

  @override
  String get novelBoldDesc => 'Use a heavier weight';

  @override
  String readerFinishedChapter(String chapter) {
    return 'Finished $chapter';
  }

  @override
  String readerNextUp(String chapter) {
    return 'Next: $chapter';
  }

  @override
  String readerPreviousUp(String chapter) {
    return 'Previous: $chapter';
  }

  @override
  String get readerNoPages => 'This chapter has no pages';

  @override
  String get readerLoadingPages => 'Loading pages…';

  @override
  String get readerSlowPage => 'Still loading this page…';

  @override
  String get readerPageFailed => 'Couldn\'t load this page';

  @override
  String get playerShowComments => 'Show comments';

  @override
  String get playerHideComments => 'Hide comments';

  @override
  String get playerSubtitles => 'Subtitles';

  @override
  String get playerSubtitlesOff => 'Subtitles off';

  @override
  String get playerAudio => 'Audio';

  @override
  String get playerAddSubtitle => 'Add subtitle file';

  @override
  String get playerAddAudio => 'Add audio file';

  @override
  String get playerChapters => 'Chapters';

  @override
  String get playerSkipSubmit => 'Submit skip times';

  @override
  String get playerSkipSubmitDesc =>
      'Mark where the opening, ending or recap starts and ends in this episode and share it with AniSkip, so everyone gets the skip button.';

  @override
  String get playerSkipStart => 'Start';

  @override
  String get playerSkipEnd => 'End';

  @override
  String get playerSkipUseNow => 'Use current position';

  @override
  String get playerSkipSend => 'Submit to AniSkip';

  @override
  String get playerSkipSent => 'Skip times submitted to AniSkip, thank you';

  @override
  String playerSkipFailed(String error) {
    return 'AniSkip refused the skip times: $error';
  }

  @override
  String get playerUnsupported =>
      'The video player can\'t run on this device (its Android version is too old for the bundled player library). Tap to copy the details.';

  @override
  String get playerSkipNoMal =>
      'This title has no MyAnimeList id, AniSkip can\'t take it';

  @override
  String get playerNoChapters => 'No chapters';

  @override
  String get playerTimestamp => 'Timestamp';

  @override
  String get playerAutoPlayDelay => 'Next episode countdown';

  @override
  String get playerWatchedAt => 'Count as watched at';

  @override
  String playerNextIn(int seconds) {
    return 'Next episode in ${seconds}s';
  }

  @override
  String get playerPlayNow => 'Play now';

  @override
  String playerAutoSkipOn(String name) {
    return '$name: will skip automatically for this title';
  }

  @override
  String playerAutoSkipOff(String name) {
    return '$name: will not skip automatically for this title';
  }

  @override
  String get playerAudioLanguage => 'Preferred audio language';

  @override
  String get playerLanguageOrderHint =>
      'Separate languages with commas. The first one found is used.';

  @override
  String get playerPip => 'Picture in picture';

  @override
  String get playerAutoPip => 'Picture in picture on leave';

  @override
  String get playerAutoPipDesc =>
      'Keep playing in a small window when you leave the app';

  @override
  String get playerPipPlay => 'Play';

  @override
  String get playerPipPause => 'Pause';

  @override
  String get playerPipBack => 'Rewind';

  @override
  String get playerPipForward => 'Forward';

  @override
  String get playerPipRestore => 'Back to the player';

  @override
  String get playerPipActive => 'Playing in a small window';

  @override
  String get listDateAdded => 'Added to list';

  @override
  String get listDateLastWatched => 'Last watched';

  @override
  String playerAutoPlaying(String title) {
    return 'Playing $title next…';
  }

  @override
  String playerShadersFailed(String error) {
    return 'Couldn\'t install the shaders: $error';
  }

  @override
  String playerChapter(int number) {
    return 'Chapter $number';
  }

  @override
  String get playerPerTitle => 'Only for this title';

  @override
  String get playerPerTitleDesc =>
      'Keep these options for this title and leave your defaults alone';

  @override
  String get playerSwapGestures => 'Swap swipe sides';

  @override
  String get playerSwapGesturesDesc =>
      'Brightness on the left and volume on the right';

  @override
  String get playerOpenBig => 'Open in big view';

  @override
  String get playerOpenBigDesc =>
      'Start the player fullscreen instead of with the episode list';

  @override
  String get playerPauseOnBlur => 'Pause when out of focus';

  @override
  String get playerPauseOnBlurDesc =>
      'Pause while the app is covered, like the notification panel, and resume when you come back';

  @override
  String get playerAudioOutput => 'Audio output';

  @override
  String get fontAppDefault => 'App font';

  @override
  String get fontImport => 'Import font';

  @override
  String get fontSample => 'The quick brown fox jumps over the lazy dog';

  @override
  String get playerSubtitleDelay => 'Subtitle delay';

  @override
  String get playerAudioDelay => 'Audio delay';

  @override
  String get playerDelayReset => 'Reset';

  @override
  String get playerOnlineSubtitles => 'Online subtitles';

  @override
  String get playerOnlineSearchHint => 'Title and episode';

  @override
  String get playerOnlineNone => 'No subtitles found';

  @override
  String playerOnlineFailed(String error) {
    return 'Subtitle search failed: $error';
  }

  @override
  String playerOnlineDownloadFailed(String error) {
    return 'Could not download this subtitle: $error';
  }

  @override
  String get playerOnlineMatch => 'Matches this file';

  @override
  String get playerOnlineEpisode => 'Episode match';

  @override
  String playerOnlineDownloads(int count) {
    return '$count downloads';
  }

  @override
  String get playerSeekPreview => 'Seek preview';

  @override
  String get playerSeekPreviewDesc =>
      'Show a small frame preview above the seek bar while scrubbing. Opens a second low resolution decoder, so it uses extra data on streams.';

  @override
  String get playerSettingsChip => 'Settings';

  @override
  String get playerAudioDevice => 'Audio device';

  @override
  String get settingsDownloads => 'Downloads';

  @override
  String get settingsDownloadsDesc =>
      'Offline episodes, queue and offline mode';

  @override
  String get downloadsTitle => 'Downloads';

  @override
  String get widgetContinue => 'Continue';

  @override
  String get widgetReleases => 'Releasing soon';

  @override
  String get widgetMore => 'Also in progress';

  @override
  String get widgetNothing => 'Nothing to continue yet';

  @override
  String get downloadStorageTitle => 'Storage';

  @override
  String downloadStorageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads',
      one: '1 download',
    );
    return '$_temp0 · $size';
  }

  @override
  String downloadStorageWatched(String size) {
    return '$size already watched or read';
  }

  @override
  String get downloadFreeUp => 'Free up space';

  @override
  String downloadFreeUpConfirm(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count watched downloads',
      one: '1 watched download',
    );
    return 'Delete $_temp0 and free $size?';
  }

  @override
  String downloadFreed(String size) {
    return 'Freed $size';
  }

  @override
  String get downloadDeleteWatched => 'Delete watched';

  @override
  String get downloadDeleteAll => 'Delete all';

  @override
  String downloadDeleteAllConfirm(String title) {
    return 'Delete every download of $title?';
  }

  @override
  String get downloadNothingWatched =>
      'Nothing you have finished is downloaded';

  @override
  String get downloadStorageEmpty => 'No downloads are using space';

  @override
  String get downloadsOpenDesc =>
      'See the queue and everything saved on this device';

  @override
  String get downloadTitle => 'Download';

  @override
  String get downloadMetaOnly => 'Metadata only';

  @override
  String get downloadMetaFailed => 'Couldn\'t create the title folder';

  @override
  String downloadMetaSaved(String path) {
    return 'Saved. Put your files in $path';
  }

  @override
  String get downloadAlready => 'Already downloaded or in the queue';

  @override
  String get downloadPickStream => 'Download which stream?';

  @override
  String get downloadPickSubtitle => 'Download which subtitles?';

  @override
  String get downloadPickAudio => 'Download which audio track?';

  @override
  String get downloadAudio => 'Audio';

  @override
  String get downloadHlsNeedsFfmpeg =>
      'This stream is an HLS playlist. Downloading it needs the FFmpeg addon.';

  @override
  String get downloadSourceMissing =>
      'The source for this episode is not installed';

  @override
  String get downloadDashDrm => 'This stream is DRM protected';

  @override
  String get downloadDashNoVideo => 'The DASH manifest has no video';

  @override
  String get downloadWaitingConnection => 'Waiting for a connection';

  @override
  String get downloadSubtitles => 'Subtitles';

  @override
  String get downloadDownloaded => 'Downloaded';

  @override
  String get downloadOffline => 'Offline';

  @override
  String get downloadDelete => 'Delete download';

  @override
  String get downloadCancel => 'Cancel';

  @override
  String get downloadPause => 'Pause';

  @override
  String get downloadPaused => 'Paused';

  @override
  String get downloadResume => 'Resume';

  @override
  String get downloadPauseAll => 'Pause all';

  @override
  String get downloadResumeAll => 'Resume all';

  @override
  String get downloadQueuedState => 'Waiting in the queue';

  @override
  String get downloadResolving => 'Getting the stream…';

  @override
  String get downloadUsedFallback => 'No matching stream, used the first one';

  @override
  String get downloadTabQueue => 'Queue';

  @override
  String get downloadTabDone => 'Done';

  @override
  String get downloadTabFailed => 'Failed';

  @override
  String get downloadEmptyQueue => 'Nothing is downloading';

  @override
  String get downloadEmptyDone => 'Nothing downloaded yet';

  @override
  String get downloadEmptyFailed => 'No failed downloads';

  @override
  String get downloadNext => 'Next episode';

  @override
  String downloadNextN(int count) {
    return 'Next $count episodes';
  }

  @override
  String get downloadCustom => 'Custom amount…';

  @override
  String downloadCustomPrompt(int max) {
    return 'How many from here? (1–$max)';
  }

  @override
  String downloadUnwatched(int count) {
    return 'All unwatched ($count)';
  }

  @override
  String downloadRange(int count) {
    return 'This range ($count)';
  }

  @override
  String downloadAll(int count) {
    return 'All episodes ($count)';
  }

  @override
  String downloadQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes queued',
      one: '1 episode queued',
    );
    return '$_temp0';
  }

  @override
  String downloadFinished(String name) {
    return '$name downloaded';
  }

  @override
  String downloadFailedBody(String name) {
    return '$name failed to download';
  }

  @override
  String downloadStorage(String size) {
    return '$size used by downloads';
  }

  @override
  String get downloadQueueHeader => 'Queue';

  @override
  String get downloadParallel => 'Downloads at once';

  @override
  String get downloadParallelDesc =>
      'Run one download at a time or several together';

  @override
  String get downloadOneByOne => 'One by one';

  @override
  String get downloadNotifications => 'Download notifications';

  @override
  String get downloadNotificationsDesc =>
      'Live progress where the system supports it, otherwise a note when a download finishes';

  @override
  String get downloadNotifyLive => 'Live';

  @override
  String get downloadNotifyDone => 'When done';

  @override
  String get downloadNotifyOff => 'Off';

  @override
  String get downloadInfoFile => 'Write an info file next to each download';

  @override
  String get downloadInfoFileDesc =>
      'Saves the stream, quality, subtitle and skip times as a small .json file';

  @override
  String get offlineHeader => 'Offline';

  @override
  String get offlineModeDesc =>
      'Auto goes offline only when the app starts without a connection. Always stays offline until you change it.';

  @override
  String get offlineModeOff => 'Off';

  @override
  String get offlineModeAlways => 'Always';

  @override
  String get offlineModeOn =>
      'Offline mode is on. Changes are saved here and sent when you are back online.';

  @override
  String get offlineSaved =>
      'Saved on this device, it will sync when you are online';

  @override
  String offlineSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes synced',
      one: '1 change synced',
    );
    return '$_temp0';
  }

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes waiting to sync',
      one: '1 change waiting to sync',
    );
    return '$_temp0';
  }

  @override
  String get offlinePendingTitle => 'Changes waiting to sync';

  @override
  String get offlinePendingNone => 'Nothing waiting';

  @override
  String get offlineSyncNow => 'Sync now';

  @override
  String get offlineDiscard => 'Discard';

  @override
  String get downloadNotOffline =>
      'This episode is not downloaded, so it is not available offline';

  @override
  String get offlineModeChip => 'Offline';

  @override
  String get downloadNextChapter => 'Next chapter';

  @override
  String downloadNextChapters(int count) {
    return 'Next $count chapters';
  }

  @override
  String downloadUnread(int count) {
    return 'All unread ($count)';
  }

  @override
  String downloadAllChapters(int count) {
    return 'All chapters ($count)';
  }

  @override
  String downloadPagesProgress(int done, int total) {
    return '$done / $total pages';
  }

  @override
  String downloadPagesCount(int count) {
    return '$count pages';
  }

  @override
  String get downloadFfmpegTitle => 'FFmpeg addon needed';

  @override
  String get downloadFfmpegBody =>
      'This stream is an HLS playlist. The FFmpeg addon joins its pieces into one mp4 file. Without it the pieces are kept in an episode folder and play from there.';

  @override
  String get downloadFfmpegInstall => 'Install';

  @override
  String get downloadFfmpegInstalling =>
      'Installing FFmpeg, this can take a while…';

  @override
  String get downloadFinishing => 'Joining the pieces into one file…';

  @override
  String downloadSegmentsProgress(int done, int total) {
    return '$done / $total parts';
  }

  @override
  String get downloadTorrentNoFile =>
      'The torrent has no video file to download';

  @override
  String downloadServiceText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloading $count items',
      one: 'Downloading 1 item',
    );
    return '$_temp0';
  }

  @override
  String get downloadAutoDelete => 'Delete watched downloads';

  @override
  String get downloadAutoDeleteDesc =>
      'Removes a download once your progress reaches that episode or chapter';

  @override
  String get downloadConnections => 'Connections per download';

  @override
  String get downloadConnectionsDesc =>
      'Splits a big file into parts fetched at the same time. Some servers limit this.';

  @override
  String get downloadPlayChoice => 'Play from';

  @override
  String get downloadPlayLocalDesc => 'The file saved on this device';

  @override
  String get downloadPlayStream => 'Stream online';

  @override
  String get downloadPlayStreamDesc => 'Load the episode from the source';

  @override
  String get offlineFeedTitle => 'Downloaded on this device';

  @override
  String get offlineFeedEmpty =>
      'Download something while you are online and it shows up here';

  @override
  String get offlineEnabled => 'Offline mode is on';

  @override
  String get offlineDisabled => 'Offline mode is off';

  @override
  String get downloadReadChoice => 'Read from';

  @override
  String get downloadReadLocalDesc => 'The pages saved on this device';

  @override
  String get downloadReadOnline => 'Read online';

  @override
  String get downloadReadOnlineDesc => 'Load the chapter from the source';

  @override
  String downloadDeleteConfirm(String name) {
    return 'Delete $name from this device?';
  }

  @override
  String downloadCancelConfirm(String name) {
    return 'Cancel the download of $name? What was already downloaded is deleted.';
  }

  @override
  String get downloadFfmpegFolder => 'Keep as folder';

  @override
  String offlineDiscardConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Throw away $count changes that were never sent? This can\'t be undone.',
      one: 'Throw away the change that was never sent? This can\'t be undone.',
    );
    return '$_temp0';
  }

  @override
  String get downloadWaitingWifi => 'Waiting for Wi-Fi';

  @override
  String get downloadWaitingMetered => 'Paused on a metered connection';

  @override
  String get downloadWifiOnly => 'Wi-Fi only';

  @override
  String get downloadWifiOnlyDesc =>
      'Downloads wait while you are on mobile data';

  @override
  String get downloadMetered => 'Pause on metered connections';

  @override
  String get downloadMeteredDesc =>
      'Also waits on Wi-Fi that your device marks as metered';

  @override
  String get downloadSpeedLimit => 'Speed limit';

  @override
  String get downloadSpeedLimitDesc => 'Caps the total download speed';

  @override
  String get downloadUnlimited => 'Unlimited';

  @override
  String get downloadMoveToTop => 'Move to top';

  @override
  String downloadSwarm(int seeds, int peers) {
    return '$seeds seeds · $peers peers';
  }

  @override
  String get downloadTorrentFile => 'Which file?';

  @override
  String get downloadTorrentAuto => 'Match the episode automatically';

  @override
  String get downloadTorrentLoading => 'Reading the torrent…';

  @override
  String get watchAutoSource => 'Switch to the next source automatically';

  @override
  String get watchAutoSourceDesc =>
      'If the source can\'t find the title or fails to load, try the next installed source';

  @override
  String get extensionTest => 'Test extensions';

  @override
  String get extensionTestCopy => 'Copy the failures and their logs';

  @override
  String get extensionTestQuery => 'Search term';

  @override
  String get extensionTestRun => 'Run';

  @override
  String get extensionTestStop => 'Stop';

  @override
  String get extensionTestNone => 'No installed extensions of this type';

  @override
  String get extensionTestNotRun => 'Not tested yet';

  @override
  String get extensionTestSearch => 'Search';

  @override
  String get extensionTestDetail => 'Details';

  @override
  String get extensionTestUnits => 'Episodes / chapters';

  @override
  String get extensionTestLinks => 'Streams / pages';

  @override
  String extensionTestFailedAt(String step) {
    return 'Failed at $step';
  }

  @override
  String extensionTestSummary(int done, int total, int passed, int failed) {
    return '$done of $total tested · $passed passed · $failed failed';
  }

  @override
  String get extensionTestCopyLogs => 'Copy everything with the full logs';

  @override
  String get onboardingFeaturesTitle => 'All of it in one place';

  @override
  String get onboardingFeaturesBody =>
      'Everything you track, watch and read, without juggling apps.';

  @override
  String get onboardingFeatureTrack => 'Track everything';

  @override
  String get onboardingFeatureTrackDesc =>
      'Lists, progress and scores on AniList, MyAnimeList, Simkl, Kitsu and MangaBaka.';

  @override
  String get onboardingFeatureWatch => 'Watch and read';

  @override
  String get onboardingFeatureWatchDesc =>
      'Install extensions and stream anime or read manga and novels right in the app.';

  @override
  String get onboardingFeatureOffline => 'Take it offline';

  @override
  String get onboardingFeatureOfflineDesc =>
      'Download episodes and chapters, and keep going without a connection.';

  @override
  String get onboardingFeatureSync => 'Keep lists in sync';

  @override
  String get onboardingFeatureSyncDesc =>
      'Mirror your list across services, or let whichever is ahead win.';

  @override
  String get onboardingServices => 'Works with';

  @override
  String sourceNotifyOn(String source) {
    return 'You\'ll be told when $source has something new';
  }

  @override
  String get sourceNotifyOff => 'Release notifications off';

  @override
  String get sourceNotifyNeedsSource => 'Pick a source with a match first';

  @override
  String sourceNotifyAllOut(int count) {
    return 'Everything ($count) is already out, nothing to wait for';
  }

  @override
  String get sourceNotifyTooltipOn => 'Stop release notifications';

  @override
  String get sourceNotifyTooltipOff => 'Notify me about new releases';

  @override
  String sourceFoundEpisode(String number, String source) {
    return 'Episode $number is out on $source';
  }

  @override
  String sourceFoundEpisodes(String from, String to, String source) {
    return 'Episodes $from–$to are out on $source';
  }

  @override
  String sourceFoundChapter(String number, String source) {
    return 'Chapter $number is out on $source';
  }

  @override
  String sourceFoundChapters(String from, String to, String source) {
    return 'Chapters $from–$to are out on $source';
  }

  @override
  String sourceFoundSummary(int count) {
    return '$count titles have something new';
  }

  @override
  String get navSources => 'Sources';

  @override
  String sourceInactiveOpen(String manager) {
    return 'This source belongs to $manager, which isn\'t the active extension service';
  }

  @override
  String get sourceAlertsHeader => 'Release notifications';

  @override
  String get sourceAlertsSwitch => 'Check subscribed titles';

  @override
  String get sourceAlertsSwitchDesc =>
      'Once each time the app opens, for titles you turned the bell on';

  @override
  String get sourceSkipUnstarted => 'Skip titles you haven\'t started';

  @override
  String get sourceSkipUnstartedDesc =>
      'Nothing watched or read yet, but episodes already exist';

  @override
  String get sourceSkipUnseen => 'Skip while you have unseen episodes';

  @override
  String get sourceSkipUnseenDesc =>
      'You still have released episodes to catch up on';

  @override
  String get sourceManage => 'Subscriptions';

  @override
  String sourceManageDesc(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titles',
      one: '1 title',
      zero: 'No titles',
    );
    return '$_temp0';
  }

  @override
  String get sourceCheckNow => 'Check now';

  @override
  String get sourceCheckNowDesc => 'Ignores the schedule and the skip rules';

  @override
  String get sourceChecking => 'Checking…';

  @override
  String sourceCheckResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titles have something new',
      one: '1 title has something new',
      zero: 'Nothing new',
    );
    return '$_temp0';
  }

  @override
  String get sourceEmpty => 'No subscriptions yet';

  @override
  String get sourceEmptyMessage =>
      'Tap the bell above a title\'s episodes to be told about new ones';

  @override
  String get sourceAll => 'All';

  @override
  String sourceInactive(String manager) {
    return 'Inactive: $manager';
  }

  @override
  String sourceMissingDesc(String source) {
    return '$source isn\'t installed in this extension service';
  }

  @override
  String get sourceUnreachable => 'Source isn\'t responding';

  @override
  String get sourceFinished => 'Finished';

  @override
  String get sourceSkippedCompleted => 'Skipped: completed';

  @override
  String get sourceSkippedUnstarted => 'Skipped: not started';

  @override
  String get sourceSkippedUnseen => 'Skipped: unseen episodes';

  @override
  String get sourceWaiting => 'Waiting for the next release';

  @override
  String sourceNextCheck(String when) {
    return 'Next check $when';
  }

  @override
  String get sourceSoon => 'soon';

  @override
  String sourceInHours(int count) {
    return 'in ${count}h';
  }

  @override
  String sourceInDays(int count) {
    return 'in ${count}d';
  }

  @override
  String sourceLatest(String number) {
    return 'Latest: $number';
  }

  @override
  String get sourceMute => 'Mute';

  @override
  String get sourceUnmute => 'Unmute';

  @override
  String get sourceMuted => 'Muted';

  @override
  String get sourceUnsubscribe => 'Unsubscribe';

  @override
  String get sourcePickAnother => 'Pick another source';

  @override
  String get sourceOpenExtensions => 'Open extensions';

  @override
  String get sourceNoticesEmpty => 'No release notices yet';

  @override
  String get sourceNoticesEmptyMessage =>
      'New episodes and chapters from your subscribed titles show up here';

  @override
  String get sourceOpenTitle => 'Open title';

  @override
  String get extensionsLoading => 'Loading extensions…';

  @override
  String get updateWhatsNew => 'What\'s new';

  @override
  String get updateLater => 'Later';

  @override
  String get updateSkipVersion => 'Skip this version';

  @override
  String get updatePreparing => 'Preparing…';

  @override
  String get updateDownloading => 'Downloading';

  @override
  String get updateInstalling => 'Installing…';

  @override
  String updateSizeOf(String done, String total) {
    return '$done of $total';
  }

  @override
  String updateSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String updateReleased(String date) {
    return 'Released $date';
  }

  @override
  String get updateNoAsset => 'This release has no download for your device';

  @override
  String get updateUpToDate => 'You\'re on the latest version';

  @override
  String get updateIosHint =>
      'iOS builds aren\'t on the App Store. Grab the .ipa from the release page and sideload it with AltStore or SideStore';

  @override
  String get updateOpenedBrowser => 'Check your browser';

  @override
  String get updateTryAgain => 'Try again';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsDesc =>
      'Alerts for your lists, new episodes and chapters, and comment replies';

  @override
  String get settingsAboutUpdates => 'About & updates';

  @override
  String get settingsAboutUpdatesDesc =>
      'App updates, version, logs, links and support';

  @override
  String get settingsGroupAccount => 'Your account';

  @override
  String get settingsGroupContent => 'Content';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get settingsAnimeDesc =>
      'Player, subtitles, skipping, episode list and episode details';

  @override
  String get settingsMangaDesc =>
      'Reader mode, controls, display and chapter tracking';

  @override
  String get settingsNovelDesc =>
      'Text, page turning, translation and read aloud';

  @override
  String get settingsLocalPlay => 'Local play';

  @override
  String get settingsLocalPlayDesc =>
      'Play files, folders, network streams and torrents, or open a book';

  @override
  String get settingsLocalPlayVideo => 'Video';

  @override
  String get settingsLocalPlayBooks => 'Books';

  @override
  String get settingsWatchSections => 'Sections';

  @override
  String get settingsSectionLists => 'Episode and chapter lists';

  @override
  String get settingsSectionProgress => 'Progress tracking';

  @override
  String get updateChannelDesc =>
      'Stable is the tested release. Pre-release and Alpha get new features sooner but may break';

  @override
  String get checkNowDesc => 'Look for a newer version right away';

  @override
  String get generalSectionBasics => 'Language & behaviour';

  @override
  String get generalSectionSecurity => 'Security';

  @override
  String get generalSectionPrivacy => 'Privacy';

  @override
  String get secPlayerPlayback =>
      'Default speed, auto play, video fit, orientation and picture in picture';

  @override
  String get secPlayerSkip => 'Skip openings, endings and recaps automatically';

  @override
  String get secPlayerControls =>
      'Swipe, hold and tap gestures and seek preview';

  @override
  String get secPlayerSubtitles =>
      'Languages, appearance and subtitle rendering';

  @override
  String get secPlayerShaders => 'Anime upscaling and your own shaders';

  @override
  String get secPlayerEngine =>
      'Decoder, video and audio output, buffering. Only change these if playback has problems';

  @override
  String get secPlayerMpv => 'mpv.conf, scripts and advanced tuning';

  @override
  String get secAnimeList => 'Filler episodes and unwatched thumbnails';

  @override
  String get secProgress =>
      'When your watched or read progress is saved to your list';

  @override
  String get secAnimeDetails =>
      'Where episode titles, thumbnails and summaries come from';

  @override
  String get secReaderReading =>
      'Reading mode, page turning, zoom and next chapter';

  @override
  String get secReaderControls => 'Tap zones, volume keys and auto scroll';

  @override
  String get secReaderDisplay =>
      'Background, brightness, fullscreen and page number';

  @override
  String get secNovelText => 'Font, size, spacing, margins and page turning';

  @override
  String get secNovelTranslate => 'Translate chapters while you read';

  @override
  String get secNovelSpeech => 'Voice, speed and pitch for read aloud';

  @override
  String get secNotifyAbout => 'Pick which kinds of activity send an alert';

  @override
  String get layoutTitle => 'Layout';

  @override
  String get layoutDesc => 'Choose, move and hide the buttons on the bars';

  @override
  String get layoutHint =>
      'Drag a button to move it (hold first on a touch screen). Tap one to cut, move or hide it';

  @override
  String layoutDropInto(String zone) {
    return 'Drop in: $zone';
  }

  @override
  String layoutCutting(String name) {
    return 'Moving $name. Press a paste button to place it';
  }

  @override
  String get layoutTitleFixed => 'Title';

  @override
  String get layoutZoneTopStart => 'Top bar, before the title';

  @override
  String get layoutZoneTopEnd => 'Top bar, after the title';

  @override
  String get layoutZoneBottomStart => 'Bottom bar, left';

  @override
  String get layoutZoneBottomEnd => 'Bottom bar, right';

  @override
  String get layoutZoneSecondRow => 'Hidden: second row in normal view';

  @override
  String get layoutZoneOverflow => 'Hidden: in the more menu';

  @override
  String get layoutEmptyZone => 'Drop buttons here';

  @override
  String get layoutCut => 'Cut';

  @override
  String get layoutPaste => 'Paste here';

  @override
  String get layoutHide => 'Hide';

  @override
  String layoutMoveTo(String zone) {
    return 'Move to $zone';
  }

  @override
  String get layoutReset => 'Reset to default';

  @override
  String get layoutMore => 'More';

  @override
  String get sourceWhyAction => 'Why no alert?';

  @override
  String get sourceWhyStatus => 'Status';

  @override
  String get sourceWhyLastCheck => 'Last checked';

  @override
  String get sourceWhyNever => 'Not yet';

  @override
  String get sourceWhyNextCheck => 'Next check';

  @override
  String get sourceWhyNewest => 'Newest at the source';

  @override
  String get sourceWhyProgress => 'Your progress';

  @override
  String get sourceWhyListStatus => 'List status';

  @override
  String get sourceWhyFailures => 'Failed checks in a row';

  @override
  String get sourceWhyLastRelease => 'Last new release seen';

  @override
  String get sourceWhyVerdictNew =>
      'A new release appears here as soon as the source lists it and the next check runs.';

  @override
  String get sourceWhyVerdictAhead =>
      'The source is already ahead of your progress, so you were told about it once. Read or watch up to it to get the next alert.';

  @override
  String get sourceWhyVerdictSkipped =>
      'This title is skipped by the rules above. Change them in notification settings, or use Check now to run it anyway.';

  @override
  String get sourceWhyVerdictBroken =>
      'The source can\'t be reached or has been removed, so nothing is being checked.';

  @override
  String get sourceWhyVerdictMuted => 'This subscription is muted.';

  @override
  String get externalPlayerTitle => 'Open stream elsewhere';

  @override
  String get externalCopyUrl => 'Copy stream link';

  @override
  String get externalCopied => 'Stream link copied';

  @override
  String get externalChooser => 'Open in another app';

  @override
  String get externalVlc => 'Open in VLC';

  @override
  String get externalMpv => 'Open in mpv';

  @override
  String get externalWebVideoCast => 'Web Video Cast';

  @override
  String get castViaAppHint => 'Send the stream to the Web Video Cast app';

  @override
  String get externalFailed =>
      'Couldn\'t open the stream. Is the player installed?';

  @override
  String get addonInstalled => 'Installed';

  @override
  String get loadFailedActivity => 'Couldn\'t load activity';

  @override
  String get loadFailedFavourites => 'Couldn\'t load favourites. Retry';

  @override
  String get loadFailedStats => 'Couldn\'t load stats';

  @override
  String get loadFailedReplies => 'Couldn\'t load replies';

  @override
  String get cantBeUndone => 'This can\'t be undone.';

  @override
  String get searchTags => 'Search tags';

  @override
  String get spoilerTapToView => 'Spoiler, tap to view';

  @override
  String get mediaVideo => 'Video';

  @override
  String get notificationSomeone => 'Someone';

  @override
  String get notificationATitle => 'a title';

  @override
  String get notificationAddedDetail => 'Was added to AniList';

  @override
  String get updateNoReleases => 'No releases found';

  @override
  String get updateInvalidResponse => 'Invalid update response';

  @override
  String anilistRateLimited(String seconds) {
    return 'AniList rate limit reached. Try again in $seconds seconds.';
  }

  @override
  String get commentsRateLimited => 'Rate limited';

  @override
  String get commentsConnectFailed => 'Failed to connect';

  @override
  String get dnsNoRecords => 'No A records returned';

  @override
  String get importTokenRejected => 'Token rejected';

  @override
  String get developerRoleLead => 'Lead Developer';

  @override
  String get developerRoleModerator => 'Discord Moderator';

  @override
  String extensionManagerTitle(String type) {
    return '$type manager';
  }

  @override
  String extensionsOfType(String type) {
    return '$type extensions';
  }

  @override
  String extensionSettingsTitle(String name) {
    return '$name settings';
  }

  @override
  String extensionNoSettings(String name) {
    return '$name doesn\'t provide any settings.';
  }

  @override
  String notificationAired(String episode, String title) {
    return 'Episode $episode of $title aired';
  }

  @override
  String notificationAiredDetail(String episode) {
    return 'Episode $episode aired';
  }

  @override
  String notificationAdded(String title) {
    return '$title was added to AniList';
  }

  @override
  String updateNotFound(String message) {
    return 'Update server couldn\'t find that release: $message';
  }

  @override
  String get installStepJre => 'Java runtime';

  @override
  String get installStepCore => 'Runtime core';

  @override
  String installStepsProgress(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get stepChecking => 'Checking…';

  @override
  String get stepUpToDate => 'Up to date';

  @override
  String stepUpToDateWith(String detail) {
    return 'Up to date · $detail';
  }

  @override
  String get stepWillInstall => 'Will be installed';

  @override
  String get stepWillUpdate => 'Will be updated';

  @override
  String stepWillUpdateTo(String version) {
    return 'Will be updated to $version';
  }

  @override
  String get stepInstalled => 'Installed';

  @override
  String get stepNotNeeded => 'Not needed here';

  @override
  String get stepFailed => 'Failed';

  @override
  String stepFailedWith(String reason) {
    return 'Failed: $reason';
  }

  @override
  String get installNeedsRuntime =>
      'It runs on the Java runtime and the shared runtime core. They are installed first, and updated if they changed.';

  @override
  String get installRuntimeNewer =>
      'The runtime this manager runs on has an update.';

  @override
  String get removeJvmTitle => 'Remove the Java runtime?';

  @override
  String get removeJvmMessage =>
      'Desktop extension managers stop working until it is installed again. It is downloaded again the next time you install or open one.';

  @override
  String get runtimePreparing => 'Preparing the runtime…';

  @override
  String get calendarAll => 'All';

  @override
  String get calendarAnime => 'Anime';

  @override
  String get calendarManga => 'Manga';

  @override
  String get readerCloudflare => 'Open in browser (Cloudflare check)';

  @override
  String get badgeBoardHint =>
      'Drag a badge onto a corner of the first card, or drag a badge already on it to move it. Badges swap places, so none ever overlap. Tap a badge below to turn it on or off.';

  @override
  String get unreadCounter => 'Unread counter';

  @override
  String get settingsShortcuts => 'Keyboard shortcuts';

  @override
  String get settingsShortcutsDesc => 'See, change and turn off every key';

  @override
  String get shortcutGroupApp => 'App';

  @override
  String get shortcutGroupPlayer => 'Video player';

  @override
  String get shortcutGroupReader => 'Reader';

  @override
  String get shortcutsEnableApp => 'App shortcuts';

  @override
  String get shortcutsEnablePlayer => 'Player shortcuts';

  @override
  String get shortcutsEnableReader => 'Reader shortcuts';

  @override
  String get shortcutsEnableDesc => 'Turn every key in this group on or off';

  @override
  String get shortcutNotSet => 'Not set';

  @override
  String get shortcutAddKey => 'Add a key';

  @override
  String get shortcutResetOne => 'Reset to default';

  @override
  String get shortcutResetAll => 'Reset all shortcuts';

  @override
  String get shortcutResetAllDesc => 'Put every key back to its default';

  @override
  String get shortcutPress => 'Press the key or combination you want';

  @override
  String get shortcutPressHint =>
      'Each combination can only belong to one action, so taking one moves it.';

  @override
  String get shortcutSeekPercent => 'Jump to a point of the video';

  @override
  String get shortcutSeekPercentKeys => '0 – 9';

  @override
  String get shortcutAppBack => 'Go back';

  @override
  String get shortcutAppFullscreen => 'Toggle fullscreen';

  @override
  String get shortcutAppGlass => 'Toggle glass mode';

  @override
  String get shortcutAppMaterialYou => 'Toggle Material You';

  @override
  String get shortcutAppDark => 'Toggle dark mode';

  @override
  String get shortcutAppOled => 'Toggle OLED black';

  @override
  String get shortcutAppSearch => 'Open search';

  @override
  String get shortcutAppSettings => 'Open settings';

  @override
  String get shortcutAppDownloads => 'Open downloads';

  @override
  String get shortcutAppNotifications => 'Open notifications';

  @override
  String get shortcutAppIncognito => 'Toggle incognito';

  @override
  String get shortcutAppShortcuts => 'Show keyboard shortcuts';

  @override
  String get shortcutPlayerPlayPause => 'Play or pause';

  @override
  String get shortcutPlayerSeekForward => 'Seek forward';

  @override
  String get shortcutPlayerSeekBack => 'Seek back';

  @override
  String get shortcutPlayerSeekForwardLong => 'Seek forward 30 seconds';

  @override
  String get shortcutPlayerSeekBackLong => 'Seek back 30 seconds';

  @override
  String get shortcutPlayerFrameForward => 'Next frame';

  @override
  String get shortcutPlayerFrameBack => 'Previous frame';

  @override
  String get shortcutPlayerVolumeUp => 'Volume up';

  @override
  String get shortcutPlayerVolumeDown => 'Volume down';

  @override
  String get shortcutPlayerMute => 'Mute';

  @override
  String get shortcutPlayerFullscreen => 'Fullscreen';

  @override
  String get shortcutPlayerNext => 'Next episode';

  @override
  String get shortcutPlayerPrevious => 'Previous episode';

  @override
  String get shortcutPlayerSkip => 'Skip intro or ending';

  @override
  String get shortcutPlayerPanel => 'Episode list';

  @override
  String get shortcutPlayerSpeedUp => 'Faster playback';

  @override
  String get shortcutPlayerSpeedDown => 'Slower playback';

  @override
  String get shortcutPlayerSpeedReset => 'Normal speed';

  @override
  String get shortcutPlayerSubtitleToggle => 'Subtitles on or off';

  @override
  String get shortcutPlayerSubtitleCycle => 'Next subtitle track';

  @override
  String get shortcutPlayerAudioCycle => 'Next audio track';

  @override
  String get shortcutPlayerStreamCycle => 'Next stream';

  @override
  String get shortcutPlayerFit => 'Change video fit';

  @override
  String get shortcutReaderRight => 'Page to the right';

  @override
  String get shortcutReaderLeft => 'Page to the left';

  @override
  String get shortcutReaderNextPage => 'Next page';

  @override
  String get shortcutReaderPreviousPage => 'Previous page';

  @override
  String get shortcutReaderControls => 'Show or hide controls';

  @override
  String get shortcutReaderNextChapter => 'Next chapter';

  @override
  String get shortcutReaderPreviousChapter => 'Previous chapter';

  @override
  String shortcutTaken(String action) {
    return 'Taken from $action';
  }

  @override
  String get incognitoTurnedOn => 'Incognito mode on';

  @override
  String get incognitoTurnedOff => 'Incognito mode off';

  @override
  String get onHoldAnime => 'On hold anime';

  @override
  String get onHoldManga => 'On hold manga';

  @override
  String get droppedAnime => 'Dropped anime';

  @override
  String get droppedManga => 'Dropped manga';

  @override
  String get generalSectionDesktop => 'Desktop';

  @override
  String get closeAction => 'When the window is closed';

  @override
  String get closeActionQuit => 'Quit the app';

  @override
  String get closeActionWhenBusy =>
      'Keep running in the tray while something is running';

  @override
  String get closeActionAlways => 'Always keep running in the tray';

  @override
  String get gamepadNav => 'Gamepad navigation';

  @override
  String get gamepadNavDesc =>
      'Move around the app and control the player with a game controller';

  @override
  String get trayShow => 'Show Dartotsu';

  @override
  String get trayQuit => 'Quit';

  @override
  String get trayIdle => 'Nothing running';

  @override
  String trayDownloading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloading $count items',
      one: 'Downloading $count item',
    );
    return '$_temp0';
  }

  @override
  String get traySyncing => 'Syncing your lists';

  @override
  String get trayUpdating => 'Updating the app';

  @override
  String get trayPlaying => 'Playing in a small window';

  @override
  String get traySearch => 'Search';

  @override
  String get trayPauseDownloads => 'Pause downloads';

  @override
  String get trayResumeDownloads => 'Resume downloads';

  @override
  String get playerDownloadTitle => 'Downloading the player';

  @override
  String get playerDownloadBody =>
      'Dartotsu fetches its video engine once. Playback starts as soon as it is ready.';

  @override
  String get playerDownloadStarting => 'Starting the download…';

  @override
  String get playerDownloadFailedTitle => 'Couldn\'t get the player';

  @override
  String get playerDownloadFailedBody =>
      'Check your connection and try again. The download picks up where it stopped.';

  @override
  String get playerDownloadRetry => 'Try again';

  @override
  String get playerDownloadCopy => 'Copy details';

  @override
  String get removePlayerTitle => 'Remove the player?';

  @override
  String get removePlayerMessage =>
      'Videos can\'t play until the player is downloaded again.';

  @override
  String get trailerFailed =>
      'Could not play the trailer here, opening it in the browser';

  @override
  String get forum => 'Forum';

  @override
  String get forumThreads => 'Threads';

  @override
  String get forumCreate => 'Create thread';

  @override
  String get forumSearch => 'Search forum';

  @override
  String get forumSearchFeed => 'Search';

  @override
  String get forumFeed => 'Feed';

  @override
  String get forumOverview => 'Overview';

  @override
  String get forumRecent => 'Recent activity';

  @override
  String get forumNew => 'New threads';

  @override
  String get forumSubscribed => 'Subscribed';

  @override
  String get forumCategories => 'Categories';

  @override
  String get forumEmpty => 'No threads yet';

  @override
  String get forumSignIn => 'Sign in to use the forum';

  @override
  String get forumCouldntLoad => 'Couldn\'t load the forum';

  @override
  String get forumByPrefix => 'By';

  @override
  String forumReplied(String time) {
    return 'replied $time';
  }

  @override
  String get forumRecentSection => 'Recently active threads';

  @override
  String get forumReleaseSection => 'Release discussion threads';

  @override
  String get forumNewSection => 'Newly created threads';

  @override
  String get forumViewAll => 'View all';

  @override
  String get forumLocked => 'This thread is locked';

  @override
  String get forumNoComments => 'No comments yet';

  @override
  String get forumTitleHint => 'Thread title';

  @override
  String get forumBodyHint => 'Write something. Markdown works.';

  @override
  String get forumTitleShort => 'Title needs at least 6 characters';

  @override
  String get forumTooLong => 'That\'s too long to post';

  @override
  String get forumBodyEmpty => 'Write something first';

  @override
  String get forumPickCategory => 'Pick at least one category';

  @override
  String forumReplyTo(String name) {
    return 'Reply to $name';
  }

  @override
  String get forumDeleteThread => 'Delete this thread?';

  @override
  String get forumDeleteComment => 'Delete this comment?';

  @override
  String get forumDeleted => 'Deleted';

  @override
  String get forumLike => 'Like';

  @override
  String get forumSubscribe => 'Subscribe';

  @override
  String get forumUnsubscribe => 'Unsubscribe';

  @override
  String get markupBold => 'Bold';

  @override
  String get markupItalic => 'Italic';

  @override
  String get markupSpoiler => 'Spoiler';

  @override
  String get markupLink => 'Link';

  @override
  String get markupImage => 'Image';

  @override
  String get dubbedReleases => 'Dubbed releases';

  @override
  String get dubFilterOff => 'Showing all releases';

  @override
  String get dubFilterOn => 'Showing dubbed releases only';

  @override
  String get dubLoadFailed => 'Could not load the dub release schedule';

  @override
  String get repositoryUrlOrShortcode => 'Repository URL or shortcode';

  @override
  String get repositoryAlreadyAdded => 'Repository already added';

  @override
  String get readerMangaAutoMode => 'Manga mode (Auto)';

  @override
  String get readerWebtoonAutoMode => 'Webtoon mode (Auto)';

  @override
  String get readerWebtoon => 'Webtoon';

  @override
  String get reconnectNow => 'Reconnect now';

  @override
  String get rankings => 'Rankings';

  @override
  String get externalLinks => 'External links';

  @override
  String dubEpisode(int episode) {
    return 'Dub Ep $episode';
  }

  @override
  String shortcodeNotFound(String code) {
    return 'No repository found for \"$code\"';
  }

  @override
  String tokenExpiresIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Token expires in $days days',
      one: 'Token expires in 1 day',
    );
    return '$_temp0';
  }

  @override
  String get search => 'Search';

  @override
  String get exportList => 'Export list';

  @override
  String exportListDesc(String service) {
    return 'Save your $service list to a file (MAL XML, JSON or tar.gz)';
  }

  @override
  String get exportListXmlAnime => 'MAL XML, anime (.xml)';

  @override
  String get exportListXmlManga => 'MAL XML, manga (.xml)';

  @override
  String get exportListJson => 'JSON (.json)';

  @override
  String get exportListArchive => 'Archive with XML and JSON (.tar.gz)';

  @override
  String exportListUnsupported(String service) {
    return '$service does not support list export';
  }

  @override
  String exportListLoading(String service) {
    return 'Loading your $service list…';
  }

  @override
  String get exportListEmpty => 'No list entries to export';

  @override
  String exportListDone(int count, String file) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exported $count entries as $file',
      one: 'Exported 1 entry as $file',
    );
    return '$_temp0';
  }

  @override
  String exportListFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String get downloadAutoDeleteAfter => 'Auto-delete after';

  @override
  String get downloadAutoDeleteAfterDesc =>
      'Which finished chapter or episode to delete, counting back from the one just finished';

  @override
  String get downloadAutoDeleteNow => 'Now';

  @override
  String get downloadAutoDeleteSecond => '2nd';

  @override
  String get downloadAutoDeleteThird => '3rd';

  @override
  String get downloadAutoDeleteFourth => '4th';

  @override
  String get downloadAhead => 'Download ahead';

  @override
  String get downloadAheadDesc =>
      'While the next chapter or episode is already downloaded, queue the ones after it';

  @override
  String get playerAutoClose => 'Auto-close when idle';

  @override
  String get playerAutoCloseDesc =>
      'Close the player after a while without any input';

  @override
  String get playerAutoCloseTimeout => 'Idle timeout';

  @override
  String playerAutoCloseValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get playerAutoClosed => 'Player closed after being idle';

  @override
  String get readerPageCurl => '3D page curl';

  @override
  String get readerPageCurlDesc =>
      'Turn pages with a curl animation in left-to-right and right-to-left modes';

  @override
  String get readerPageSound => 'Page turn sound';

  @override
  String get readerPageSoundDesc => 'Click and vibrate when the page changes';

  @override
  String get mediaNews => 'News';

  @override
  String mediaNewsTitle(String title) {
    return 'News · $title';
  }

  @override
  String get mediaNewsEmpty => 'No news found for this title';

  @override
  String get shelfRandom => 'Pick at random';

  @override
  String get copy => 'Copy';

  @override
  String get downloadErrorTitle => 'Download error';

  @override
  String get volumeBoost => 'Volume boost';

  @override
  String get shortcutReaderScrollDown => 'Scroll down';

  @override
  String get shortcutReaderScrollUp => 'Scroll up';

  @override
  String get shortcutReaderFirstPage => 'First page';

  @override
  String get shortcutReaderLastPage => 'Last page';

  @override
  String get cardSpacing => 'Card spacing';

  @override
  String get anilistNewRecommendations => 'New titles only in Recommended';

  @override
  String get anilistNewRecommendationsDesc =>
      'Hide titles already on your AniList from the recommended row';

  @override
  String get advancedScores => 'Advanced scores';

  @override
  String downloadSizeEstimate(String size) {
    return 'About $size';
  }
}
