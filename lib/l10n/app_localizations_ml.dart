// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appName => 'Dartotsu';

  @override
  String get appTagline =>
      'അനിമെയും മംഗയും ട്രാക്ക് ചെയ്യാൻ\nപുതിയ ബെസ്റ്റ് ആപ്പ്';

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
  String get loadMore => 'കൂടുതൽ കാണിക്കൂ';

  @override
  String get login => 'ലോഗിൻ';

  @override
  String get continueAsGuest => 'ഗസ്റ്റായി തുടരൂ';

  @override
  String get getStarted => 'തുടങ്ങാം';

  @override
  String get loginWithToken => 'ടോക്കൺ ഉപയോഗിച്ച് ലോഗിൻ';

  @override
  String get pasteTokenHint => 'നിന്റെ ആക്സസ് ടോക്കൺ പേസ്റ്റ് ചെയ്യൂ';

  @override
  String loginTo(String service) {
    return '$service-ലേക്ക് ലോഗിൻ ചെയ്യൂ';
  }

  @override
  String get settings => 'സെറ്റിംഗ്സ്';

  @override
  String get account => 'അക്കൗണ്ട്';

  @override
  String get about => 'ആപ്പിനെക്കുറിച്ച്';

  @override
  String get language => 'ഭാഷ';

  @override
  String get animationSpeed => 'ആനിമേഷനുകൾ';

  @override
  String get animationSpeedDesc =>
      'ആപ്പിലെ ട്രാൻസിഷനുകളുടെയും എൻട്രി ഇഫക്റ്റുകളുടെയും വേഗത';

  @override
  String get animationSpeedOff => 'ഓഫ്';

  @override
  String extension(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'എക്സ്റ്റൻഷനുകൾ',
      one: 'എക്സ്റ്റൻഷൻ',
    );
    return '$_temp0';
  }

  @override
  String get unknownSource => 'അറിയാത്ത സോഴ്സ്';

  @override
  String get install => 'ഇൻസ്റ്റാൾ';

  @override
  String get update => 'അപ്ഡേറ്റ്';

  @override
  String get uninstall => 'അൺഇൻസ്റ്റാൾ';

  @override
  String get updateInstallCancelled =>
      'ഇൻസ്റ്റാൾ റദ്ദാക്കി. ഇൻസ്റ്റാൾ ചെയ്ത ആപ്പുമായി ഒത്തുപോകുന്നില്ലെന്ന് Android പറഞ്ഞാൽ, സിഗ്നേച്ചർ വ്യത്യസ്തമാണ്: ആദ്യം ഇപ്പോഴത്തെ വേർഷൻ അൺഇൻസ്റ്റാൾ ചെയ്യൂ, എന്നിട്ട് അപ്ഡേറ്റ് ഇൻസ്റ്റാൾ ചെയ്യൂ';

  @override
  String updateInstallFailed(String error) {
    return 'അപ്ഡേറ്റ് ആയില്ല: $error';
  }

  @override
  String get appLock => 'ആപ്പ് ലോക്ക്';

  @override
  String get appLockDesc =>
      'ആപ്പ് തുറക്കുമ്പോഴോ കുറച്ചുനേരം കഴിഞ്ഞ് തിരികെ വരുമ്പോഴോ പാസ്‌കോഡ് ചോദിക്കും';

  @override
  String get appLockBiometric => 'ബയോമെട്രിക്സ് ഉപയോഗിച്ച് അൺലോക്ക് ചെയ്യുക';

  @override
  String get appLockBiometricDesc =>
      'പാസ്‌കോഡ് ടൈപ്പുചെയ്യുന്നതിന് പകരം നിങ്ങളുടെ വിരലടയാളമോ മുഖമോ ഉപയോഗിക്കുക';

  @override
  String get appLockBiometricReason => 'Dartotsu അൺലോക്ക് ചെയ്യുക';

  @override
  String get appLockDelay => 'നിഷ്‌ക്രിയമായിരിക്കുമ്പോൾ പൂട്ടുക';

  @override
  String get appLockDelayAlways => 'എപ്പോഴും';

  @override
  String get appLockDelayNever => 'ഒരിക്കലുമില്ല';

  @override
  String appLockDelayAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മിനിറ്റ്',
      one: '1 മിനിറ്റ്',
    );
    return 'ശേഷം $_temp0';
  }

  @override
  String get appLockUseBiometric => 'ബയോമെട്രിക്സ് ഉപയോഗിക്കുക';

  @override
  String get appLockUnlock => 'പാസ്‌കോഡ് നൽകൂ';

  @override
  String get appLockWrong => 'പാസ്‌കോഡ് തെറ്റാണ്';

  @override
  String appLockWait(String seconds) {
    return 'കുറേ തവണ ശ്രമിച്ചു, $seconds സെക്കൻഡ് കാത്തിരിക്കൂ';
  }

  @override
  String get appLockNew => 'ഒരു പാസ്‌കോഡ് തിരഞ്ഞെടുക്കൂ';

  @override
  String get appLockNewHint => '4 മുതൽ 8 അക്കങ്ങൾ';

  @override
  String get appLockConfirm => 'ഒരിക്കൽ കൂടി നൽകൂ';

  @override
  String get appLockMismatch => 'പാസ്‌കോഡുകൾ ചേരുന്നില്ല';

  @override
  String get appLockOn => 'പാസ്‌കോഡ് സെറ്റ് ചെയ്തു';

  @override
  String get appLockRemoveTitle => 'ലോക്ക് ഓഫ് ആക്കാൻ പാസ്‌കോഡ് നൽകൂ';

  @override
  String get installFailed => 'ഇൻസ്റ്റാൾ ചെയ്യാനായില്ല';

  @override
  String get updateFailed => 'അപ്ഡേറ്റ് ചെയ്യാനായില്ല';

  @override
  String extensionUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അപ്ഡേറ്റുകൾ ലഭ്യമാണ്',
      one: 'ഒരു അപ്ഡേറ്റ് ലഭ്യമാണ്',
    );
    return '$_temp0';
  }

  @override
  String get updateAll => 'എല്ലാം അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String extensionsUpdated(int done, int total) {
    return '$total വിപുലീകരണങ്ങളുടെ $done അപ്ഡേറ്റ് ചെയ്തു';
  }

  @override
  String get updateConflictTitle => 'അപ്ഡേറ്റ് ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല';

  @override
  String updateConflictBody(String names) {
    return 'നിലവിലുള്ള പതിപ്പിൽ $names ഇൻസ്റ്റാൾ ചെയ്യാൻ കഴിഞ്ഞില്ല. സാധാരണയായി ഇതിനർത്ഥം ഇൻസ്റ്റാൾ ചെയ്ത പകർപ്പ് വ്യത്യസ്തമായി ഒപ്പിട്ടിരിക്കുന്നു എന്നാണ്. ഇത് അൺഇൻസ്റ്റാൾ ചെയ്ത് പുതിയ പതിപ്പ് ഇൻസ്റ്റാൾ ചെയ്യണോ?';
  }

  @override
  String get updateConflictAction =>
      'അൺഇൻസ്റ്റാൾ ചെയ്ത് വീണ്ടും ഇൻസ്റ്റാൾ ചെയ്യുക';

  @override
  String get noSourceSettings => 'ഈ സോഴ്സിന് സെറ്റിംഗ്സ് ഒന്നുമില്ല';

  @override
  String get addPluginRepository => 'പ്ലഗിൻ റിപ്പോസിറ്ററി ചേർക്കൂ';

  @override
  String get pluginIndexUrlHint => 'പ്ലഗിൻ ഇൻഡക്സ് URL';

  @override
  String get addRepository => 'റിപ്പോസിറ്ററി ചേർക്കൂ';

  @override
  String get importRepositoryFile => 'ഒരു ഫയൽ ഇറക്കുമതി ചെയ്യുക';

  @override
  String get pluginRepoUpdated => 'പ്ലഗിൻ റിപ്പോസിറ്ററി അപ്ഡേറ്റ് ചെയ്തു';

  @override
  String get pluginRepoUpdateFailed =>
      'പ്ലഗിൻ റിപ്പോസിറ്ററി റിഫ്രഷ് ചെയ്യാനായില്ല';

  @override
  String get ok => 'ശരി';

  @override
  String get cancel => 'റദ്ദാക്കൂ';

  @override
  String get yes => 'അതെ';

  @override
  String get no => 'ഇല്ല';

  @override
  String get save => 'സേവ്';

  @override
  String get reset => 'റീസെറ്റ്';

  @override
  String get clear => 'ക്ലിയർ';

  @override
  String get test => 'ടെസ്റ്റ്';

  @override
  String get testing => 'ടെസ്റ്റ് ചെയ്യുന്നു…';

  @override
  String get resolving => 'റിസോൾവ് ചെയ്യുന്നു…';

  @override
  String get none => 'ഒന്നുമില്ല';

  @override
  String get selectMediaService => 'മീഡിയ സർവീസ് തിരഞ്ഞെടുക്കൂ';

  @override
  String get manageServices => 'മാധ്യമ സേവനങ്ങൾ';

  @override
  String get manageServicesDesc =>
      'സേവനങ്ങൾ പുനഃക്രമീകരിച്ച് പിക്കറിൽ കാണിക്കുന്നവ തിരഞ്ഞെടുക്കുക';

  @override
  String get manageServicesHint =>
      'പുനഃക്രമീകരിക്കാൻ വലിച്ചിടുക, നിങ്ങൾ ഉപയോഗിക്കാത്തവ സ്വിച്ച് ഓഫ് ചെയ്യുക';

  @override
  String get pickColor => 'ഒരു നിറം തിരഞ്ഞെടുക്കൂ';

  @override
  String get colorPickerCustom => 'കസ്റ്റം';

  @override
  String get colorPickerTransparent => 'ട്രാൻസ്പരന്റ്';

  @override
  String get ltr => 'ഇടത്തു നിന്ന് വലത്തേക്ക്';

  @override
  String get searchSettings => 'സെറ്റിംഗ്സ് തിരയൂ';

  @override
  String nothingMatches(String query) {
    return '\"$query\" ന് ഒന്നും ചേരുന്നില്ല';
  }

  @override
  String searchCategory(String category) {
    return '$category തിരയൂ';
  }

  @override
  String get settingsAppearance => 'രൂപഭാവം';

  @override
  String get settingsAppearanceDesc => 'തീം, നിറങ്ങൾ, ഗ്ലാസ് മോഡ്';

  @override
  String get settingsGeneral => 'പൊതുവായത്';

  @override
  String get settingsGeneralDesc => 'ഭാഷയും പെരുമാറ്റവും';

  @override
  String get settingsNetwork => 'നെറ്റ്‌വർക്ക്';

  @override
  String get settingsNetworkDesc => 'User agent, certificates, DNS and proxy';

  @override
  String get settingsAccountDesc => 'ട്രാക്കിംഗ് സർവീസും സൈൻ ഇനും';

  @override
  String get settingsUpdates => 'അപ്ഡേറ്റുകൾ';

  @override
  String get amoledBlack => 'AMOLED ബ്ലാക്ക്';

  @override
  String get amoledBlackDesc => 'ഡാർക്ക് മോഡിൽ തനി കറുപ്പ് പ്രതലങ്ങൾ';

  @override
  String get immersiveMode => 'Immersive mode';

  @override
  String get immersiveModeDesc =>
      'Hide the system bars across the app. Swipe from an edge to show them';

  @override
  String get glassMode => 'ഗ്ലാസ് മോഡ്';

  @override
  String get glassModeDesc => 'നിന്റെ ലൈബ്രറി ആർട്ടിന് മുകളിൽ മങ്ങിയ പ്രതലങ്ങൾ';

  @override
  String get shelfFrame => 'സെക്ഷനുകൾക്ക് ചുറ്റും ഫ്രെയിം';

  @override
  String get shelfFrameDesc =>
      'ഓരോ ഷെൽഫിനും പിന്നിൽ ഒരു കാർഡ് കാണിക്കൂ, അല്ലെങ്കിൽ വരികൾ നേരിട്ട് പേജിൽ വയ്ക്കൂ';

  @override
  String get settingsExtensionsDesc =>
      'സോഴ്സ് മാനേജർമാർ, റിപ്പോസിറ്ററികൾ, എക്സ്റ്റൻഷൻ ഓപ്ഷനുകൾ';

  @override
  String get settingsAddons => 'ആഡ്-ഓണുകൾ';

  @override
  String get customPath => 'കസ്റ്റം സ്റ്റോറേജ് പാത്ത്';

  @override
  String get stories => 'കഥകൾ';

  @override
  String get watchOrder => 'വാച്ച് ഓർഡർ';

  @override
  String get watchOrderOpenSite => 'chiaki.site-ൽ തുറക്കുക';

  @override
  String get watchOrderUnavailable =>
      'ഈ തലക്കെട്ടിന് വാച്ച് ഓർഡറൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get watchOrderOpenFailed => 'ആ തലക്കെട്ട് തുറക്കാൻ കഴിഞ്ഞില്ല';

  @override
  String get watchOrderCurrent => 'നിങ്ങൾ ഇവിടെയുണ്ട്';

  @override
  String get watchOrderCredit => 'chiaki.site വഴിയുള്ള ഓർഡറുകൾ കാണുക';

  @override
  String get customPathDesc =>
      'ആപ്പ് ഡാറ്റ സൂക്ഷിക്കുന്ന സ്ഥലം. റീസെറ്റ് ചെയ്യാൻ ലോങ് പ്രസ് ചെയ്യൂ';

  @override
  String get selectDirectory => 'ഡയറക്ടറി തിരഞ്ഞെടുക്കൂ';

  @override
  String get differentCacheManager => 'ബദൽ ഇമേജ് കാഷെ';

  @override
  String get differentCacheManagerDesc =>
      'ചിത്രങ്ങൾക്ക് വേറൊരു കാഷെ മാനേജർ ഉപയോഗിക്കൂ';

  @override
  String get settingsSync => 'സമന്വയ ക്രമീകരണങ്ങൾ';

  @override
  String get settingsSyncDesc =>
      'എല്ലാ ഉപകരണത്തിലും നിങ്ങളുടെ ക്രമീകരണങ്ങൾ ഒരേപോലെ നിലനിർത്തുക. അവ നിങ്ങളുടെ GitHub അക്കൗണ്ടിലെ ഒരു സ്വകാര്യ സംഗ്രഹത്തിൽ സംഭരിച്ചിരിക്കുന്നു';

  @override
  String get settingsSyncSwitch => 'മാറ്റത്തിൽ സമന്വയിപ്പിക്കുക';

  @override
  String get settingsSyncModeGithub => 'GitHub';

  @override
  String get settingsSyncSignIn => 'GitHub ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get settingsSyncToken => 'ഒരു വ്യക്തിഗത ആക്സസ് ടോക്കൺ ഉപയോഗിക്കുക';

  @override
  String get settingsSyncTokenDesc =>
      'github.com/settings/tokens എന്നതിൽ ഗസ്റ്റ് അനുമതിയോടെ മാത്രം ഒന്ന് സൃഷ്‌ടിക്കുക';

  @override
  String get settingsSyncTokenField => 'ടോക്കൺ';

  @override
  String settingsSyncSignedIn(Object user) {
    return '$user ആയി സൈൻ ഇൻ ചെയ്‌തു';
  }

  @override
  String get settingsSyncSignOut => 'സൈൻ ഔട്ട് ചെയ്യുക';

  @override
  String get settingsSyncSignInFailed =>
      'GitHub-ലേക്ക് സൈൻ ഇൻ ചെയ്യാൻ കഴിഞ്ഞില്ല';

  @override
  String get dcSampleWatching => 'നിരീക്ഷിക്കുന്നു';

  @override
  String get dcSampleReading => 'വായന';

  @override
  String get dcSampleBrowsing => 'ബ്രൗസിംഗ്';

  @override
  String get dcSampleLive => 'ഇപ്പോൾ തന്നെ';

  @override
  String get dcLiveNothing =>
      'ഇപ്പോൾ ഒന്നും കാണിക്കുന്നില്ല. ഒരു ശീർഷകം തുറക്കുക, ഒരു എപ്പിസോഡ് അല്ലെങ്കിൽ ഒരു ചാപ്റ്റർ ആരംഭിക്കുക, അത് ഇവിടെ ദൃശ്യമാകും.';

  @override
  String get dcMemberList => 'അംഗ പട്ടികയിൽ';

  @override
  String get dcSignOut => 'സൈൻ ഔട്ട് ചെയ്യുക';

  @override
  String get dcConnect => 'ഡിസ്കോർഡ് ബന്ധിപ്പിക്കുക';

  @override
  String get dcConnectDesc =>
      'Discord-ൻ്റെ അംഗീകൃത പേജ് തുറക്കുകയും അംഗീകൃത ആപ്പുകൾക്ക് കീഴിൽ Dartotsu ചേർക്കുകയും ചെയ്യുന്നു. നിങ്ങളുടെ സാന്നിധ്യം അപ്ഡേറ്റ് ചെയ്യാൻ Discord ആവശ്യപ്പെടുന്നു. ഒരു പുതുക്കൽ ടോക്കൺ മാത്രമേ സംരക്ഷിക്കപ്പെട്ടിട്ടുള്ളൂ, നിങ്ങളുടെ അക്കൗണ്ട് ടോക്കണല്ല.';

  @override
  String get dcConnectFailed => 'ഡിസ്കോർഡ് ബന്ധിപ്പിക്കാൻ കഴിഞ്ഞില്ല';

  @override
  String get dcConnectedSnack => 'വൈരുദ്ധ്യം ബന്ധിപ്പിച്ചു';

  @override
  String get dcDisconnect => 'വിച്ഛേദിക്കുക';

  @override
  String get dcDisconnectedSnack => 'വൈരുദ്ധ്യം വിച്ഛേദിച്ചു';

  @override
  String get dcUseToken => 'പകരം ഒരു ടോക്കൺ ഉപയോഗിക്കുക';

  @override
  String get dcRouteDesktop => 'ഡിസ്കോർഡ് ഡെസ്ക്ടോപ്പ് ആപ്പ് വഴി';

  @override
  String get dcRouteHeadless => 'നിങ്ങളുടെ അക്കൗണ്ട് വഴി';

  @override
  String get dcRouteGateway => 'നിങ്ങളുടെ അക്കൗണ്ട് വഴി, ലൈവ്';

  @override
  String get dcRouteLinked => 'ബന്ധിപ്പിച്ച ആപ്പ്';

  @override
  String get dcRouteNone => 'ബന്ധിപ്പിച്ചിട്ടില്ല';

  @override
  String get dcStatusNeedsToken =>
      'ഒരു ഡിസ്കോർഡ് ടോക്കൺ ആവശ്യമാണ്. ആപ്പ് കണക്റ്റ് ചെയ്യുന്നത് നിങ്ങളുടെ ഓൺലൈൻ സ്റ്റാറ്റസ് സജ്ജീകരിക്കില്ല.';

  @override
  String get dcAccountOnly => 'ഒരു സൈൻ ഇൻ അക്കൗണ്ട് ആവശ്യമാണ്';

  @override
  String get dcStatusSection => 'നില';

  @override
  String get dcControlStatus => 'എൻ്റെ നില നിയന്ത്രിക്കുക';

  @override
  String get dcControlStatusDesc =>
      'Rich Presence ഓണായിരിക്കുമ്പോൾ Discord-ലേക്ക് ഒരു തത്സമയ കണക്ഷൻ നിലനിർത്തുന്നു, അതിനാൽ Dartotsu-വിന് നിങ്ങളുടെ സ്റ്റാറ്റസ് സജ്ജീകരിക്കാനാകും.';

  @override
  String get dcStatusOnline => 'ഓൺലൈൻ';

  @override
  String get dcStatusIdle => 'നിഷ്ക്രിയ';

  @override
  String get dcStatusDnd => 'ശല്യപ്പെടുത്തരുത്';

  @override
  String get dcStatusInvisible => 'അദൃശ്യ';

  @override
  String get dcCustomStatus => 'ഇഷ്‌ടാനുസൃത നില';

  @override
  String get dcCustomStatusHint => 'നിങ്ങൾ എന്താണ് ചെയ്യുന്നത്?';

  @override
  String get dcActivitySection => 'പ്രവർത്തനം';

  @override
  String get dcShowWatching => 'കാണുമ്പോൾ കാണിക്കുക';

  @override
  String get dcShowReading => 'വായിക്കുമ്പോൾ കാണിക്കുക';

  @override
  String get dcListening => 'കേൾക്കുന്നു';

  @override
  String get dcCompeting => 'മത്സരിക്കുന്നു';

  @override
  String get dcActivityName => 'പ്രവർത്തനത്തിൻ്റെ പേര്';

  @override
  String get dcNameApp => 'Dartotsu';

  @override
  String get dcNameTitle => 'തലക്കെട്ട്';

  @override
  String get dcNameCustom => 'കസ്റ്റം';

  @override
  String get dcCustomNameHint => '\"കാണുന്നതിന്\" ശേഷം കാണിച്ചിരിക്കുന്ന പേര്';

  @override
  String get dcStatusText => 'സ്റ്റാറ്റസ് ടെക്സ്റ്റ്';

  @override
  String get dcStatusTextDesc =>
      'അംഗങ്ങളുടെ പട്ടിക നിങ്ങളുടെ പേരിന് അടുത്തായി കാണിക്കുന്നത്';

  @override
  String get dcDisplayName => 'പേര്';

  @override
  String get dcDisplayState => 'സംസ്ഥാനം';

  @override
  String get dcDisplayDetails => 'വിശദാംശങ്ങൾ';

  @override
  String get dcTextSection => 'വാചകം';

  @override
  String get dcDetails => 'മുകളിലെ വരി';

  @override
  String get dcState => 'താഴത്തെ വരി';

  @override
  String get dcTemplateHint => 'ശൂന്യമായത് സ്ഥിരസ്ഥിതി ഉപയോഗിക്കുന്നു';

  @override
  String get dcVariables => 'ഒരു മൂല്യം ചേർക്കാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String get dcImagesSection => 'ചിത്രങ്ങൾ';

  @override
  String get dcLargeImage => 'വലിയ ചിത്രം';

  @override
  String get dcLargeAuto => 'ഓട്ടോ';

  @override
  String get dcLargeCover => 'മൂടുക';

  @override
  String get dcLargeLogo => 'ലോഗോ';

  @override
  String get dcSmallImage => 'ചെറിയ ചിത്രം';

  @override
  String get dcSmallAuto => 'ലോഗോ';

  @override
  String get dcSmallNone => 'ഒന്നുമില്ല';

  @override
  String get dcTimerStyle => 'ടൈമർ ശൈലി';

  @override
  String get dcTimerAuto => 'ഓട്ടോ';

  @override
  String get dcTimerElapsed => 'കാലഹരണപ്പെട്ടു';

  @override
  String get dcTimerRemaining => 'ശേഷിക്കുന്നത്';

  @override
  String get dcButtonsSection => 'ബട്ടണുകൾ';

  @override
  String get dcButtonMedia => 'ശീർഷകത്തിലേക്കുള്ള ലിങ്ക്';

  @override
  String get dcButtonApp => 'Dartotsu ലേക്കുള്ള ലിങ്ക്';

  @override
  String get dcButtonCustom => 'ഇഷ്ടാനുസൃത ബട്ടൺ';

  @override
  String get dcButtonLabel => 'ലേബൽ';

  @override
  String get dcButtonUrl => 'ലിങ്ക്';

  @override
  String get dcPrivacySection => 'സ്വകാര്യത';

  @override
  String get dcPrivateText => 'സ്വകാര്യ വാചകം';

  @override
  String get dcPrivateHint => 'എന്തോ സ്വകാര്യം';

  @override
  String get dcTokenWarning =>
      'സൈൻ ഇൻ ചെയ്യുന്നത് നിങ്ങളുടെ അക്കൗണ്ട് ടോക്കൺ ഉപയോഗിക്കുന്നു. ഡിസ്കോർഡിൻ്റെ നിയമങ്ങൾ ഇത് നിരുത്സാഹപ്പെടുത്തുന്നു, അതിനാൽ നിങ്ങളുടെ സ്വന്തം ഉത്തരവാദിത്തത്തിൽ ഇത് ഉപയോഗിക്കുക.';

  @override
  String get dcConnected => 'ബന്ധിപ്പിച്ചു';

  @override
  String get dcConnection => 'കണക്ഷൻ';

  @override
  String get dcMethodDesktop => 'ഡിസ്കോർഡ് ഡെസ്ക്ടോപ്പ് ആപ്പ്';

  @override
  String get dcMethodDesktopDesc =>
      'മറ്റൊന്നും ബന്ധിപ്പിച്ചിട്ടില്ലാത്തപ്പോൾ സ്വയമേവ ഉപയോഗിക്കുന്നു. ഈ കമ്പ്യൂട്ടറിൽ ഡിസ്‌കോർഡ് തുറന്നിരിക്കണം.';

  @override
  String get dcMethodToken => 'അക്കൗണ്ട് ടോക്കൺ';

  @override
  String get dcInUse => 'ഉപയോഗത്തിലുണ്ട്';

  @override
  String get dcRecommended => 'ശുപാർശ ചെയ്തത്';

  @override
  String dcSignedInAs(String name) {
    return '$name ആയി സൈൻ ഇൻ ചെയ്‌തു';
  }

  @override
  String get settingsSyncOn => 'ഓൺ';

  @override
  String get settingsSyncCustom => 'കസ്റ്റം';

  @override
  String get settingsSyncChangedHeader => 'ക്രമീകരണങ്ങൾ മാറ്റി';

  @override
  String get settingsSyncNoneChanged =>
      'നിങ്ങൾ ഇതുവരെ ഇവയൊന്നും മാറ്റിയിട്ടില്ല, അതിനാൽ സമന്വയിപ്പിക്കാൻ ഒന്നുമില്ല.';

  @override
  String get settingsSyncChangedOnly =>
      'നിങ്ങൾ മാറ്റിയ ക്രമീകരണങ്ങൾ മാത്രമേ സംഭരിച്ചിട്ടുള്ളൂ. മറ്റെല്ലാം എല്ലാ ഉപകരണത്തിലും അതിൻ്റെ ഡിഫോൾട്ട് ഉപയോഗിക്കുന്നു. സെർവറിൽ ഇതിനകം ഉള്ളത് ക്ലൗഡ് ഐക്കൺ കാണിക്കുന്നു.';

  @override
  String get settingsSyncOffCategory =>
      'സമന്വയിപ്പിക്കുന്നില്ല. ഇവ ഈ ഉപകരണത്തിൽ നിലനിൽക്കുകയും സെർവർ പകർപ്പ് അതേപടി നിലനിൽക്കുകയും ചെയ്യും.';

  @override
  String get settingsSyncPartsNote =>
      'ഓരോ ഉപകരണത്തിനും. ഓരോ ഉപകരണത്തിൻ്റെയും സ്വന്തം മൂല്യം ഓഫായി നിലനിർത്തുന്നു, അതിനാൽ ഫോണിനും ടിവിക്കും വ്യത്യാസമുണ്ടാകാം.';

  @override
  String get settingsSyncPartSubtitles => 'സബ്‌ടൈറ്റിൽ വലുപ്പവും നിറങ്ങളും';

  @override
  String get settingsSyncPartSubtitlesDesc => 'വലിപ്പം, ഭാരം, നിറങ്ങൾ, സ്ഥാനം';

  @override
  String get settingsSyncPartPictureColors => 'ചിത്രത്തിൻ്റെ നിറങ്ങൾ';

  @override
  String get settingsSyncPartPictureColorsDesc =>
      'തെളിച്ചം, ദൃശ്യതീവ്രത, സാച്ചുറേഷൻ, ഗാമ, ഹ്യൂ, എച്ച്ഡിആർ';

  @override
  String get settingsSyncPartPalette => 'തീം നിറങ്ങൾ';

  @override
  String get settingsSyncPartPaletteDesc => 'തീം, ആക്സൻ്റ് നിറം, OLED കറുപ്പ്';

  @override
  String get settingsSyncCatOther => 'കാണുക, വായിക്കുക, സേവനങ്ങൾ';

  @override
  String get settingsSyncTitles => 'പുരോഗതിയും ശീർഷകങ്ങളും കാണുക';

  @override
  String settingsSyncTitlesCount(Object records, Object resume) {
    return 'സെർവറിലെ $records ശീർഷകങ്ങളും $resume റെസ്യൂമെ എൻട്രികളും';
  }

  @override
  String get settingsSyncTitlesNone => 'ഇതുവരെ ഒന്നും അപ്‌ലോഡ് ചെയ്‌തിട്ടില്ല';

  @override
  String get settingsSyncTitlesNote =>
      'പൊസിഷനുകൾ, റെസ്യൂമെ ഷെൽഫ്, നിങ്ങളുടെ പ്രാദേശിക ലിസ്റ്റുകൾ, ബുക്ക്‌മാർക്കുകൾ, ഹൈലൈറ്റുകൾ, ഓരോ ശീർഷക ഓപ്ഷനുകൾ എന്നിവയും കാണുകയും വായിക്കുകയും ചെയ്യുക. ഉറവിട പൊരുത്തങ്ങളും സ്ട്രീമുകളും ഓരോ ഉപകരണത്തിലും നിലനിൽക്കും കാരണം അവ നിങ്ങളുടെ വിപുലീകരണങ്ങളെ ആശ്രയിച്ചിരിക്കുന്നു. ഓരോ 45 സെക്കൻഡിലും ശീർഷകങ്ങൾ അപ്‌ലോഡ് ചെയ്യുന്നു.';

  @override
  String get settingsSyncConnect => 'ബന്ധിപ്പിച്ചിട്ടില്ല';

  @override
  String get settingsSyncConnectDesc =>
      'എല്ലാ ഉപകരണത്തിലും നിങ്ങളുടെ ക്രമീകരണങ്ങൾ ഒരേപോലെ നിലനിർത്താൻ GitHub ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get settingsSyncFailedTitle => 'സമന്വയം പരാജയപ്പെട്ടു';

  @override
  String get settingsSyncPaused => 'താൽക്കാലികമായി നിർത്തി';

  @override
  String get settingsSyncPausedDesc =>
      'ഇത് ഓഫായിരിക്കുമ്പോൾ ഒന്നും അപ്‌ലോഡ് ചെയ്യുകയോ ഡൗൺലോഡ് ചെയ്യുകയോ ചെയ്യുന്നില്ല.';

  @override
  String get settingsSyncUpToDate => 'കാലികമായത്';

  @override
  String get settingsSyncRetry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get settingsSyncAccount => 'GitHub അക്കൗണ്ട്';

  @override
  String get settingsSyncAccountDesc =>
      'നിങ്ങളുടെ ഡാറ്റ നിങ്ങളുടെ സ്വന്തം അക്കൗണ്ടിലെ ഒരു സ്വകാര്യ സാരാംശത്തിലേക്ക് പോകുന്നു.';

  @override
  String get settingsSyncWaiting =>
      'GitHub-ൽ നിങ്ങൾ അംഗീകരിക്കുന്നതിനായി കാത്തിരിക്കുന്നു';

  @override
  String get settingsSyncCopyCode => 'അത് പകർത്താൻ കോഡ് ടാപ്പ് ചെയ്യുക';

  @override
  String get settingsSyncCancel => 'റദ്ദാക്കുക';

  @override
  String get settingsSyncStatSettings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get settingsSyncStatTitles => 'ശീർഷകങ്ങൾ';

  @override
  String get settingsSyncStatShelf => 'പുനരാരംഭിക്കുക';

  @override
  String settingsSyncUploaded(Object time, Object device) {
    return '$device ൽ നിന്ന് $time അപ്‌ലോഡ് ചെയ്‌തു';
  }

  @override
  String settingsSyncChanged(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മാറ്റി',
      one: '1 മാറ്റി',
      zero: 'ഇതുവരെ ഒന്നും മാറിയിട്ടില്ല',
    );
    return '$_temp0';
  }

  @override
  String get settingsSyncSecrets => 'അക്കൗണ്ടുകളും പാസ്‌വേഡുകളും';

  @override
  String get settingsSyncSecretsDesc =>
      'നിങ്ങളുടെ സൈൻ-ഇന്നുകൾ (AniList, MAL, Kitsu, Simkl, MangaBaka, MangaUpdates), API കീകൾ, നിങ്ങളുടെ ഉപകരണങ്ങൾക്കിടയിൽ ആപ്പ് ലോക്ക് എന്നിവ സമന്വയിപ്പിക്കുക. നിങ്ങളുടെ ഉപകരണങ്ങളിൽ നിലനിൽക്കുന്ന ഒരു പാസ്‌ഫ്രെയ്‌സ് ഉപയോഗിച്ച് അവ എൻക്രിപ്റ്റ് ചെയ്‌തിരിക്കുന്നു, അതിനാൽ GitHub ഒരിക്കലും അവ കാണില്ല.';

  @override
  String get settingsSyncSecretsOn =>
      'അക്കൗണ്ടുകൾ സമന്വയിപ്പിക്കുകയും എൻക്രിപ്റ്റ് ചെയ്യുകയും ചെയ്യുന്നു';

  @override
  String get settingsSyncSecretsOnDesc =>
      'ഒരു ഉപകരണത്തിൽ നിന്ന് സൈൻ ഔട്ട് ചെയ്യുന്നത് മറ്റുള്ളവയിൽ നിന്ന് നിങ്ങളെ സൈൻ ഔട്ട് ചെയ്യില്ല.';

  @override
  String get settingsSyncSecretsBroken =>
      'പാസ്‌ഫ്രെയ്‌സ് ഇനി സെർവറിലുള്ളതുമായി പൊരുത്തപ്പെടുന്നില്ല. അക്കൗണ്ടുകൾ സമന്വയിപ്പിക്കുന്നത് തുടരാൻ ഇത് വീണ്ടും നൽകുക.';

  @override
  String get settingsSyncPassphraseSet => 'ഒരു പാസ്‌ഫ്രെയ്‌സ് സജ്ജമാക്കുക';

  @override
  String get settingsSyncPassphraseEnter => 'നിങ്ങളുടെ പാസ്‌ഫ്രെയ്‌സ് നൽകുക';

  @override
  String get settingsSyncPassphraseField => 'പാസ്ഫ്രെയ്സ്';

  @override
  String get settingsSyncPassphraseConfirm => 'പാസ്ഫ്രെയ്സ് ആവർത്തിക്കുക';

  @override
  String get settingsSyncPassphraseNew =>
      'കുറഞ്ഞത് 6 പ്രതീകങ്ങളുള്ള ഒരു പാസ്‌ഫ്രെയ്‌സ് തിരഞ്ഞെടുക്കുക. ഇത് നിങ്ങളുടെ ഉപകരണങ്ങളല്ലാതെ എവിടെയും സംഭരിച്ചിട്ടില്ല, വീണ്ടെടുക്കാൻ കഴിയില്ല. നിങ്ങൾ അത് മറന്നാൽ, സെർവർ പകർപ്പ് ഇല്ലാതാക്കി വീണ്ടും ആരംഭിക്കുക.';

  @override
  String get settingsSyncPassphraseExisting =>
      'നിങ്ങളുടെ മറ്റൊരു ഉപകരണത്തിൽ നിങ്ങൾ തിരഞ്ഞെടുത്ത പാസ്‌ഫ്രെയ്‌സ് നൽകുക. ഈ ഉപകരണത്തിലെ അക്കൗണ്ടുകൾ സമന്വയിപ്പിച്ചവ ഉപയോഗിച്ച് മാറ്റിസ്ഥാപിക്കും.';

  @override
  String get settingsSyncPassphraseWrong => 'തെറ്റായ പാസ്ഫ്രെയ്സ്';

  @override
  String get settingsSyncPassphraseMismatch =>
      'പാസ്‌ഫ്രെയ്‌സുകൾ പൊരുത്തപ്പെടുന്നില്ല';

  @override
  String get settingsSyncPassphraseShort =>
      'കുറഞ്ഞത് 6 പ്രതീകങ്ങളെങ്കിലും ഉപയോഗിക്കുക';

  @override
  String get settingsSyncSecretsStop =>
      'അക്കൗണ്ടുകൾ സമന്വയിപ്പിക്കുന്നത് നിർത്തുക';

  @override
  String get settingsSyncSecretsDelete => 'GitHub-ൽ നിന്ന് ഇല്ലാതാക്കുക';

  @override
  String get settingsSyncSecretsDeleteMessage =>
      'ഇത് നിങ്ങളുടെ സാരാംശത്തിൽ നിന്ന് എൻക്രിപ്റ്റ് ചെയ്ത അക്കൗണ്ട് ഫയൽ നീക്കം ചെയ്യുന്നു. മറ്റ് ഉപകരണങ്ങൾ അവരുടെ സൈൻ-ഇന്നുകൾ സൂക്ഷിക്കുകയും ഒരു പുതിയ പാസ്ഫ്രെയ്സ് സജ്ജീകരിക്കുകയും ചെയ്യാം.';

  @override
  String get settingsSyncWhat => 'എന്താണ് സമന്വയിപ്പിക്കേണ്ടത്';

  @override
  String get settingsSyncServerEmpty => 'ഇതുവരെ ഒന്നും അപ്‌ലോഡ് ചെയ്‌തിട്ടില്ല';

  @override
  String get settingsSyncThisDevice => 'ഈ ഉപകരണം';

  @override
  String settingsSyncCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'സെർവറിലെ $count ക്രമീകരണങ്ങൾ',
      one: 'സെർവറിൽ 1 ക്രമീകരണം',
      zero: 'സെർവറിൽ ഒന്നുമില്ല',
    );
    return '$_temp0';
  }

  @override
  String get settingsSyncNow => 'ഇപ്പോൾ സമന്വയിപ്പിക്കുക';

  @override
  String get settingsSyncRunning => 'സമന്വയിപ്പിക്കുന്നു...';

  @override
  String get settingsSyncNever => 'ഇതുവരെ സമന്വയിപ്പിച്ചിട്ടില്ല';

  @override
  String settingsSyncLast(Object time) {
    return 'അവസാനം സമന്വയിപ്പിച്ചത് $time';
  }

  @override
  String get settingsSyncScope =>
      'എല്ലായിടത്തും ഒരേപോലെ പ്രവർത്തിക്കുന്ന ക്രമീകരണങ്ങൾ മാത്രം സമന്വയിപ്പിക്കപ്പെടുന്നു. അക്കൗണ്ടുകൾ, ടോക്കണുകൾ, ഫോൾഡറുകൾ, വിപുലീകരണങ്ങൾ, അറിയിപ്പുകൾ, ഡിസ്‌കോർഡ്, അപ്‌ഡേറ്റുകൾ, വിൻഡോ വലുപ്പം എന്നിവ ഓരോ ഉപകരണത്തിലും നിലനിൽക്കും.';

  @override
  String get backupAndRestore => 'ബാക്കപ്പും റീസ്റ്റോറും';

  @override
  String get backupAndRestoreDesc =>
      'നിന്റെ പ്രിഫറൻസുകൾ സേവ് ചെയ്യൂ അല്ലെങ്കിൽ ലോഡ് ചെയ്യൂ';

  @override
  String get backup => 'ബാക്കപ്പ്';

  @override
  String get restore => 'റീസ്റ്റോർ';

  @override
  String get loadExtensionsIcon => 'എക്സ്റ്റൻഷൻ ഐക്കണുകൾ ലോഡ് ചെയ്യൂ';

  @override
  String get autoUpdateRuntimes => 'വിപുലീകരണ റൺടൈം സ്വയമേവ അപ്ഡേറ്റ് ചെയ്യുക';

  @override
  String get autoUpdateRuntimesDesc =>
      'പശ്ചാത്തലത്തിൽ പുതിയ Aniyomi, CloudStream, മറ്റ് റൺടൈം പതിപ്പുകൾ എന്നിവ ഡൗൺലോഡ് ചെയ്യുക. ഓഫാണ്, പകരം മാനേജറിന് അടുത്തായി ഒരു അപ്‌ഡേറ്റ് ഐക്കൺ ദൃശ്യമാകുന്നു.';

  @override
  String get loadExtensionsIconDesc =>
      'എക്സ്റ്റൻഷൻ ലിസ്റ്റുകളിൽ സോഴ്സ് ഐക്കണുകൾ കാണിക്കൂ';

  @override
  String get sectionStorage => 'സ്റ്റോറേജ്';

  @override
  String get sectionManagers => 'മാനേജർമാർ';

  @override
  String get sectionOptions => 'ഓപ്ഷനുകൾ';

  @override
  String get backupTabBackup => 'ബാക്കപ്പ് എടുക്കൂ';

  @override
  String get backupTabRestore => 'റീസ്റ്റോർ';

  @override
  String backupSummary(Object keys, Object categories) {
    return '$categories വിഭാഗങ്ങളിലായി $keys സെറ്റിംഗ്സ്';
  }

  @override
  String backupLastBackup(Object time) {
    return 'അവസാന ബാക്കപ്പ് $time';
  }

  @override
  String get backupNever => 'ഇതുവരെ ബാക്കപ്പ് ഇല്ല';

  @override
  String get backupSelectAll => 'എല്ലാം തിരഞ്ഞെടുക്കൂ';

  @override
  String get backupClearAll => 'ക്ലിയർ';

  @override
  String backupKeys(Object count) {
    return '$count സെറ്റിംഗ്സ്';
  }

  @override
  String get backupPasswordRequired =>
      'പാസ്‌വേഡ് (അക്കൗണ്ട് ഡാറ്റയ്ക്ക് ആവശ്യമാണ്)';

  @override
  String get backupProtectedNeedsPassword =>
      'അക്കൗണ്ട് ഡാറ്റ ബാക്കപ്പ് ചെയ്യുന്നതിന് ഒരു പാസ്‌വേഡ് സജ്ജീകരിക്കുക, അല്ലെങ്കിൽ അത് അൺടിക്ക് ചെയ്യുക';

  @override
  String get backupProtectedSkipped =>
      'ഈ ബാക്കപ്പിന് പാസ്‌വേഡ് ഇല്ല, അതിനാൽ അതിൻ്റെ അക്കൗണ്ട് ഡാറ്റ ഒഴിവാക്കി';

  @override
  String get backupPassword => 'പാസ്‌വേഡ് (ഓപ്ഷണൽ)';

  @override
  String get backupPasswordHint => 'ഡിഫോൾട്ട് ഉപയോഗിക്കാൻ ഒഴിച്ചിടൂ';

  @override
  String get backupSensitive =>
      'ലോഗിൻ ടോക്കണുകൾ ഉൾപ്പെടുന്നു. ഈ ഫയൽ സ്വകാര്യമായി സൂക്ഷിക്കൂ';

  @override
  String get backupCreate => 'ബാക്കപ്പ് ഉണ്ടാക്കൂ';

  @override
  String backupSaved(Object name) {
    return 'ബാക്കപ്പ് $name ആയി സേവ് ചെയ്തു';
  }

  @override
  String backupFailed(Object error) {
    return 'ബാക്കപ്പ് പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get backupPickFile => 'ഒരു ബാക്കപ്പ് ഫയൽ തിരഞ്ഞെടുക്കൂ';

  @override
  String get backupPickFileDesc => 'Dartotsu ഉണ്ടാക്കിയ ഒരു .json ഫയൽ എടുക്കൂ';

  @override
  String get backupChooseAnother => 'വേറൊരു ഫയൽ തിരഞ്ഞെടുക്കൂ';

  @override
  String get backupCreatedAt => 'ഉണ്ടാക്കിയത്';

  @override
  String get backupAppVersion => 'ആപ്പ് വേർഷൻ';

  @override
  String get backupDevice => 'ഉപകരണം';

  @override
  String get backupAccounts => 'അക്കൗണ്ടുകൾ';

  @override
  String get backupSize => 'വലുപ്പം';

  @override
  String get backupEncrypted => 'പാസ്‌വേഡ് സംരക്ഷിതം';

  @override
  String get backupUnlock => 'അൺലോക്ക്';

  @override
  String get backupWrongPassword =>
      'ഈ ഫയൽ വായിക്കാനായില്ല. പാസ്‌വേഡ് ഒന്നുകൂടി നോക്കൂ';

  @override
  String get backupRestoreSelected => 'തിരഞ്ഞെടുത്തത് റീസ്റ്റോർ ചെയ്യൂ';

  @override
  String backupRestoreConfirm(Object count) {
    return '$count സെറ്റിംഗ്സ് റീസ്റ്റോർ ചെയ്യണോ? ഈ വിഭാഗങ്ങളിലെ നിലവിലെ മൂല്യങ്ങൾ മാറ്റിയെഴുതപ്പെടും.';
  }

  @override
  String get backupRestored =>
      'റീസ്റ്റോർ ചെയ്തു. എല്ലാം ബാധകമാകാൻ ആപ്പ് റീസ്റ്റാർട്ട് ചെയ്യൂ';

  @override
  String backupRestoreFailed(Object error) {
    return 'റീസ്റ്റോർ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get backupSelectOne => 'കുറഞ്ഞത് ഒരു വിഭാഗമെങ്കിലും തിരഞ്ഞെടുക്കൂ';

  @override
  String get backupCatTheme => 'രൂപഭാവം';

  @override
  String get backupCatThemeDesc =>
      'തീം, നിറങ്ങൾ, ഗ്ലാസ്, ഫോണ്ടുകൾ, കാർഡ് സ്റ്റൈൽ';

  @override
  String get backupCatCommon => 'പൊതുവായത്';

  @override
  String get backupCatCommonDesc =>
      'ഭാഷ, സ്റ്റോറേജ്, നെറ്റ്‌വർക്ക്, എക്സ്റ്റൻഷൻ ഓപ്ഷനുകൾ';

  @override
  String get backupCatPlayer => 'പ്ലെയർ';

  @override
  String get backupCatPlayerDesc => 'പ്ലെയർ പ്രിഫറൻസുകൾ';

  @override
  String get backupCatReader => 'റീഡർ';

  @override
  String get backupCatReaderDesc => 'റീഡർ പ്രിഫറൻസുകൾ';

  @override
  String get backupCatProtected => 'അക്കൗണ്ടുകൾ';

  @override
  String get backupCatProtectedDesc => 'ലോഗിൻ ടോക്കണുകളും സൈൻ ഇൻ ഡാറ്റയും';

  @override
  String get backupCatOther => 'സർവീസുകളും ഫീഡുകളും';

  @override
  String get backupCatOtherDesc =>
      'ഫീഡ് ലേഔട്ടുകൾ, ലിസ്റ്റുകൾ, സർവീസ് ഓപ്ഷനുകൾ';

  @override
  String get logFile => 'ലോഗ് ഫയൽ';

  @override
  String get logFileDesc =>
      'ആപ്പ് ലോഗ് ഷെയർ ചെയ്യൂ, അല്ലെങ്കിൽ Linux-ൽ അതിന്റെ പാത്ത് കോപ്പി ചെയ്യൂ';

  @override
  String get logDelete => 'ലോഗ് ഫയലുകൾ ഇല്ലാതാക്കുക';

  @override
  String get logDeleteDesc =>
      'ഇടം സൃഷ്‌ടിക്കാൻ സംരക്ഷിച്ച ആപ്പ് ലോഗുകൾ മായ്‌ക്കുക';

  @override
  String logDeleted(String size) {
    return '$size ലോഗുകൾ ഇല്ലാതാക്കി';
  }

  @override
  String get missingSequel => 'തുടർച്ച കാണുന്നില്ല';

  @override
  String get rising => 'ഉയരുന്നു';

  @override
  String get stacks => 'സ്റ്റാക്കുകൾ';

  @override
  String get stacksAll => 'എല്ലാം';

  @override
  String get stacksFeatured => 'ഫീച്ചർ ചെയ്തു';

  @override
  String get stacksMine => 'നിങ്ങളുടെ';

  @override
  String get stacksSaved => 'സംരക്ഷിച്ചു';

  @override
  String get stacksFollowing => 'പിന്തുടരുന്നു';

  @override
  String get stacksEmpty => 'ഇവിടെ ഇതുവരെ സ്റ്റാക്കുകളൊന്നുമില്ല';

  @override
  String get stacksSignIn =>
      'നിങ്ങളുടെ സ്റ്റാക്കുകൾ കാണാൻ MangaBaka-ലേക്ക് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get stacksScopeNeeded =>
      'നിങ്ങളുടെ സ്റ്റാക്കുകൾക്ക് പുതിയ അനുമതി ആവശ്യമാണ്. ഇത് അനുവദിക്കുന്നതിന് MangaBaka-ലേക്ക് വീണ്ടും സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get stacksSignInAgain => 'വീണ്ടും സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get stacksCouldntLoad => 'സ്റ്റാക്കുകൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String stackSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സീരീസ്',
      one: '1 പരമ്പര',
    );
    return '$_temp0';
  }

  @override
  String stackSavesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സംരക്ഷിക്കുന്നു',
      one: '1 സംരക്ഷിക്കുക',
    );
    return '$_temp0';
  }

  @override
  String stackBy(String name) {
    return '$name മുഖേന';
  }

  @override
  String get stackSpoilers => 'സ്പോയിലറുകൾ';

  @override
  String get stackEmptyEntries => 'ഈ സ്റ്റാക്ക് ശൂന്യമാണ്';

  @override
  String get stackSave => 'സ്റ്റാക്ക് സംരക്ഷിക്കുക';

  @override
  String get stackUnsave => 'സംരക്ഷിച്ചതിൽ നിന്ന് നീക്കം ചെയ്യുക';

  @override
  String get stackSavedToast => 'നിങ്ങളുടെ സ്റ്റാക്കുകളിൽ സംരക്ഷിച്ചു';

  @override
  String get stackRemovedToast =>
      'നിങ്ങളുടെ സംരക്ഷിച്ച സ്റ്റാക്കുകളിൽ നിന്ന് നീക്കം ചെയ്‌തു';

  @override
  String userStacks(String name) {
    return '$name പ്രകാരം സ്റ്റാക്കുകൾ';
  }

  @override
  String get newsTitle => 'വാർത്ത';

  @override
  String get newsEmpty => 'ഇപ്പോൾ വാർത്തകളൊന്നുമില്ല';

  @override
  String get newsCouldntLoad => 'വാർത്ത ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get logFileCopied => 'ലോഗ് പാത്ത് കോപ്പി ചെയ്തു';

  @override
  String get donateSheetTitle => 'Dartotsu ഇഷ്ടപ്പെട്ടോ?';

  @override
  String get donateSheetMessage =>
      'Dartotsu ഉണ്ടാക്കുന്നതും നോക്കി നടത്തുന്നതും ഒരാൾ മാത്രമാണ്. ഇത് നിനക്ക് ഉപകാരപ്പെടുന്നുണ്ടെങ്കിൽ, ഡെവലപ്മെന്റിനെ സപ്പോർട്ട് ചെയ്യൂ.';

  @override
  String get donateLater => 'പിന്നീട് ആവാം';

  @override
  String get glassBackground => 'ഗ്ലാസ് ബാക്ക്ഗ്രൗണ്ട്';

  @override
  String get glassBackgroundDesc =>
      'ഒരു ഇമേജ് ലിങ്ക് നൽകിയില്ലെങ്കിൽ നിന്റെ പ്രൊഫൈൽ ബാനർ';

  @override
  String get glassBackgroundHint => 'ഇമേജ് ലിങ്ക് (ബാനറിന് ഒഴിച്ചിടൂ)';

  @override
  String get followCover => 'കവർ പിന്തുടരൂ';

  @override
  String get followCoverDesc =>
      'നിറങ്ങൾ ബാക്ക്ഗ്രൗണ്ടിനെയും, ഡീറ്റെയിൽ പേജുകളിൽ കവറിനെയും പിന്തുടരും';

  @override
  String get followCoverMediaOnly => 'മാധ്യമങ്ങൾക്ക് മാത്രം';

  @override
  String get followCoverMediaOnlyDesc =>
      'മീഡിയ പേജുകളിലെ കവർ മാത്രം പിന്തുടരുക, മറ്റെല്ലായിടത്തും സാധാരണ നിറങ്ങൾ നിലനിർത്തുന്നു';

  @override
  String get cardStyle => 'കാർഡ് സ്റ്റൈൽ';

  @override
  String get cardStyleDesc => 'ടൈറ്റിൽ സ്ഥാനം, വലുപ്പം, പ്രോഗ്രസ്, ബാഡ്ജുകൾ';

  @override
  String get customFont => 'ഫോണ്ട്';

  @override
  String get customFontDesc =>
      'ഡിഫോൾട്ട്, ഉപകരണത്തിലെ ഫയൽ, അല്ലെങ്കിൽ Google Fonts';

  @override
  String get customFontError => 'ആ ഫോണ്ട് ഫയൽ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get googleFontError => 'ആ ഫോണ്ട് ഡൗൺലോഡ് ചെയ്യാനായില്ല';

  @override
  String get yourFonts => 'നിന്റെ ഫോണ്ടുകൾ';

  @override
  String get addFontFile => 'ഫോണ്ട് ഫയൽ ചേർക്കൂ…';

  @override
  String get browseGoogleFonts => 'Google Fonts ബ്രൗസ് ചെയ്യൂ…';

  @override
  String get searchGoogleFonts => 'Google Fonts തിരയൂ';

  @override
  String get defaultFont => 'ഡിഫോൾട്ട്';

  @override
  String get materialYou => 'Material You';

  @override
  String get materialYouDesc => 'സിസ്റ്റത്തിൽ നിന്നുള്ള ഡൈനാമിക് നിറം';

  @override
  String get jsonTheme => 'കസ്റ്റം തീം ഫയൽ';

  @override
  String get jsonThemeDesc =>
      '~/.config/dartotsu/theme.json-ൽ നിന്നുള്ള ലൈവ് നിറങ്ങൾ (കസ്റ്റം സ്ക്രിപ്റ്റ്, അല്ലെങ്കിൽ നിന്റെ സ്വന്തം എഡിറ്റുകൾ)';

  @override
  String get themeMode => 'തീം മോഡ്';

  @override
  String get mode => 'മോഡ്';

  @override
  String get trackingService => 'ട്രാക്കിംഗ് സർവീസ്';

  @override
  String get signOut => 'സൈൻ ഔട്ട്';

  @override
  String get signIn => 'സൈൻ ഇൻ';

  @override
  String get notSignedIn => 'സൈൻ ഇൻ ചെയ്തിട്ടില്ല';

  @override
  String signOutOf(String service) {
    return '$service-ൽ നിന്ന് സൈൻ ഔട്ട് ചെയ്യണോ?';
  }

  @override
  String get checkForUpdates => 'അപ്ഡേറ്റുകൾ പരിശോധിക്കൂ';

  @override
  String get checkForUpdatesDesc => 'പുതിയ GitHub റിലീസ് വരുമ്പോൾ അറിയിക്കൂ';

  @override
  String get updateChannel => 'അപ്ഡേറ്റ് ചാനൽ';

  @override
  String get channel => 'ചാനൽ';

  @override
  String get stable => 'സ്റ്റേബിൾ';

  @override
  String get preRelease => 'പ്രീ-റിലീസ്';

  @override
  String get alpha => 'ആൽഫ';

  @override
  String get checkNow => 'ഇപ്പോൾ പരിശോധിക്കൂ';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get settingDefault => 'ഡിഫോൾട്ട്';

  @override
  String currentlyUsing(String value) {
    return 'ഇപ്പോൾ: $value';
  }

  @override
  String get dnsOverHttps => 'DNS-over-HTTPS';

  @override
  String get dnsDefault => 'ഡിഫോൾട്ട് (Cloudflare)';

  @override
  String get proxy => 'പ്രോക്സി';

  @override
  String get proxyProtocol => 'ടൈപ്പ്';

  @override
  String get proxyHost => 'ഹോസ്റ്റ്';

  @override
  String get proxyPort => 'പോർട്ട്';

  @override
  String get proxyUsername => 'യൂസർനെയിം';

  @override
  String get proxyPassword => 'പാസ്‌വേഡ്';

  @override
  String get optional => 'ഓപ്ഷണൽ';

  @override
  String get clearCookies => 'കുക്കികൾ ക്ലിയർ ചെയ്യൂ';

  @override
  String get clearCookiesDesc =>
      'സൂക്ഷിച്ചിരിക്കുന്ന എല്ലാ കുക്കികളും നീക്കം ചെയ്യൂ';

  @override
  String notImplementedArea(String area) {
    return '$area — ഉടൻ വരുന്നു';
  }

  @override
  String notImplementedService(String service) {
    return '$service ഇതുവരെ ഇത് സപ്പോർട്ട് ചെയ്യുന്നില്ല.';
  }

  @override
  String get couldNotLoadResults => 'ഫലങ്ങൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get updateCheckFailed => 'അപ്ഡേറ്റുകൾ പരിശോധിക്കാനായില്ല';

  @override
  String get highRefreshRate => 'ഹൈ റിഫ്രഷ് റേറ്റ്';

  @override
  String get highRefreshRateDesc =>
      'നിന്റെ സ്ക്രീൻ സപ്പോർട്ട് ചെയ്യുന്ന ഏറ്റവും ഉയർന്ന റിഫ്രഷ് റേറ്റ് ഉപയോഗിക്കൂ';

  @override
  String get imageSave => 'ചിത്രം സേവ് ചെയ്യൂ';

  @override
  String imageSavedTo(String path) {
    return '$path-ൽ സേവ് ചെയ്തു';
  }

  @override
  String get imageActionFailed => 'ചിത്രം ഡൗൺലോഡ് ചെയ്യാനായില്ല';

  @override
  String get imageTitleCover => 'കവർ';

  @override
  String get imageTitlePage => 'പേജ്';

  @override
  String get imageTitleBanner => 'ബാനർ';

  @override
  String get imageTitleAvatar => 'പ്രൊഫൈൽ ചിത്രം';

  @override
  String get verifyTls => 'സർട്ടിഫിക്കറ്റുകൾ പരിശോധിക്കൂ';

  @override
  String get verifyTlsDesc =>
      'അസാധുവായ HTTPS സർട്ടിഫിക്കറ്റുള്ള സെർവറുകൾ നിരസിക്കൂ. സെൽഫ്-സൈൻഡ് ഉപയോഗിക്കുന്ന സോഴ്സിന് മാത്രം ഓഫ് ആക്കൂ';

  @override
  String get clearCookiesConfirm =>
      'സൂക്ഷിച്ചിരിക്കുന്ന എല്ലാ കുക്കികളും നീക്കം ചെയ്യണോ? ചില സോഴ്സുകളിൽ നിന്ന് ഇത് നിന്നെ സൈൻ ഔട്ട് ചെയ്തേക്കാം.';

  @override
  String get version => 'വേർഷൻ';

  @override
  String get gitHub => 'GitHub';

  @override
  String get gitHubDesc => 'സോഴ്സ്, ഇഷ്യൂകൾ, റിലീസുകൾ';

  @override
  String get discordDesc => 'കമ്മ്യൂണിറ്റിയും സപ്പോർട്ടും';

  @override
  String get supportDeveloper => 'ഡെവലപ്പറെ പിന്തുണയ്ക്കുക';

  @override
  String get buyMeCoffee => 'എനിക്കൊരു കാപ്പി വാങ്ങിത്തരൂ';

  @override
  String get upiId => 'UPI ഐഡി';

  @override
  String get upiCopied => 'UPI ഐഡി പകർത്തി';

  @override
  String get donateDesc => 'ഡെവലപ്മെന്റിനെ സപ്പോർട്ട് ചെയ്യൂ';

  @override
  String get contributors => 'കോൺട്രിബ്യൂട്ടർമാർ';

  @override
  String get contributorsDesc => 'Dartotsu ഉണ്ടാക്കിയവർ';

  @override
  String get contributorsLoadFailed => 'കോൺട്രിബ്യൂട്ടർമാരെ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get forks => 'Forks';

  @override
  String get forksDesc => 'Dartotsu-വിന്റെ മുകളിൽ ഉണ്ടാക്കിയ പ്രോജക്റ്റുകൾ';

  @override
  String get forksEmpty => 'ഫോർക്കുകൾ ഒന്നും കണ്ടില്ല';

  @override
  String get sectionColors => 'നിറങ്ങൾ';

  @override
  String get sectionDisplay => 'ഡിസ്പ്ലേ';

  @override
  String get sectionStyle => 'സ്റ്റൈൽ';

  @override
  String get sectionCommunity => 'കമ്മ്യൂണിറ്റി';

  @override
  String get sectionAppInfo => 'ആപ്പ് വിവരങ്ങൾ';

  @override
  String get sectionRequests => 'റിക്വസ്റ്റുകൾ';

  @override
  String get sectionDnsProxy => 'DNS & പ്രോക്സി';

  @override
  String get onboardingBack => 'പിന്നോട്ട്';

  @override
  String get onboardingNext => 'അടുത്തത്';

  @override
  String get onboardingSkip => 'ഒഴിവാക്കൂ';

  @override
  String get onboardingLanguageBody =>
      'Dartotsu കാണിക്കുന്ന ഭാഷ തിരഞ്ഞെടുക്കുക. നിങ്ങൾക്ക് അത് പിന്നീട് ക്രമീകരണങ്ങളിൽ മാറ്റാവുന്നതാണ്.';

  @override
  String get onboardingPaletteTitle => 'നിനക്കിഷ്ടമുള്ളതാക്കൂ';

  @override
  String get onboardingPaletteBody =>
      'ഒരു പാലറ്റ് തിരഞ്ഞെടുക്കൂ. കാർഡുകൾ മുതൽ പ്ലെയർ വരെ എല്ലാ ആക്സന്റും അതിനെ പിന്തുടരും.';

  @override
  String get themeModeAuto => 'ഓട്ടോ';

  @override
  String get themeModeLight => 'ലൈറ്റ്';

  @override
  String get themeModeDark => 'ഡാർക്ക്';

  @override
  String get onboardingSyncTitle => 'നിന്റെ ലൈബ്രറി സിങ്ക് ചെയ്യൂ';

  @override
  String get onboardingSyncBody =>
      'ലിസ്റ്റുകളും പ്രോഗ്രസും സ്കോറുകളും കൂടെ കൊണ്ടുവരാൻ AniList-ൽ സൈൻ ഇൻ ചെയ്യൂ. അല്ലെങ്കിൽ ഒഴിവാക്കി ഗസ്റ്റായി ബ്രൗസ് ചെയ്യൂ.';

  @override
  String get onboardingOpenLinks =>
      'AniList, റിപ്പോ ലിങ്കുകൾ Dartotsu-വിൽ തുറക്കൂ';

  @override
  String get onboardingPermsTitle => 'അനുമതികൾ';

  @override
  String get onboardingPermsBody =>
      'ഡൗൺലോഡുകളും അപ്ഡേറ്റുകളും അലർട്ടുകളും തടസ്സമില്ലാതെ പ്രവർത്തിക്കാൻ ഇവ ഇപ്പോൾ അനുവദിക്കൂ. പിന്നീട് സിസ്റ്റം സെറ്റിംഗ്സിൽ മാറ്റാം.';

  @override
  String get permNotifications => 'നോട്ടിഫിക്കേഷനുകൾ';

  @override
  String get permNotificationsDesc =>
      'ഡൗൺലോഡ് പ്രോഗ്രസ്, പുതിയ എപ്പിസോഡുകൾ, മറുപടികൾ';

  @override
  String get permStorage => 'എല്ലാ ഫയലുകളിലേക്കും ആക്സസ്';

  @override
  String get permStorageDesc =>
      'ഡൗൺലോഡുകൾ പൊതു Dartotsu ഫോൾഡറിലേക്ക് സേവ് ചെയ്യൂ';

  @override
  String get permInstall => 'അപ്ഡേറ്റുകൾ ഇൻസ്റ്റാൾ ചെയ്യൂ';

  @override
  String get permInstallDesc =>
      'Dartotsu-വിനെ സ്വന്തം ആപ്പ് അപ്ഡേറ്റുകൾ ഇൻസ്റ്റാൾ ചെയ്യാൻ അനുവദിക്കൂ';

  @override
  String get permBattery => 'നിയന്ത്രണമില്ലാത്ത ബാറ്ററി';

  @override
  String get permBatteryDesc =>
      'നീണ്ട ഡൗൺലോഡുകൾ ബാക്ക്ഗ്രൗണ്ടിൽ ഓടിക്കൊണ്ടിരിക്കട്ടെ';

  @override
  String get permGrant => 'അനുവദിക്കൂ';

  @override
  String get linkOpenInApp => 'ലിങ്കുകൾ Dartotsu-വിൽ തുറക്കൂ';

  @override
  String get linkOpenInAppDesc => 'AniList, റിപ്പോ ലിങ്കുകൾ ആപ്പിൽ തുറക്കട്ടെ';

  @override
  String get reviewsTitle => 'റിവ്യൂകൾ';

  @override
  String get reviewsEmpty => 'ഇതുവരെ റിവ്യൂകൾ ഇല്ല';

  @override
  String get reviewsFailed => 'റിവ്യൂകൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get reviewHelpfulQuestion => 'ഈ റിവ്യൂ ഉപകാരപ്പെട്ടോ?';

  @override
  String get reviewVoteFailed => 'നിന്റെ വോട്ട് സേവ് ചെയ്യാനായില്ല';

  @override
  String reviewHelpful(int n, int total) {
    return '$total-ൽ $n പേർക്ക് ഇത് ഉപകാരപ്പെട്ടു';
  }

  @override
  String get calendarTitle => 'എയറിംഗ് ഷെഡ്യൂൾ';

  @override
  String get calendarToday => 'ഇന്ന്';

  @override
  String get calendarEmpty => 'ഈ ദിവസം ഒന്നും സംപ്രേഷണം ഇല്ല';

  @override
  String get calendarFailed => 'ഷെഡ്യൂൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String calendarChapter(int n) {
    return 'അധ്യായം $n';
  }

  @override
  String get calendarExpected => 'പ്രതീക്ഷിച്ചത്';

  @override
  String get castReceiverFailed => 'Chromecast അതിൻ്റെ പ്ലേയർ ആരംഭിച്ചില്ല';

  @override
  String get castPlaybackFailed => 'ഉപകരണത്തിന് ഈ സ്ട്രീം പ്ലേ ചെയ്യാനായില്ല';

  @override
  String get shortcutNothingToContinue => 'ഇനിയും ഒന്നും തുടരാനില്ല';

  @override
  String shortcutNoCalendar(String service) {
    return '$service ന് കലണ്ടർ ഇല്ല';
  }

  @override
  String calendarEpisode(int n) {
    return 'എപ്പിസോഡ് $n';
  }

  @override
  String get shareAnalytics => 'അജ്ഞാത ഉപയോഗ ഡാറ്റ ഷെയർ ചെയ്യൂ';

  @override
  String get shareAnalyticsDesc =>
      'അജ്ഞാത യൂസർ കൗണ്ടും ക്രാഷ് റിപ്പോർട്ടുകളും. അക്കൗണ്ടോ വ്യക്തിഗത ഡാറ്റയോ ഇല്ല';

  @override
  String get linkOpenAnilist => 'AniList ലിങ്കുകൾ Dartotsu-വിൽ തുറക്കൂ';

  @override
  String get linkOpenAnilistDesc =>
      'anilist.co ലിങ്കുകൾ ആപ്പിൽ തുറക്കാൻ ലിങ്ക് ഹാൻഡ്ലിംഗ് ഓണാക്കൂ';

  @override
  String get linkSettingsFailed => 'സിസ്റ്റം സെറ്റിംഗ്സ് തുറക്കാനായില്ല';

  @override
  String get discordRichPresence => 'Rich Presence';

  @override
  String get discordBrowsing => 'ബ്രൗസിംഗ് ആക്റ്റിവിറ്റി കാണിക്കൂ';

  @override
  String get discordBrowsingDesc =>
      'നീ കാണുന്നതോ വായിക്കുന്നതോ മാത്രമല്ല, നോക്കിക്കൊണ്ടിരിക്കുന്ന ടാബ്, പേജ്, പ്രൊഫൈൽ എന്നിവയും കാണിക്കൂ.';

  @override
  String get discordActivityType => 'ആക്റ്റിവിറ്റി ടൈപ്പ്';

  @override
  String get discordActivityTypeDesc =>
      'Discord ഇത് എങ്ങനെ എഴുതുന്നു എന്നത്: \"Watching …\" അല്ലെങ്കിൽ \"Playing …\". ഓട്ടോ ആണെങ്കിൽ അനിമെയ്ക്ക് Watching, ബാക്കിയെല്ലാത്തിനും Playing.';

  @override
  String get discordWatching => 'കാണുന്നു';

  @override
  String get discordPlaying => 'കളിക്കുന്നു';

  @override
  String get discordCovers => 'കവറുകൾ കാണിക്കൂ';

  @override
  String get discordCoversDesc => 'കാർഡിൽ കവർ ആർട്ടും Dartotsu ഐക്കണും.';

  @override
  String get discordTimer => 'ടൈമർ കാണിക്കൂ';

  @override
  String get discordTimerDesc =>
      'ടൈറ്റിലിന് താഴെ കഴിഞ്ഞതോ ബാക്കിയുള്ളതോ ആയ സമയം.';

  @override
  String get discordButtons => 'ബട്ടണുകൾ കാണിക്കൂ';

  @override
  String get discordButtonsDesc =>
      '\"View anime / manga\", \"Open Dartotsu\" ബട്ടണുകൾ.';

  @override
  String get discordHideTitles => 'ടൈറ്റിലുകൾ മറയ്ക്കൂ';

  @override
  String get discordHideTitlesDesc =>
      'അനിമെ, മംഗ പേരുകൾ (കവറും ലിങ്കും സഹിതം) \"Something private\" എന്നാക്കി മാറ്റൂ.';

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
  String get listSearchHint => 'ഈ ലിസ്റ്റിൽ തിരയൂ';

  @override
  String get listSort => 'സോർട്ട്';

  @override
  String get listFilter => 'ഫിൽട്ടർ';

  @override
  String get listRandom => 'റാൻഡം ടൈറ്റിൽ';

  @override
  String get listReverse => 'ക്രമം തിരിച്ചിടൂ';

  @override
  String get listSortDefault => 'ലിസ്റ്റ് ക്രമം';

  @override
  String get listSortScore => 'നിന്റെ സ്കോർ';

  @override
  String get listSortTitle => 'ടൈറ്റിൽ';

  @override
  String get listSortUpdated => 'അവസാനം അപ്ഡേറ്റ് ചെയ്തത്';

  @override
  String get listSortProgress => 'പ്രോഗ്രസ്';

  @override
  String get listSortReleased => 'റിലീസ് തീയതി';

  @override
  String get listSortAverage => 'ശരാശരി സ്കോർ';

  @override
  String get listFilterFormat => 'ഫോർമാറ്റ്';

  @override
  String get listFilterStatus => 'സ്റ്റാറ്റസ്';

  @override
  String get listFilterGenres => 'ജോണറുകൾ';

  @override
  String get listFilterClear => 'ഫിൽട്ടറുകൾ ക്ലിയർ ചെയ്യൂ';

  @override
  String get listNoMatches => 'ഈ ലിസ്റ്റിൽ ഒന്നും ചേരുന്നില്ല';

  @override
  String get discordLogin => 'Discord-ലേക്ക് ലോഗിൻ ചെയ്യൂ';

  @override
  String get discordToken => 'Discord ടോക്കൺ';

  @override
  String get discordTokenSavedSnack => 'Discord ടോക്കൺ സേവ് ചെയ്തു';

  @override
  String get discordTokenRemovedSnack => 'Discord ടോക്കൺ നീക്കം ചെയ്തു';

  @override
  String get discordRichPresenceRow => 'Discord Rich Presence';

  @override
  String get discordRichPresenceRowOn => 'ഓൺ · ലുക്ക് മാറ്റാൻ ടാപ്പ് ചെയ്യൂ';

  @override
  String get discordRichPresenceRowOff =>
      'നീ എന്തു ചെയ്യുന്നു എന്ന് നിന്റെ Discord പ്രൊഫൈലിൽ കാണിക്കൂ';

  @override
  String get loginCancelled => 'ലോഗിൻ റദ്ദാക്കി';

  @override
  String get invalidToken => 'അസാധുവായ ടോക്കൺ';

  @override
  String loginFailed(String error) {
    return 'ലോഗിൻ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get malLoginFailed => 'MyAnimeList ലോഗിൻ പരാജയപ്പെട്ടു';

  @override
  String get kitsuLoginFailed =>
      'Kitsu ലോഗിൻ പരാജയപ്പെട്ടു. ഇമെയിലും പാസ്‌വേഡും പരിശോധിക്കൂ.';

  @override
  String get kitsuLoginTitle => 'Kitsu-വിൽ സൈൻ ഇൻ ചെയ്യൂ';

  @override
  String get emailOrUsername => 'ഇമെയിൽ അല്ലെങ്കിൽ യൂസർനെയിം';

  @override
  String get password => 'പാസ്‌വേഡ്';

  @override
  String get kitsuProfile => 'Kitsu പ്രൊഫൈൽ';

  @override
  String get mangaBakaLoginFailed => 'MangaBaka ലോഗിൻ പരാജയപ്പെട്ടു';

  @override
  String get comickLoginFailed => 'കോമിക് ലോഗിൻ പരാജയപ്പെട്ടു';

  @override
  String get tagline => 'ടാഗ്‌ലൈൻ';

  @override
  String get trending => 'ട്രെൻഡിംഗ്';

  @override
  String get anticipated => 'പ്രതീക്ഷിച്ചത്';

  @override
  String get watchlist => 'വാച്ച് ലിസ്റ്റ്';

  @override
  String get recommendedShows => 'ശുപാർശ ചെയ്യുന്ന ഷോകൾ';

  @override
  String get recommendedMovies => 'ശുപാർശ ചെയ്യുന്ന സിനിമകൾ';

  @override
  String get boxOffice => 'ബോക്സ് ഓഫീസ്';

  @override
  String get popularMovies => 'ജനപ്രിയ സിനിമകൾ';

  @override
  String get popularShows => 'ജനപ്രിയ ഷോകൾ';

  @override
  String get anticipatedMovies => 'പ്രതീക്ഷിച്ച സിനിമകൾ';

  @override
  String get anticipatedShows => 'പ്രതീക്ഷിച്ച ഷോകൾ';

  @override
  String get trendingShows => 'ട്രെൻഡിംഗ് ഷോകൾ';

  @override
  String get mostWatchedThisWeek => 'ഈ ആഴ്ച ഏറ്റവും കൂടുതൽ കണ്ടത്';

  @override
  String get sortMostViewed => 'ഏറ്റവും കൂടുതൽ കണ്ടത്';

  @override
  String get sortMostFollowed => 'മിക്കവരും പിന്തുടർന്നു';

  @override
  String get sortLatestUpdates => 'ഏറ്റവും പുതിയ അപ്ഡേറ്റുകൾ';

  @override
  String get translationStatusLabel => 'വിവർത്തനം';

  @override
  String get weeklySchedule => 'പ്രതിവാര ഷെഡ്യൂൾ';

  @override
  String get mostFollowed => 'ഏറ്റവും കൂടുതൽ പിന്തുടരുന്നത്';

  @override
  String get latestUpdates => 'ഏറ്റവും പുതിയ അപ്ഡേറ്റുകൾ';

  @override
  String get trendingAnime => 'ട്രെൻഡിംഗ് ആനിമേഷൻ';

  @override
  String get topRatedAnime => 'മികച്ച റേറ്റുചെയ്ത ആനിമേഷൻ';

  @override
  String get mostFollowedAnime => 'ഏറ്റവും കൂടുതൽ പിന്തുടരുന്ന ആനിമേഷൻ';

  @override
  String get comickProfile => 'കോമിക് പ്രൊഫൈൽ';

  @override
  String get refreshFromComick => 'കോമിക്കിൽ നിന്ന് പുതുക്കുക';

  @override
  String get mangaBakaProfile => 'MangaBaka പ്രൊഫൈൽ';

  @override
  String get refreshFromMangaBaka => 'MangaBaka-യിൽ നിന്ന് റിഫ്രഷ് ചെയ്യൂ';

  @override
  String get mangaUpdatesLoginTitle => 'MangaUpdates-ലേക്ക് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get mangaUpdatesProfile => 'MangaUpdates പ്രൊഫൈൽ';

  @override
  String get mangaUpdatesAnimeStart => 'ആനിമേഷൻ അഡാപ്റ്റേഷൻ ആരംഭിക്കുന്നു';

  @override
  String get mangaUpdatesAnimeEnd => 'ആനിമേഷൻ അഡാപ്റ്റേഷൻ അവസാനിക്കുന്നു';

  @override
  String get refreshFromMangaUpdates => 'MangaUpdates-ൽ നിന്ന് പുതുക്കുക';

  @override
  String get usernameOnly => 'ഉപയോക്തൃനാമം';

  @override
  String get releases => 'റിലീസുകൾ';

  @override
  String get artistsLabel => 'ആർട്ടിസ്റ്റുകൾ';

  @override
  String get authorsLabel => 'രചയിതാക്കൾ';

  @override
  String get publishersLabel => 'പ്രസാധകർ';

  @override
  String get licensedLabel => 'ലൈസൻസ്ഡ്';

  @override
  String get contentRatingLabel => 'കണ്ടന്റ് റേറ്റിംഗ്';

  @override
  String get yesLabel => 'അതെ';

  @override
  String get noLabel => 'ഇല്ല';

  @override
  String get ratingSteps => 'റേറ്റിംഗ് സ്റ്റെപ്പുകൾ';

  @override
  String get hideNsfw => 'NSFW മറയ്ക്കൂ';

  @override
  String get hideNsfwSourcesDesc =>
      'ഫീഡുകളിൽ നിന്നും ഉറവിട പിക്കറിൽ നിന്നും 18+ എന്ന് അടയാളപ്പെടുത്തിയ ഉറവിടങ്ങൾ മറയ്ക്കുക. അവ ഇൻസ്റ്റാളുചെയ്‌തു.';

  @override
  String get hideNsfwDesc =>
      'അഡൾട്ട് ടൈറ്റിലുകൾ ഫീഡുകളിലും തിരയലിലും നിന്ന് ഒഴിവാക്കൂ, നിന്റെ സ്വന്തം അഡൾട്ട് എൻട്രികൾ Hidden Media-യിൽ കാണിക്കൂ.';

  @override
  String get kitsuAccountOptions => 'Kitsu അക്കൗണ്ട് ഓപ്ഷനുകൾ';

  @override
  String get mangaBakaAccountOptions => 'MangaBaka അക്കൗണ്ട് ഓപ്ഷനുകൾ';

  @override
  String get comickClientId => 'കോമിക് ക്ലയൻ്റ് ഐഡി';

  @override
  String get comickClientIdDesc =>
      'comic.dev-ൽ രജിസ്റ്റർ ചെയ്ത ഇഷ്‌ടാനുസൃത ക്ലയൻ്റ് ഐഡി';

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
      'നിന്റെ Kitsu സെറ്റിംഗ്സ് അപ്ഡേറ്റ് ചെയ്യാനായില്ല';

  @override
  String get titleCanonical => 'കാനോനിക്കൽ';

  @override
  String get titleRomanized => 'റോമനൈസ്ഡ്';

  @override
  String get titleLocalized => 'ലോക്കലൈസ്ഡ്';

  @override
  String get ratingSystem => 'റേറ്റിംഗ് സിസ്റ്റം';

  @override
  String get ratingSimple => 'സിമ്പിൾ (3 മുഖങ്ങൾ)';

  @override
  String get ratingRegular => 'റെഗുലർ (5 നക്ഷത്രങ്ങൾ)';

  @override
  String get ratingAdvanced => 'അഡ്വാൻസ്ഡ് (10 പോയിന്റ്)';

  @override
  String get contentFilter => 'കണ്ടന്റ് ഫിൽട്ടർ';

  @override
  String get contentSfw => 'ജോലിസ്ഥലത്തിന് സുരക്ഷിതമായത് മാത്രം';

  @override
  String get contentSometimes => 'തിരയലുകളിൽ മുതിർന്നവർക്കുള്ള കണ്ടന്റ്';

  @override
  String get contentEverywhere => 'എല്ലായിടത്തും മുതിർന്നവർക്കുള്ള കണ്ടന്റ്';

  @override
  String get shareToGlobal => 'ഗ്ലോബൽ ഫീഡിലേക്ക് ഷെയർ ചെയ്യൂ';

  @override
  String get shareToGlobalDesc =>
      'നിന്റെ ആക്റ്റിവിറ്റി Kitsu-വിന്റെ ഗ്ലോബൽ ഫീഡിൽ വരാൻ അനുവദിക്കൂ.';

  @override
  String get memberSince => 'അംഗമായത്';

  @override
  String get location => 'സ്ഥലം';

  @override
  String get accountType => 'അക്കൗണ്ട് തരം';

  @override
  String get accountSupporter => 'സപ്പോർട്ടർ';

  @override
  String get accountFree => 'ഫ്രീ';

  @override
  String get accountDetails => 'അക്കൗണ്ട് വിശദാംശങ്ങൾ';

  @override
  String get refreshFromKitsu => 'Kitsu-വിൽ നിന്ന് റിഫ്രഷ് ചെയ്യൂ';

  @override
  String get simklReadOnly => 'Simkl റീഡ്-ഓൺലി ആക്സസ് അനുവദിച്ചു';

  @override
  String get incognitoEditsBlocked =>
      'ഇൻകോഗ്നിറ്റോ: ലിസ്റ്റ് എഡിറ്റുകൾ തടഞ്ഞിരിക്കുന്നു';

  @override
  String serviceError(String service, String error) {
    return '$service: $error';
  }

  @override
  String get incognitoProgressNotSaved =>
      'ഇൻകോഗ്നിറ്റോ: പ്രോഗ്രസ് സേവ് ചെയ്തില്ല';

  @override
  String progressSet(int progress) {
    return 'പ്രോഗ്രസ് $progress ആയി സെറ്റ് ചെയ്തു';
  }

  @override
  String removedFromList(String title) {
    return 'നിന്റെ ലിസ്റ്റിൽ നിന്ന് $title നീക്കം ചെയ്തു';
  }

  @override
  String get following => 'ഫോളോ ചെയ്യുന്നു';

  @override
  String get followsMutual => 'പരസ്പരമുള്ള';

  @override
  String get followsNotMutual => 'പരസ്പരമുള്ളതല്ല';

  @override
  String get homeSections => 'ഹോം സെക്ഷനുകൾ';

  @override
  String get homeSectionsHint =>
      'ക്രമം മാറ്റാൻ വലിച്ചിടൂ. മറച്ച സെക്ഷനുകൾ ഒരിക്കലും ലോഡ് ചെയ്യില്ല.';

  @override
  String get customListDeleteFailed =>
      'കസ്റ്റം ലിസ്റ്റ് ഡിലീറ്റ് ചെയ്യാനായില്ല';

  @override
  String get customListsSaveFailed => 'കസ്റ്റം ലിസ്റ്റുകൾ സേവ് ചെയ്യാനായില്ല';

  @override
  String get customListsSaved => 'കസ്റ്റം ലിസ്റ്റുകൾ സേവ് ചെയ്തു';

  @override
  String get listName => 'ലിസ്റ്റിന്റെ പേര്';

  @override
  String get addList => 'ലിസ്റ്റ് ചേർക്കൂ';

  @override
  String get voiceActors => 'ശബ്ദ അഭിനേതാക്കൾ';

  @override
  String voiceActorsIn(String name) {
    return 'വോയ്സ് ആക്ടർമാർ · $name';
  }

  @override
  String get animeAppearances => 'അനിമെ പ്രത്യക്ഷപ്പെടലുകൾ';

  @override
  String get mangaAppearances => 'മംഗ പ്രത്യക്ഷപ്പെടലുകൾ';

  @override
  String get voicedCharacters => 'ശബ്ദം നൽകിയ കഥാപാത്രങ്ങൾ';

  @override
  String get animeCredits => 'അനിമെ ക്രെഡിറ്റുകൾ';

  @override
  String get mangaCredits => 'മംഗ ക്രെഡിറ്റുകൾ';

  @override
  String get mainProductions => 'പ്രധാന പ്രൊഡക്ഷനുകൾ';

  @override
  String get otherWorks => 'മറ്റ് സൃഷ്ടികൾ';

  @override
  String get prequel => 'പ്രീക്വൽ';

  @override
  String get sequel => 'തുടർച്ച';

  @override
  String get previousSeason => 'മുൻ സീസൺ';

  @override
  String get thisSeason => 'ഈ സീസൺ';

  @override
  String get nextSeason => 'അടുത്ത സീസൺ';

  @override
  String get voiceRoles => 'വോയ്സ് റോളുകൾ';

  @override
  String get staffPositions => 'സ്റ്റാഫ് പൊസിഷനുകൾ';

  @override
  String get mangaWorks => 'മംഗ സൃഷ്ടികൾ';

  @override
  String get malProfile => 'MyAnimeList പ്രൊഫൈൽ';

  @override
  String get refreshFromMal => 'MyAnimeList-ൽ നിന്ന് റിഫ്രഷ് ചെയ്യൂ';

  @override
  String get repullProfileCounts =>
      'നിന്റെ പ്രൊഫൈലും കൗണ്ടുകളും വീണ്ടും എടുക്കൂ';

  @override
  String get refreshed => 'റിഫ്രഷ് ചെയ്തു';

  @override
  String get simklProfile => 'Simkl പ്രൊഫൈൽ';

  @override
  String get traktProfile => 'ട്രാക്ക് പ്രൊഫൈൽ';

  @override
  String get refreshFromSimkl => 'Simkl-ൽ നിന്ന് റിഫ്രഷ് ചെയ്യൂ';

  @override
  String get refreshFromTrakt => 'ട്രാക്കിൽ നിന്ന് പുതുക്കുക';

  @override
  String get repullProfileLibrary =>
      'നിന്റെ പ്രൊഫൈലും ലൈബ്രറിയും വീണ്ടും എടുക്കൂ';

  @override
  String get simklSignInToSearch => 'തിരയാൻ Simkl-ൽ സൈൻ ഇൻ ചെയ്യൂ';

  @override
  String get dropRate => 'ഡ്രോപ്പ് റേറ്റ്';

  @override
  String get simklAttribution =>
      'ഡാറ്റയും ആർട്ട്‌വർക്കും നൽകിയത് Simkl. Simkl-ൽ കാണൂ';

  @override
  String get traktAttribution =>
      'ട്രാക്റ്റ് നൽകിയ ഡാറ്റയും കലാസൃഷ്‌ടിയും. ട്രാക്കിൽ കാണുക';

  @override
  String get listsLiked => 'ഇഷ്ടപ്പെട്ടു';

  @override
  String get listsYours => 'നിങ്ങളുടെ';

  @override
  String get traktVip => 'വിഐപി';

  @override
  String get traktVipMember => 'ട്രാക്ക് വിഐപി അംഗം';

  @override
  String get onHold => 'ഓൺ ഹോൾഡ്';

  @override
  String get scoredBy => 'സ്കോർ ചെയ്തവർ';

  @override
  String get planToWatch => 'കാണാൻ പ്ലാൻ ചെയ്തത്';

  @override
  String get planToRead => 'വായിക്കാൻ പ്ലാൻ ചെയ്തത്';

  @override
  String get timesRewatched => 'വീണ്ടും കണ്ട തവണ';

  @override
  String get timesReread => 'വീണ്ടും വായിച്ച തവണ';

  @override
  String get comments => 'കമന്റുകൾ';

  @override
  String get moviesAndSeries => 'സിനിമകളും സീരീസുകളും';

  @override
  String get simklMoviesOnly => 'സിനിമകളും സീരിയലുകളും മാത്രം';

  @override
  String get simklMoviesOnlyDesc =>
      'Anime ടാബ് മാറ്റിസ്ഥാപിക്കുന്നു: ആദ്യം സിനിമകൾ, തുടർന്ന് രണ്ട് ആനിമേഷൻ വരികൾ കാണിക്കുന്നു';

  @override
  String get trackingOnly => 'ട്രാക്കിംഗ് മാത്രം';

  @override
  String get signedIn => 'സൈൻ ഇൻ ചെയ്തു';

  @override
  String get searchLanguage => 'തിരയൽ ഭാഷ';

  @override
  String get savedToList => 'നിന്റെ ലിസ്റ്റിൽ സേവ് ചെയ്തു';

  @override
  String get removedFromYourList => 'നിന്റെ ലിസ്റ്റിൽ നിന്ന് നീക്കം ചെയ്തു';

  @override
  String get retry => 'വീണ്ടും ശ്രമിക്കൂ';

  @override
  String get synopsis => 'സിനോപ്സിസ്';

  @override
  String get details => 'വിശദാംശങ്ങൾ';

  @override
  String get addToList => 'ലിസ്റ്റിൽ ചേർക്കൂ';

  @override
  String get trailer => 'ട്രെയിലർ';

  @override
  String get trailerQuality => 'ട്രെയിലർ നിലവാരം';

  @override
  String get linkCopied => 'ലിങ്ക് കോപ്പി ചെയ്തു';

  @override
  String get detailStale =>
      'അനിലിസ്റ്റിൽ എത്തിച്ചേരാനായില്ല. ഇത് സംരക്ഷിച്ച വിവരമാണ്, കാലഹരണപ്പെട്ടതാകാം.';

  @override
  String get copyLink => 'ലിങ്ക് കോപ്പി ചെയ്യൂ';

  @override
  String get openInBrowser => 'ബ്രൗസറിൽ തുറക്കൂ';

  @override
  String viewOnSource(String source) {
    return '$source-ൽ കാണൂ';
  }

  @override
  String episodeAirsIn(int ep, String time) {
    return 'എപ്പിസോഡ് $ep $time കഴിഞ്ഞ് വരും';
  }

  @override
  String nextEpisodeIn(String time) {
    return 'അടുത്ത എപ്പിസോഡ് $time കഴിഞ്ഞ്';
  }

  @override
  String chapterExpectedIn(int chapter, String time) {
    return 'അധ്യായം $chapter ഏകദേശം $time കഴിഞ്ഞ് വരും';
  }

  @override
  String get logPathCopied =>
      'ലോഗ് ഫയൽ പാത്ത് ക്ലിപ്പ്ബോർഡിലേക്ക് കോപ്പി ചെയ്തു';

  @override
  String get animeSource => 'അനിമെ സോഴ്സ്';

  @override
  String get mangaSource => 'മംഗ സോഴ്സ്';

  @override
  String get popular => 'ജനപ്രിയം';

  @override
  String get allCustomLists => 'എല്ലാ ഇഷ്‌ടാനുസൃത ലിസ്റ്റുകളും';

  @override
  String get simklTitleLanguage => 'ആനിമേഷൻ ശീർഷക ഭാഷ';

  @override
  String get titleLanguageEnglish => 'ഇംഗ്ലീഷ്';

  @override
  String get titleLanguageRomaji => 'റോമാജി';

  @override
  String get simklListsTrending => 'ട്രെൻഡിംഗ്';

  @override
  String get simklListsMostLiked => 'ഏറ്റവും ഇഷ്ടപ്പെട്ടത്';

  @override
  String get simklListsMostFollowed => 'മിക്കവരും പിന്തുടർന്നു';

  @override
  String get simklListsOfficial => 'ഉദ്യോഗസ്ഥൻ';

  @override
  String simklListTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count തലക്കെട്ടുകൾ',
      one: '1 തലക്കെട്ട്',
    );
    return '$_temp0';
  }

  @override
  String get people => 'ആളുകൾ';

  @override
  String get mostComments => 'മിക്ക അഭിപ്രായങ്ങളും';

  @override
  String get alphabetical => 'അക്ഷരമാലാക്രമം';

  @override
  String get latest => 'ഏറ്റവും പുതിയത്';

  @override
  String get saved => 'സേവ് ചെയ്തത്';

  @override
  String get nothingMatched => 'ഒന്നും ചേരുന്നില്ല';

  @override
  String get nothingSavedFromSource =>
      'ഈ സോഴ്സിൽ നിന്ന് ഇതുവരെ ഒന്നും സേവ് ചെയ്തിട്ടില്ല';

  @override
  String get sourceReturnedNothing => 'ഈ സോഴ്സ് ഒന്നും തന്നില്ല';

  @override
  String get checkConnectionOrSource =>
      'കണക്ഷൻ പരിശോധിക്കൂ, അല്ലെങ്കിൽ വേറൊരു സോഴ്സ് നോക്കൂ.';

  @override
  String get tryDifferentSearch => 'വേറൊരു തിരയൽ വാക്ക് നോക്കൂ.';

  @override
  String get savedTitlesAppearHere =>
      'ലിസ്റ്റിൽ ചേർക്കുന്ന ടൈറ്റിലുകൾ ഇവിടെ വരും.';

  @override
  String get tryOtherFeed => 'പകരം മറ്റേ ഫീഡോ തിരയലോ നോക്കൂ.';

  @override
  String searchSource(String source) {
    return '$source തിരയൂ';
  }

  @override
  String get animeExtensions => 'അനിമെ എക്സ്റ്റൻഷനുകൾ';

  @override
  String get mangaExtensions => 'മംഗ എക്സ്റ്റൻഷനുകൾ';

  @override
  String get nothingHereYet => 'ഇവിടെ ഇതുവരെ ഒന്നുമില്ല';

  @override
  String get savedOnDeviceUntilLogin =>
      'നീ ചെയ്യുന്നതുവരെ താഴെയുള്ളതെല്ലാം ഈ ഉപകരണത്തിൽ സേവ് ആയി ഇരിക്കും.';

  @override
  String get yourProfile => 'നിന്റെ പ്രൊഫൈൽ';

  @override
  String get activity => 'ആക്റ്റിവിറ്റി';

  @override
  String get extensions => 'എക്സ്റ്റൻഷനുകൾ';

  @override
  String get logOut => 'ലോഗ് ഔട്ട്';

  @override
  String get logIn => 'ലോഗ് ഇൻ';

  @override
  String get logOutConfirm => 'ലോഗ് ഔട്ട് ചെയ്യണമെന്ന് ഉറപ്പാണോ?';

  @override
  String get incognitoMode => 'ഇൻകോഗ്നിറ്റോ മോഡ്';

  @override
  String get alsoBlockListEdits => 'ലിസ്റ്റ് എഡിറ്റുകളും തടയൂ';

  @override
  String get offlineMode => 'ഓഫ്‌ലൈൻ മോഡ്';

  @override
  String get switchService => 'സർവീസ് മാറ്റൂ';

  @override
  String logOutOf(String name) {
    return '$name-ൽ നിന്ന് ലോഗ് ഔട്ട് ചെയ്യൂ';
  }

  @override
  String get loggedIn => 'ലോഗിൻ ചെയ്തു';

  @override
  String get notifications => 'നോട്ടിഫിക്കേഷനുകൾ';

  @override
  String get nothingNew => 'പുതിയതൊന്നുമില്ല';

  @override
  String get thisWeek => 'ഈ ആഴ്ച';

  @override
  String get listOnly => 'ലിസ്റ്റ് മാത്രം';

  @override
  String get notInList => 'ലിസ്റ്റിൽ ഇല്ല';

  @override
  String get filter => 'ഫിൽട്ടർ';

  @override
  String get searchResults => 'തിരയൽ ഫലങ്ങൾ';

  @override
  String get recentSearches => 'സമീപകാല തിരയലുകൾ';

  @override
  String get searchOrSetFilter => 'തിരയൂ അല്ലെങ്കിൽ ഫിൽട്ടർ സെറ്റ് ചെയ്യൂ';

  @override
  String get filters => 'ഫിൽട്ടറുകൾ';

  @override
  String get showLess => 'കുറച്ച് കാണിക്കൂ';

  @override
  String get showAll => 'എല്ലാം കാണിക്കൂ';

  @override
  String get apply => 'ബാധകമാക്കൂ';

  @override
  String get preview => 'പ്രിവ്യൂ';

  @override
  String get preset => 'പ്രീസെറ്റ്';

  @override
  String get cardNormal => 'നോർമൽ';

  @override
  String get cardOnCard => 'കാർഡിന് മുകളിൽ';

  @override
  String get cardInCard => 'കാർഡിനുള്ളിൽ';

  @override
  String get size => 'വലുപ്പം';

  @override
  String get cardWidth => 'കാർഡ് വീതി';

  @override
  String get compact => 'കോംപാക്റ്റ്';

  @override
  String get coverAndTitleOnly => 'കവറും ടൈറ്റിലും മാത്രം';

  @override
  String get titleLines => 'ടൈറ്റിൽ വരികൾ';

  @override
  String get shape => 'ആകൃതി';

  @override
  String get posterShape => 'പോസ്റ്റർ ആകൃതി';

  @override
  String get cornerRadius => 'കോർണർ റേഡിയസ്';

  @override
  String get off => 'ഓഫ്';

  @override
  String get topLeft => 'മുകളിൽ ഇടത്';

  @override
  String get topRight => 'മുകളിൽ വലത്';

  @override
  String get bottomLeft => 'താഴെ ഇടത്';

  @override
  String get bottomRight => 'താഴെ വലത്';

  @override
  String get overlays => 'ഓവർലേകൾ';

  @override
  String get progressCount => 'പ്രോഗ്രസ് / എണ്ണം';

  @override
  String get pill => 'പിൽ';

  @override
  String get bar => 'ബാർ';

  @override
  String get outside => 'പുറത്ത്';

  @override
  String get scoreBadge => 'സ്കോർ ബാഡ്ജ്';

  @override
  String get airingDot => 'എയറിംഗ് ഡോട്ട്';

  @override
  String get updateAvailable => 'അപ്ഡേറ്റ് ലഭ്യമാണ്';

  @override
  String get notInstalled => 'ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല';

  @override
  String get done => 'കഴിഞ്ഞു';

  @override
  String get searchOrEnterUrl => 'തിരയൂ അല്ലെങ്കിൽ URL നൽകൂ';

  @override
  String get refresh => 'റിഫ്രഷ്';

  @override
  String get animePlanetRank => 'റാങ്ക്';

  @override
  String get animePlanetMagazine => 'മാസിക';

  @override
  String get animePlanetRefreshLists => 'നിങ്ങളുടെ ലിസ്റ്റുകൾ പുതുക്കുക';

  @override
  String get animePlanetRefreshListsDesc =>
      'നിങ്ങളുടെ Anime-Planet ലിസ്റ്റുകൾ വീണ്ടും വായിക്കുക';

  @override
  String get animePlanetLocalNote =>
      'നിങ്ങളുടെ Anime-Planet അക്കൗണ്ടിൽ മാറ്റങ്ങൾ സംരക്ഷിക്കാൻ സൈൻ ഇൻ ചെയ്യുക. അതുവരെ അവർ ഈ ഉപകരണത്തിൽ തുടരും';

  @override
  String get share => 'ഷെയർ';

  @override
  String get characters => 'കഥാപാത്രങ്ങൾ';

  @override
  String get staff => 'സ്റ്റാഫ്';

  @override
  String get readMore => 'കൂടുതൽ വായിക്കൂ';

  @override
  String get couldNotLoadList => 'ലിസ്റ്റ് ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get logInToFavourite => 'പ്രിയപ്പെട്ടവ ചേർക്കാൻ ലോഗിൻ ചെയ്യൂ';

  @override
  String get alsoKnownAs => 'ഇങ്ങനെയും അറിയപ്പെടുന്നു';

  @override
  String get hideSpoilerNames => 'സ്പോയിലർ പേരുകൾ മറയ്ക്കൂ';

  @override
  String get showSpoilerNames => 'സ്പോയിലർ പേരുകൾ കാണിക്കൂ';

  @override
  String get favourited => 'പ്രിയപ്പെട്ടതാക്കി';

  @override
  String get favourite => 'പ്രിയപ്പെട്ടത്';

  @override
  String get couldNotOpenTitle => 'ഈ ടൈറ്റിൽ തുറക്കാനായില്ല';

  @override
  String get nobodyHereYet => 'ഇവിടെ ഇതുവരെ ആരുമില്ല';

  @override
  String get noMatches => 'ചേരുന്നതൊന്നുമില്ല';

  @override
  String get gridView => 'ഗ്രിഡ് വ്യൂ';

  @override
  String get fullWidth => 'ഫുൾ വിഡ്ത്ത്';

  @override
  String get userNotFound => 'യൂസറെ കണ്ടില്ല';

  @override
  String get couldNotUpdateFollow => 'ഫോളോ അപ്ഡേറ്റ് ചെയ്യാനായില്ല';

  @override
  String followedUser(String name) {
    return '$name-നെ ഫോളോ ചെയ്തു';
  }

  @override
  String unfollowedUser(String name) {
    return '$name-നെ അൺഫോളോ ചെയ്തു';
  }

  @override
  String get messages => 'മെസ്സേജുകൾ';

  @override
  String get logInToSeeMessages => 'മെസ്സേജുകൾ കാണാൻ ലോഗിൻ ചെയ്യൂ';

  @override
  String get editActivity => 'ആക്റ്റിവിറ്റി എഡിറ്റ് ചെയ്യൂ';

  @override
  String get newActivity => 'പുതിയ ആക്റ്റിവിറ്റി';

  @override
  String get editMessage => 'മെസ്സേജ് എഡിറ്റ് ചെയ്യൂ';

  @override
  String get writeMessage => 'ഒരു മെസ്സേജ് എഴുതൂ';

  @override
  String get editReply => 'മറുപടി എഡിറ്റ് ചെയ്യൂ';

  @override
  String get posted => 'പോസ്റ്റ് ചെയ്തു';

  @override
  String get couldNotPost => 'പോസ്റ്റ് ചെയ്യാനായില്ല';

  @override
  String get nothingToPreview => 'പ്രിവ്യൂ ചെയ്യാൻ ഒന്നുമില്ല';

  @override
  String get writeSomethingHint =>
      'എന്തെങ്കിലും എഴുതൂ… ഇവിടെ AniList മാർക്ക്ഡൗൺ പ്രവർത്തിക്കും';

  @override
  String get privateMessage => 'പ്രൈവറ്റ് മെസ്സേജ്';

  @override
  String get post => 'പോസ്റ്റ്';

  @override
  String get nothingHere => 'ഇവിടെ ഒന്നുമില്ല';

  @override
  String get noAnimeProgress => 'അനിമെ പ്രോഗ്രസ് ഇല്ല';

  @override
  String get noMangaProgress => 'മംഗ പ്രോഗ്രസ് ഇല്ല';

  @override
  String get noMessages => 'മെസ്സേജുകൾ ഇല്ല';

  @override
  String get writeMessageHint => 'ഒരു മെസ്സേജ് എഴുതൂ…';

  @override
  String get shareSomethingHint => 'എന്തെങ്കിലും ഷെയർ ചെയ്യൂ…';

  @override
  String get all => 'എല്ലാം';

  @override
  String get anime => 'അനിമെ';

  @override
  String get manga => 'മംഗ';

  @override
  String get count => 'എണ്ണം';

  @override
  String get hoursWatched => 'കണ്ട മണിക്കൂറുകൾ';

  @override
  String get chaptersRead => 'വായിച്ച ചാപ്റ്ററുകൾ';

  @override
  String get meanScore => 'ശരാശരി സ്കോർ';

  @override
  String get noStatsYet => 'സ്റ്റാറ്റ്സ് ഒന്നുമില്ല';

  @override
  String get totalEntries => 'ആകെ എൻട്രികൾ';

  @override
  String get episodesWatched => 'കണ്ട എപ്പിസോഡുകൾ';

  @override
  String get daysWatched => 'കണ്ട ദിവസങ്ങൾ';

  @override
  String get volumesRead => 'വായിച്ച വോള്യങ്ങൾ';

  @override
  String get standardDeviation => 'സ്റ്റാൻഡേർഡ് ഡീവിയേഷൻ';

  @override
  String get showMore => 'കൂടുതൽ കാണിക്കൂ';

  @override
  String get followsYou => 'നിന്നെ ഫോളോ ചെയ്യുന്നു';

  @override
  String get nobodyYet => 'ഇതുവരെ ആരുമില്ല';

  @override
  String get logInToLike => 'ലൈക്ക് ചെയ്യാൻ ലോഗിൻ ചെയ്യൂ';

  @override
  String get failedToLikeActivity => 'ആക്റ്റിവിറ്റി ലൈക്ക് ചെയ്യാനായില്ല';

  @override
  String get deleteActivityConfirm => 'ആക്റ്റിവിറ്റി ഡിലീറ്റ് ചെയ്യണോ?';

  @override
  String get deletedActivity => 'ആക്റ്റിവിറ്റി ഡിലീറ്റ് ചെയ്തു';

  @override
  String get failedToDeleteActivity => 'ആക്റ്റിവിറ്റി ഡിലീറ്റ് ചെയ്യാനായില്ല';

  @override
  String get subscribed => 'സബ്സ്ക്രൈബ് ചെയ്തു';

  @override
  String get unsubscribed => 'സബ്സ്ക്രൈബ് റദ്ദാക്കി';

  @override
  String get failedToUpdateSubscription =>
      'സബ്സ്ക്രിപ്ഷൻ അപ്ഡേറ്റ് ചെയ്യാനായില്ല';

  @override
  String get edit => 'എഡിറ്റ്';

  @override
  String get delete => 'ഡിലീറ്റ്';

  @override
  String get likedBy => 'ലൈക്ക് ചെയ്തവർ';

  @override
  String get follow => 'ഫോളോ';

  @override
  String get nameCopied => 'പേര് കോപ്പി ചെയ്തു';

  @override
  String get followsEachOther => 'പരസ്പരം ഫോളോ ചെയ്യുന്നു';

  @override
  String get unfollow => 'അൺഫോളോ';

  @override
  String get userIdCopied => 'യൂസർ ഐഡി കോപ്പി ചെയ്തു';

  @override
  String get shareProfile => 'പ്രൊഫൈൽ ഷെയർ ചെയ്യൂ';

  @override
  String get copyUserId => 'യൂസർ ഐഡി കോപ്പി ചെയ്യൂ';

  @override
  String get failedToDelete => 'ഡിലീറ്റ് ചെയ്യാനായില്ല';

  @override
  String get failedToLike => 'ലൈക്ക് ചെയ്യാനായില്ല';

  @override
  String get replies => 'മറുപടികൾ';

  @override
  String get reply => 'മറുപടി';

  @override
  String get noRepliesYet => 'ഇതുവരെ മറുപടികൾ ഇല്ല';

  @override
  String get favouriteAnime => 'പ്രിയപ്പെട്ട അനിമെ';

  @override
  String get favouriteManga => 'പ്രിയപ്പെട്ട മംഗ';

  @override
  String get favouriteCharacters => 'പ്രിയപ്പെട്ട കഥാപാത്രങ്ങൾ';

  @override
  String get favouriteStaff => 'പ്രിയപ്പെട്ട സ്റ്റാഫ്';

  @override
  String get favouriteStudios => 'പ്രിയപ്പെട്ട സ്റ്റുഡിയോകൾ';

  @override
  String get noFavouritesYet => 'പ്രിയപ്പെട്ടവ ഇതുവരെ ഇല്ല';

  @override
  String get yourStory => 'നിന്റെ സ്റ്റോറി';

  @override
  String get copiedToClipboard => 'ക്ലിപ്പ്ബോർഡിലേക്ക് കോപ്പി ചെയ്തു';

  @override
  String get justNow => 'ഇപ്പോൾ';

  @override
  String get openImage => 'ചിത്രം തുറക്കൂ';

  @override
  String get hideSpoiler => 'സ്പോയിലർ മറയ്ക്കൂ';

  @override
  String get showSpoiler => 'സ്പോയിലർ കാണിക്കൂ';

  @override
  String get status => 'സ്റ്റാറ്റസ്';

  @override
  String get score => 'സ്കോർ';

  @override
  String get started => 'തുടങ്ങിയത്';

  @override
  String get completed => 'പൂർത്തിയാക്കിയത്';

  @override
  String get private => 'പ്രൈവറ്റ്';

  @override
  String get hideFromStatusLists => 'സ്റ്റാറ്റസ് ലിസ്റ്റുകളിൽ നിന്ന് മറയ്ക്കൂ';

  @override
  String get totalRepeats => 'ആകെ ആവർത്തനങ്ങൾ';

  @override
  String get other => 'മറ്റുള്ളവ';

  @override
  String get customLists => 'കസ്റ്റം ലിസ്റ്റുകൾ';

  @override
  String get activeDays => 'ആക്റ്റീവ് ദിവസങ്ങൾ';

  @override
  String get longestStreak => 'ഏറ്റവും നീണ്ട സ്ട്രീക്ക്';

  @override
  String get currentStreak => 'ഇപ്പോഴത്തെ സ്ട്രീക്ക്';

  @override
  String get tapOrHoverDay =>
      'ഒരു ദിവസത്തിൽ ടാപ്പ് ചെയ്യൂ അല്ലെങ്കിൽ ഹോവർ ചെയ്യൂ';

  @override
  String get less => 'കുറവ്';

  @override
  String get more => 'കൂടുതൽ';

  @override
  String epIn(int ep, String time) {
    return 'എപ് $ep $time കഴിഞ്ഞ്';
  }

  @override
  String get sectionLoading => 'ലോഡ് ചെയ്യുന്നു';

  @override
  String get querySize => 'ക്വറി വലുപ്പം';

  @override
  String get querySizeDesc =>
      'ഒരു വലിയ ക്വറി എല്ലാ വരികളും (പ്രൊഫൈൽ മുഴുവനും) ഒറ്റ റിക്വസ്റ്റിൽ ലോഡ് ചെയ്യും. സ്പ്ലിറ്റ് ക്വറികൾ ഓരോ വരിക്കും പ്രൊഫൈൽ ഭാഗത്തിനും ചെറിയ റിക്വസ്റ്റ് അയയ്ക്കും: ഓരോന്നും വേഗത്തിലാണ്, ഭാഗങ്ങൾ വരുന്ന മുറയ്ക്ക് കാണിക്കും.';

  @override
  String get oneBig => 'ഒരു വലിയ ക്വറി';

  @override
  String get split => 'സ്പ്ലിറ്റ്';

  @override
  String get sectionSocial => 'സോഷ്യൽ';

  @override
  String get systemNotifications => 'സിസ്റ്റം നോട്ടിഫിക്കേഷനുകൾ';

  @override
  String get feedLayout => 'ഫീഡ് ലേഔട്ട്';

  @override
  String sectionsShown(int shown, int total) {
    return '$total-ൽ $shown കാണിക്കുന്നു — തിരഞ്ഞെടുക്കാനും ക്രമം മാറ്റാനും ടാപ്പ് ചെയ്യൂ';
  }

  @override
  String labelSections(String label) {
    return '$label സെക്ഷനുകൾ';
  }

  @override
  String get accountOptions => 'അക്കൗണ്ട് ഓപ്ഷനുകൾ';

  @override
  String get anilistAccountOptions => 'AniList അക്കൗണ്ട് ഓപ്ഷനുകൾ';

  @override
  String get sectionPrivacy => 'സ്വകാര്യത';

  @override
  String get hidePrivateEntries => 'പ്രൈവറ്റ് എൻട്രികൾ മറയ്ക്കൂ';

  @override
  String get hidePrivateEntriesDesc =>
      'AniList-ൽ പ്രൈവറ്റ് എന്ന് അടയാളപ്പെടുത്തിയ എൻട്രികൾ ഫീഡിൽ നിന്ന് ഒഴിവാക്കൂ';

  @override
  String get anilistExcludeList => 'നിങ്ങളുടെ ലിസ്റ്റ് ഒഴിവാക്കൂ';

  @override
  String get anilistExcludeListDesc =>
      'നിങ്ങളുടെ AniList-ൽ ഇതിനകം ഉള്ള ടൈറ്റിലുകൾ അനിമേ, മംഗ പേജുകളിൽ കാണിക്കില്ല';

  @override
  String get anilistProfile => 'AniList പ്രൊഫൈൽ';

  @override
  String get refreshFromAnilist => 'AniList-ൽ നിന്ന് റിഫ്രഷ് ചെയ്യൂ';

  @override
  String get couldNotUpdateAnilistSettings =>
      'AniList സെറ്റിംഗ്സ് അപ്ഡേറ്റ് ചെയ്യാനായില്ല';

  @override
  String get sectionNames => 'പേരുകൾ';

  @override
  String get titleLanguage => 'ടൈറ്റിൽ ഭാഷ';

  @override
  String get titleLanguageDesc =>
      'എല്ലായിടത്തും ടൈറ്റിലുകൾ എങ്ങനെ എഴുതണം, ഉദാ. Attack on Titan / Shingeki no Kyojin / 進撃の巨人.';

  @override
  String get staffCharacterNames => 'സ്റ്റാഫിന്റെയും കഥാപാത്രങ്ങളുടെയും പേരുകൾ';

  @override
  String get sectionLists => 'ലിസ്റ്റുകൾ';

  @override
  String get scoreFormat => 'സ്കോർ ഫോർമാറ്റ്';

  @override
  String get sortListsBy => 'ലിസ്റ്റുകൾ ഇങ്ങനെ സോർട്ട് ചെയ്യൂ';

  @override
  String labelCustomLists(String label) {
    return '$label കസ്റ്റം ലിസ്റ്റുകൾ';
  }

  @override
  String customListsCount(int count) {
    return '$count ലിസ്റ്റുകൾ — ചേർക്കാനോ നീക്കാനോ ടാപ്പ് ചെയ്യൂ';
  }

  @override
  String get mergeActivities => 'ആക്റ്റിവിറ്റികൾ ലയിപ്പിക്കൂ';

  @override
  String minutesCount(int count) {
    return '$count മിനിറ്റ്';
  }

  @override
  String get timezone => 'ടൈംസോൺ';

  @override
  String get notSet => 'സെറ്റ് ചെയ്തിട്ടില്ല';

  @override
  String get airingNotifications => 'എയറിംഗ് നോട്ടിഫിക്കേഷനുകൾ';

  @override
  String get airingNotificationsDesc =>
      'ഫോളോ ചെയ്യുന്ന ഷോയുടെ എപ്പിസോഡ് വരുമ്പോൾ അറിയിക്കൂ';

  @override
  String get displayAdultContent => 'അഡൾട്ട് കണ്ടന്റ് കാണിക്കൂ';

  @override
  String get displayAdultContentDesc =>
      'ബ്രൗസ്, തിരയൽ, ഫീഡുകൾ എന്നിവയിൽ 18+ ടൈറ്റിലുകൾ ഉൾപ്പെടുത്തൂ';

  @override
  String get restrictMessages => 'മെസ്സേജുകൾ ഫോളോ ചെയ്യുന്നവർക്ക് മാത്രമാക്കൂ';

  @override
  String get restrictMessagesDesc =>
      'നീ ഫോളോ ചെയ്യുന്നവർക്ക് മാത്രമേ നിനക്ക് മെസ്സേജ് അയയ്ക്കാനാകൂ';

  @override
  String get sectionServices => 'സർവീസുകൾ';

  @override
  String get novel => 'നോവൽ';

  @override
  String labelService(String label) {
    return '$label സർവീസ്';
  }

  @override
  String nameSettings(String name) {
    return '$name സെറ്റിംഗ്സ്';
  }

  @override
  String extensionBridgeOptions(String name) {
    return '$name എക്സ്റ്റൻഷൻ ബ്രിഡ്ജിൽ നിന്നുള്ള ഓപ്ഷനുകൾ';
  }

  @override
  String extensionServiceFailed(String name, String error) {
    return '$name തുടങ്ങാനായില്ല: $error';
  }

  @override
  String get importLists => 'ലിസ്റ്റുകൾ ഇമ്പോർട്ട് ചെയ്യൂ';

  @override
  String get importListsDesc =>
      'Aniyomi, Mihon / Tachiyomi, Kotatsu ബാക്കപ്പുകളിൽ നിന്ന്';

  @override
  String get exportLists => 'ലിസ്റ്റുകൾ എക്സ്പോർട്ട് ചെയ്യൂ';

  @override
  String get exportListsDesc => 'Aniyomi, Mihon, Kotatsu ബാക്കപ്പിലേക്ക്';

  @override
  String get sectionBrowse => 'ബ്രൗസ്';

  @override
  String get readingTab => 'റീഡിംഗ് ടാബ്';

  @override
  String get readingTabDesc =>
      'മൂന്നാമത്തെ ടാബിൽ ഏതൊക്കെ എക്സ്റ്റൻഷനുകൾ കാണിക്കണം';

  @override
  String get firstTab => 'ആദ്യ ടാബ്';

  @override
  String get firstTabDesc =>
      'ഏത് വിപുലീകരണങ്ങളാണ് ആദ്യ ടാബ് കാണിക്കുന്നത്. ബാറിൽ നിന്ന് ആനിമേഷൻ ഡ്രോപ്പ് ചെയ്യാൻ ഇവിടെ മാംഗ തിരഞ്ഞെടുത്ത് റീഡിംഗ് ടാബിൽ നോവൽ തിരഞ്ഞെടുക്കുക';

  @override
  String get novelExtensions => 'നോവൽ എക്സ്റ്റൻഷനുകൾ';

  @override
  String get defaultFeed => 'ഡിഫോൾട്ട് ഫീഡ്';

  @override
  String get defaultFeedDesc => 'ഒരു സോഴ്സ് ഏത് ലിസ്റ്റുമായി തുറക്കണം';

  @override
  String noServiceSupports(String type) {
    return '$type സപ്പോർട്ട് ചെയ്യുന്ന സർവീസ് ഇല്ല';
  }

  @override
  String sourcesLoading(String name, int loaded, int installed) {
    return '$name · $installed സോഴ്സുകളിൽ $loaded ലോഡ് ആയി';
  }

  @override
  String noExtensionServiceSupportsHere(String type) {
    return 'ഇവിടെ $type സപ്പോർട്ട് ചെയ്യുന്ന എക്സ്റ്റൻഷൻ സർവീസ് ഇല്ല.';
  }

  @override
  String get loadDataFrom => 'ഡാറ്റ ലോഡ് ചെയ്യേണ്ടത്';

  @override
  String noInstalledSourcesYet(String type) {
    return 'ഇൻസ്റ്റാൾ ചെയ്ത $type സോഴ്സുകൾ ഇതുവരെ ഇല്ല.';
  }

  @override
  String extensionNotInstalled(String name) {
    return '$name-ന്റെ എക്സ്റ്റൻഷൻ ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല';
  }

  @override
  String get thisSource => 'ഈ സോഴ്സ്';

  @override
  String failedToAddRepository(String error) {
    return 'റിപ്പോസിറ്ററി ചേർക്കാനായില്ല: $error';
  }

  @override
  String installedType(String type) {
    return 'ഇൻസ്റ്റാൾ ചെയ്ത $type';
  }

  @override
  String availableType(String type) {
    return 'ലഭ്യമായ $type';
  }

  @override
  String noInstalledExtensions(String type) {
    return 'ഇൻസ്റ്റാൾ ചെയ്ത $type എക്സ്റ്റൻഷനുകൾ ഇല്ല';
  }

  @override
  String noAvailableExtensions(String type) {
    return 'ലഭ്യമായ $type എക്സ്റ്റൻഷനുകൾ ഇല്ല';
  }

  @override
  String get nothingToShowYet => 'കാണിക്കാൻ ഇതുവരെ ഒന്നുമില്ല';

  @override
  String get addTitlesHint =>
      'ലിസ്റ്റിൽ കുറച്ച് ടൈറ്റിലുകൾ ചേർക്കൂ, അവ ഇവിടെ വരും.';

  @override
  String get couldntLoad => 'ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get progressStyleHint =>
      'പിൽ, ബാർ എന്നിവ പോസ്റ്ററിന് മുകളിൽ വരും; \"പുറത്ത്\" അതേ എണ്ണം സാധാരണ ടെക്സ്റ്റായി കാണിക്കും — ഒന്ന് തിരഞ്ഞെടുക്കൂ.';

  @override
  String get nixManagedUpdate =>
      'ഈ ബിൽഡ് Nix ആണ് മാനേജ് ചെയ്യുന്നത് — ഇവിടെ നിന്ന് അപ്ഡേറ്റ് ചെയ്യുന്നതിന് പകരം നിന്റെ ഫ്ലേക്കിൽ \"nix flake update\" ഓടിച്ച് റീബിൽഡ് ചെയ്യൂ';

  @override
  String autoUpdateFailed(String error) {
    return 'ഓട്ടോമാറ്റിക് അപ്ഡേറ്റ് പരാജയപ്പെട്ടു ($error) — പകരം ഡൗൺലോഡ് പേജ് തുറക്കുന്നു';
  }

  @override
  String get unknownPreference => 'അറിയാത്ത പ്രിഫറൻസ്';

  @override
  String unsupportedPreferenceType(String type) {
    return 'സപ്പോർട്ട് ചെയ്യാത്ത പ്രിഫറൻസ് തരം $type';
  }

  @override
  String get notYetReleased => 'ഇതുവരെ റിലീസ് ആയിട്ടില്ല';

  @override
  String get notStarted => 'തുടങ്ങിയിട്ടില്ല';

  @override
  String get country => 'രാജ്യം';

  @override
  String get sort => 'സോർട്ട്';

  @override
  String get chooseBackupDialog =>
      'Aniyomi, Mihon അല്ലെങ്കിൽ Kotatsu ബാക്കപ്പ് തിരഞ്ഞെടുക്കൂ';

  @override
  String get importListsHint =>
      'Aniyomi, Mihon / Tachiyomi, Kotatsu എന്നിവയിൽ നിന്ന് ലൈബ്രറി കൊണ്ടുവരൂ. ടൈറ്റിലുകൾ, കവറുകൾ, പ്രോഗ്രസ്, കാറ്റഗറികൾ എന്നിവ നിലനിൽക്കും.';

  @override
  String get chooseBackupFile => 'ബാക്കപ്പ് ഫയൽ തിരഞ്ഞെടുക്കൂ';

  @override
  String importAnimeCount(int count) {
    return '$count അനിമെ ഇമ്പോർട്ട് ചെയ്യൂ';
  }

  @override
  String importMangaCount(int count) {
    return '$count മംഗ ഇമ്പോർട്ട് ചെയ്യൂ';
  }

  @override
  String get mergeWithExisting => 'നിലവിലുള്ള ലിസ്റ്റുകളുമായി ലയിപ്പിക്കൂ';

  @override
  String get mergeWithExistingDesc =>
      'ഉള്ളത് അതുപോലെ നിലനിർത്തും; ഓഫ് ആക്കിയാൽ ചേരുന്ന ടൈറ്റിലുകൾ മാറ്റിയെഴുതും';

  @override
  String get chooseAnother => 'മറ്റൊന്ന് തിരഞ്ഞെടുക്കൂ';

  @override
  String get import => 'ഇമ്പോർട്ട്';

  @override
  String animeCount(int count) {
    return '$count അനിമെ';
  }

  @override
  String mangaCount(int count) {
    return '$count മംഗ';
  }

  @override
  String savedPath(String path) {
    return '$path സേവ് ചെയ്തു';
  }

  @override
  String exportFailed(String error) {
    return 'എക്സ്പോർട്ട് പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get nothingInLocalLists =>
      'നിന്റെ ലോക്കൽ ലിസ്റ്റുകളിൽ ഇതുവരെ ഒന്നുമില്ല.';

  @override
  String exportsSummary(int anime, int manga) {
    return 'നിന്റെ ലോക്കൽ ലിസ്റ്റുകളിൽ നിന്ന് $anime അനിമെയും $manga മംഗയും എക്സ്പോർട്ട് ചെയ്യും. Kotatsu മംഗ മാത്രമേ സപ്പോർട്ട് ചെയ്യൂ.';
  }

  @override
  String get saveToFolder => 'ഫോൾഡറിൽ സേവ് ചെയ്യൂ';

  @override
  String get formatAnimeManga => 'അനിമെയും മംഗയും · .tachibk';

  @override
  String get formatMangaTachibk => 'മംഗ മാത്രം · .tachibk';

  @override
  String get formatMangaZip => 'മംഗ മാത്രം · .zip';

  @override
  String get genres => 'ജോണറുകൾ';

  @override
  String get relations => 'ബന്ധങ്ങൾ';

  @override
  String get recommendations => 'ശുപാർശകൾ';

  @override
  String get openings => 'ഓപ്പണിംഗുകൾ';

  @override
  String get endings => 'എൻഡിംഗുകൾ';

  @override
  String get background => 'പശ്ചാത്തലം';

  @override
  String get links => 'ലിങ്കുകൾ';

  @override
  String get rank => 'റാങ്ക്';

  @override
  String get members => 'അംഗങ്ങൾ';

  @override
  String get favorites => 'പ്രിയപ്പെട്ടവ';

  @override
  String get episodes => 'എപ്പിസോഡുകൾ';

  @override
  String get chapters => 'ചാപ്റ്ററുകൾ';

  @override
  String get volumes => 'വോള്യങ്ങൾ';

  @override
  String get format => 'ഫോർമാറ്റ്';

  @override
  String get source => 'സോഴ്സ്';

  @override
  String get duration => 'ദൈർഘ്യം';

  @override
  String minutesPerEpisode(int minutes) {
    return 'ഒരു എപ്പിസോഡിന് $minutes മിനിറ്റ്';
  }

  @override
  String get rating => 'റേറ്റിംഗ്';

  @override
  String get studio => 'സ്റ്റുഡിയോ';

  @override
  String get serialization => 'സീരിയലൈസേഷൻ';

  @override
  String get season => 'സീസൺ';

  @override
  String get year => 'വർഷം';

  @override
  String get filterAny => 'ഏതെങ്കിലും';

  @override
  String get broadcast => 'ബ്രോഡ്കാസ്റ്റ്';

  @override
  String get aired => 'സംപ്രേഷണം ചെയ്തത്';

  @override
  String get published => 'പ്രസിദ്ധീകരിച്ചത്';

  @override
  String get popularity => 'ജനപ്രീതി';

  @override
  String get community => 'കമ്മ്യൂണിറ്റി';

  @override
  String get watching => 'കാണുന്നു';

  @override
  String get reading => 'വായിക്കുന്നു';

  @override
  String get dropped => 'ഉപേക്ഷിച്ചു';

  @override
  String get unfinished => 'പൂർത്തിയാകാത്തത്';

  @override
  String get planned => 'പ്ലാൻ ചെയ്തത്';

  @override
  String get trailers => 'ട്രെയിലറുകൾ';

  @override
  String get ratings => 'റേറ്റിംഗുകൾ';

  @override
  String get originalTitle => 'ഒറിജിനൽ';

  @override
  String get titleLabel => 'ടൈറ്റിൽ';

  @override
  String get votes => 'വോട്ടുകൾ';

  @override
  String get watchedStat => 'കണ്ടത്';

  @override
  String get runtime => 'റൺടൈം';

  @override
  String get director => 'സംവിധായകൻ';

  @override
  String get network => 'നെറ്റ്‌വർക്ക്';

  @override
  String get certification => 'സർട്ടിഫിക്കേഷൻ';

  @override
  String get airs => 'സംപ്രേഷണം';

  @override
  String get budget => 'ബജറ്റ്';

  @override
  String get revenue => 'വരുമാനം';

  @override
  String get released => 'റിലീസ് ചെയ്തത്';

  @override
  String get tags => 'ടാഗുകൾ';

  @override
  String get author => 'രചയിതാവ്';

  @override
  String get born => 'ജനനം';

  @override
  String get died => 'മരിച്ചു';

  @override
  String get birthplace => 'ജന്മസ്ഥലം';

  @override
  String get department => 'വകുപ്പ്';

  @override
  String get website => 'വെബ്സൈറ്റ്';

  @override
  String get established => 'സ്ഥാപിതം';

  @override
  String get manhwa => 'മൻഹ്വ';

  @override
  String get manhua => 'മൻഹുവ';

  @override
  String get novels => 'നോവലുകൾ';

  @override
  String get thisMonth => 'ഈ മാസം';

  @override
  String get movies => 'സിനിമകൾ';

  @override
  String get shows => 'ഷോകൾ';

  @override
  String get moviesWatched => 'കണ്ട സിനിമകൾ';

  @override
  String get showsWatched => 'കണ്ട ഷോകൾ';

  @override
  String get moviesCollected => 'സിനിമകൾ ശേഖരിച്ചു';

  @override
  String get showsCollected => 'ഷോകൾ ശേഖരിച്ചു';

  @override
  String get rewatching => 'വീണ്ടും കാണുന്നു';

  @override
  String get rereading => 'വീണ്ടും വായിക്കുന്നു';

  @override
  String get watchedStatus => 'കണ്ടത്';

  @override
  String get planning => 'പ്ലാനിംഗ്';

  @override
  String get paused => 'പോസ്ഡ്';

  @override
  String get watch => 'കാണൂ';

  @override
  String get read => 'വായിക്കൂ';

  @override
  String get finished => 'പൂർത്തിയായി';

  @override
  String get releasing => 'റിലീസ് ആകുന്നു';

  @override
  String get cancelled => 'റദ്ദാക്കി';

  @override
  String get hiatus => 'ഹിയാറ്റസ്';

  @override
  String get remove => 'നീക്കം ചെയ്യൂ';

  @override
  String syncToService(String service) {
    return '$service-ലേക്ക് സിങ്ക് ചെയ്യൂ';
  }

  @override
  String syncedToService(String service) {
    return '$service-ലേക്ക് സിങ്ക് ചെയ്തു';
  }

  @override
  String get latestReleases => 'ഏറ്റവും പുതിയ റിലീസുകൾ';

  @override
  String get topRated => 'ടോപ്പ് റേറ്റഡ്';

  @override
  String localSection(String title) {
    return '$title · ലോക്കൽ';
  }

  @override
  String get localEntryNote =>
      'ഈ ടൈറ്റിൽ ഈ ഉപകരണത്തിലെ ലോക്കൽ ലിസ്റ്റിൽ മാത്രമേ ഉള്ളൂ. നിന്റെ അക്കൗണ്ട് ലിസ്റ്റുമായി ഏറ്റുമുട്ടാൻ സാധ്യതയുള്ളതിനാൽ ഇവിടെ എഡിറ്റിംഗ് ഓഫാണ്; നീക്കം ചെയ്യാൻ പറ്റും.';

  @override
  String get cardPresetPoster => 'പോസ്റ്റർ';

  @override
  String get cardPresetCard => 'കാർഡ്';

  @override
  String get cardPresetCozy => 'കോസി';

  @override
  String get sortTopRated => 'ടോപ്പ് റേറ്റഡ്';

  @override
  String get sortMostPopular => 'ഏറ്റവും ജനപ്രിയം';

  @override
  String get sortTrending => 'ട്രെൻഡിംഗ്';

  @override
  String get sortNewest => 'ഏറ്റവും പുതിയത്';

  @override
  String get sortAz => 'A–Z';

  @override
  String get sortMostFavourited => 'ഏറ്റവും കൂടുതൽ പ്രിയപ്പെട്ടത്';

  @override
  String get anyCountry => 'ഏത് രാജ്യവും';

  @override
  String get orderScore => 'സ്കോർ';

  @override
  String get orderTitle => 'ടൈറ്റിൽ';

  @override
  String get orderLastUpdated => 'അവസാനം അപ്ഡേറ്റ് ചെയ്തത്';

  @override
  String get orderLastAdded => 'അവസാനം ചേർത്തത്';

  @override
  String get never => 'ഒരിക്കലുമില്ല';

  @override
  String get always => 'എപ്പോഴും';

  @override
  String get scorePoint100 => '100 പോയിന്റ്';

  @override
  String get scorePoint10Decimal => '10 പോയിന്റ് ഡെസിമൽ';

  @override
  String get scorePoint10 => '10 പോയിന്റ്';

  @override
  String get scorePoint5 => '5 സ്റ്റാർ';

  @override
  String get scorePoint3 => '3 പോയിന്റ് സ്മൈലി';

  @override
  String hoursCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മണിക്കൂർ',
      one: '1 മണിക്കൂർ',
    );
    return '$_temp0';
  }

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസം',
      one: '1 ദിവസം',
    );
    return '$_temp0';
  }

  @override
  String weeksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ആഴ്ച',
      one: '1 ആഴ്ച',
    );
    return '$_temp0';
  }

  @override
  String get resumeTitle => 'തുടരൂ';

  @override
  String get resumeSourceMissing =>
      'തുടരാൻ ഈ ടൈറ്റിലിന്റെ സോഴ്സ് ഇൻസ്റ്റാൾ ചെയ്യൂ';

  @override
  String get resumeRemove => 'തുടരുന്നതിൽ നിന്ന് നീക്കം ചെയ്യൂ';

  @override
  String resumeAt(String time) {
    return '$time ബാക്കി';
  }

  @override
  String resumePage(int page, int total) {
    return 'പേജ് $page / $total';
  }

  @override
  String get continueWatching => 'കാണുന്നത് തുടരൂ';

  @override
  String splitSection(String section, String kind) {
    return '$section · $kind';
  }

  @override
  String get continueReading => 'വായന തുടരൂ';

  @override
  String get favouriteAnimeSection => 'പ്രിയപ്പെട്ട അനിമെ';

  @override
  String get favouriteMangaSection => 'പ്രിയപ്പെട്ട മംഗ';

  @override
  String get plannedAnime => 'പ്ലാൻ ചെയ്ത അനിമെ';

  @override
  String get plannedManga => 'പ്ലാൻ ചെയ്ത മംഗ';

  @override
  String get completedAnime => 'പൂർത്തിയാക്കിയ അനിമെ';

  @override
  String get completedManga => 'പൂർത്തിയാക്കിയ മംഗ';

  @override
  String get hiddenMedia => 'മറച്ച മീഡിയ';

  @override
  String get recentUpdates => 'സമീപകാല അപ്ഡേറ്റുകൾ';

  @override
  String get trendingNow => 'ഇപ്പോൾ ട്രെൻഡിംഗ്';

  @override
  String get popularThisSeason => 'ഈ സീസണിലെ ജനപ്രിയം';

  @override
  String get trendingMovies => 'ട്രെൻഡിംഗ് സിനിമകൾ';

  @override
  String get topRatedSeries => 'ടോപ്പ് റേറ്റഡ് സീരീസ്';

  @override
  String get mostFavouriteSeries => 'ഏറ്റവും പ്രിയപ്പെട്ട സീരീസ്';

  @override
  String get popularAnime => 'ജനപ്രിയ അനിമെ';

  @override
  String get trendingManhwa => 'ട്രെൻഡിംഗ് മൻഹ്വ';

  @override
  String get trendingNovels => 'ട്രെൻഡിംഗ് നോവലുകൾ';

  @override
  String get topRatedManga => 'ടോപ്പ് റേറ്റഡ് മംഗ';

  @override
  String get mostFavouriteManga => 'ഏറ്റവും പ്രിയപ്പെട്ട മംഗ';

  @override
  String get popularManga => 'ജനപ്രിയ മംഗ';

  @override
  String get topMovies => 'ടോപ്പ് സിനിമകൾ';

  @override
  String get topOna => 'ടോപ്പ് ONA';

  @override
  String get topOva => 'ടോപ്പ് OVA';

  @override
  String get mostPopular => 'ഏറ്റവും ജനപ്രിയം';

  @override
  String get mostFavourite => 'ഏറ്റവും പ്രിയപ്പെട്ടത്';

  @override
  String get upcoming => 'വരാനിരിക്കുന്നത്';

  @override
  String get topManga => 'ടോപ്പ് മംഗ';

  @override
  String get topManhwa => 'ടോപ്പ് മൻഹ്വ';

  @override
  String get topManhua => 'ടോപ്പ് മൻഹുവ';

  @override
  String get topNovels => 'ടോപ്പ് നോവലുകൾ';

  @override
  String get topOneShots => 'ടോപ്പ് വൺ-ഷോട്ടുകൾ';

  @override
  String get trendingMoviesToday => 'ഇന്ന് ട്രെൻഡിംഗ് സിനിമകൾ';

  @override
  String get trendingShowsToday => 'ഇന്ന് ട്രെൻഡിംഗ് ഷോകൾ';

  @override
  String get trendingMoviesWeek => 'ഈ ആഴ്ച ട്രെൻഡിംഗ് സിനിമകൾ';

  @override
  String get trendingShowsWeek => 'ഈ ആഴ്ച ട്രെൻഡിംഗ് ഷോകൾ';

  @override
  String get mostWatchedMoviesMonth => 'ഈ മാസം ഏറ്റവും കൂടുതൽ കണ്ട സിനിമകൾ';

  @override
  String get mostWatchedShowsMonth => 'ഈ മാസം ഏറ്റവും കൂടുതൽ കണ്ട ഷോകൾ';

  @override
  String get trendingThisWeek => 'ഈ ആഴ്ച ട്രെൻഡിംഗ്';

  @override
  String get mostWatchedThisMonth => 'ഈ മാസം ഏറ്റവും കൂടുതൽ കണ്ടത്';

  @override
  String get repoLinksAdded => 'റിപ്പോ ലിങ്കുകൾ വിജയകരമായി ചേർത്തു!';

  @override
  String repoLinkConfirm(String url) {
    return 'ഈ ശേഖരം ചേർക്കണോ?\n\n$url\n\nനിങ്ങൾ വിശ്വസിക്കുന്ന ഉറവിടങ്ങളിൽ നിന്ന് മാത്രം ശേഖരണങ്ങൾ ചേർക്കുക.';
  }

  @override
  String get errorGettingAnilistData =>
      'AniList-ൽ നിന്ന് ഡാറ്റ എടുക്കുന്നതിൽ പിശക്.';

  @override
  String get navInfo => 'വിവരം';

  @override
  String get navComments => 'കമന്റുകൾ';

  @override
  String get playerNotAvailable => 'പ്ലെയർ ഇതുവരെ ലഭ്യമല്ല';

  @override
  String deepLinkInitialError(String error) {
    return 'ആദ്യ ഡീപ് ലിങ്ക് എടുക്കുന്നതിൽ പിശക്: $error';
  }

  @override
  String deepLinkOpenError(String error) {
    return 'ലിങ്ക് തുറക്കുന്നതിൽ പിശക്: $error';
  }

  @override
  String linkCantBeOpened(String link) {
    return 'ഈ ലിങ്ക് തുറക്കാനാവില്ല: $link';
  }

  @override
  String linkOpenError(String error) {
    return 'ലിങ്ക് തുറക്കുന്നതിൽ പിശക്: $error';
  }

  @override
  String get progress => 'പ്രോഗ്രസ്';

  @override
  String get notes => 'നോട്ടുകൾ';

  @override
  String serviceNotFound(String id) {
    return '\"$id\" സർവീസ് കണ്ടില്ല';
  }

  @override
  String get glassEffectEnabled => 'ഗ്ലാസ് ഇഫക്റ്റ് ഓൺ ആക്കി';

  @override
  String get glassEffectDisabled => 'ഗ്ലാസ് ഇഫക്റ്റ് ഓഫ് ആക്കി';

  @override
  String get materialYouEnabled => 'Material You ഓൺ ആക്കി';

  @override
  String get materialYouDisabled => 'Material You ഓഫ് ആക്കി';

  @override
  String get darkModeEnabled => 'ഡാർക്ക് മോഡ് ഓൺ ആക്കി';

  @override
  String get darkModeDisabled => 'ഡാർക്ക് മോഡ് ഓഫ് ആക്കി';

  @override
  String get animeList => 'അനിമെ ലിസ്റ്റ്';

  @override
  String get mangaList => 'മംഗ ലിസ്റ്റ്';

  @override
  String ownerAnimeList(String owner) {
    return '$owner-ന്റെ അനിമെ ലിസ്റ്റ്';
  }

  @override
  String ownerMangaList(String owner) {
    return '$owner-ന്റെ മംഗ ലിസ്റ്റ്';
  }

  @override
  String get loadingList => 'ലിസ്റ്റ് ലോഡ് ചെയ്യുന്നു';

  @override
  String get earlier => 'മുമ്പത്തേത്';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ദിവസം മുമ്പ്',
      one: '1 ദിവസം മുമ്പ്',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മണിക്കൂർ മുമ്പ്',
      one: '1 മണിക്കൂർ മുമ്പ്',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മിനിറ്റ് മുമ്പ്',
      one: '1 മിനിറ്റ് മുമ്പ്',
    );
    return '$_temp0';
  }

  @override
  String minutesAgoShort(int count) {
    return '$countമി മുമ്പ്';
  }

  @override
  String hoursAgoShort(int count) {
    return '$countമ മുമ്പ്';
  }

  @override
  String daysAgoShort(int count) {
    return '$countദി മുമ്പ്';
  }

  @override
  String weeksAgoShort(int count) {
    return '$countആ മുമ്പ്';
  }

  @override
  String get couldntLoadSource => 'ഈ സോഴ്സ് ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get followers => 'ഫോളോവർമാർ';

  @override
  String couldntLoadTitle(String title) {
    return '$title ലോഡ് ചെയ്യാനായില്ല';
  }

  @override
  String userTitle(String name, String title) {
    return '$name · $title';
  }

  @override
  String get couldntLoadProfile => 'ഈ പ്രൊഫൈൽ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get profile => 'പ്രൊഫൈൽ';

  @override
  String get feed => 'ഫീഡ്';

  @override
  String get stats => 'സ്റ്റാറ്റ്സ്';

  @override
  String get received => 'ലഭിച്ചത്';

  @override
  String get sent => 'അയച്ചത്';

  @override
  String get global => 'ഗ്ലോബൽ';

  @override
  String get couldntLoadPage => 'ഈ പേജ് ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get couldntLoadAllDetails => 'എല്ലാ വിശദാംശങ്ങളും ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get series => 'സീരീസ്';

  @override
  String get studios => 'സ്റ്റുഡിയോകൾ';

  @override
  String get users => 'യൂസർമാർ';

  @override
  String repositoriesTitle(String type) {
    return '$type റിപ്പോസിറ്ററികൾ';
  }

  @override
  String get repositoryUrl => 'റിപ്പോസിറ്ററി URL';

  @override
  String get downloadingRepository => 'റിപ്പോസിറ്ററി ഡൗൺലോഡ് ചെയ്യുന്നു…';

  @override
  String get noRepositories => 'റിപ്പോസിറ്ററികൾ ചേർത്തിട്ടില്ല';

  @override
  String repoExtensionsCount(String count) {
    return '$count എക്സ്റ്റൻഷനുകൾ';
  }

  @override
  String get searchExtensions => 'എക്സ്റ്റൻഷനുകൾ തിരയൂ...';

  @override
  String deletePluginTitle(String name) {
    return '$name ഡിലീറ്റ് ചെയ്യണോ?';
  }

  @override
  String get deletePluginMessage => 'ഈ പ്ലഗിൻ ഡിലീറ്റ് ചെയ്യണമെന്ന് ഉറപ്പാണോ?';

  @override
  String pluginDeleted(String name) {
    return '$name ഡിലീറ്റ് ചെയ്തു';
  }

  @override
  String pluginNotInRepo(String name) {
    return '$name കോൺഫിഗർ ചെയ്ത റിപ്പോയിൽ ലഭ്യമല്ല';
  }

  @override
  String get pluginFetchFailed => 'പ്ലഗിൻ വിവരം എടുക്കാനായില്ല';

  @override
  String installPluginTitle(String name) {
    return '$name ഇൻസ്റ്റാൾ ചെയ്യൂ';
  }

  @override
  String get installedState => 'ഇൻസ്റ്റാൾ ചെയ്തത്';

  @override
  String updatePluginTitle(String name) {
    return '$name അപ്ഡേറ്റ് ചെയ്യുക';
  }

  @override
  String get errorLabel => 'പിശക്:';

  @override
  String get stackTraceDetails => 'വിശദാംശങ്ങൾ (സ്റ്റാക്ക് ട്രേസ്)';

  @override
  String get shareLogFile => 'ലോഗ് ഫയൽ ഷെയർ ചെയ്യൂ';

  @override
  String get copyLogs => 'ലോഗുകൾ കോപ്പി ചെയ്യൂ';

  @override
  String noListToEdit(String service) {
    return '$service-ൽ എഡിറ്റ് ചെയ്യാൻ ലിസ്റ്റ് ഇല്ല';
  }

  @override
  String get couldNotReadFile => 'ആ ഫയൽ വായിക്കാനായില്ല';

  @override
  String importedSummary(int anime, int manga) {
    return '$anime അനിമെയും $manga മംഗയും ഇമ്പോർട്ട് ചെയ്തു';
  }

  @override
  String alreadyThere(int count) {
    return ' · $count എണ്ണം നേരത്തേ ഉണ്ട്';
  }

  @override
  String get airingNow => 'ഇപ്പോൾ സംപ്രേഷണം ചെയ്യുന്നു';

  @override
  String get topRatedMovies => 'ടോപ്പ് റേറ്റഡ് സിനിമകൾ';

  @override
  String get koreanDramas => 'കൊറിയൻ ഡ്രാമകൾ';

  @override
  String get chineseDramas => 'ചൈനീസ് ഡ്രാമകൾ';

  @override
  String get japaneseDramas => 'ജാപ്പനീസ് ഡ്രാമകൾ';

  @override
  String get thaiDramas => 'തായ് ഡ്രാമകൾ';

  @override
  String get turkishDramas => 'ടർക്കിഷ് ഡ്രാമകൾ';

  @override
  String get miniSeries => 'മിനി സീരീസ്';

  @override
  String get topRatedShows => 'ടോപ്പ് റേറ്റഡ് ഷോകൾ';

  @override
  String get recommendedSection => 'ശുപാർശ ചെയ്തത്';

  @override
  String get syncRow => 'ലിസ്റ്റുകൾ സിങ്ക് ചെയ്യൂ';

  @override
  String get syncRowDesc =>
      'ഒരു സർവീസിന്റെ ലിസ്റ്റ് നിന്റെ മറ്റ് അക്കൗണ്ടുകളിലേക്ക് പകർത്തൂ';

  @override
  String get syncTitle => 'സിങ്ക്';

  @override
  String get syncMainService => 'മെയിൻ സർവീസ്';

  @override
  String get syncMainServiceDesc =>
      'അതിന്റെ ലിസ്റ്റാണ് അടിസ്ഥാനം; സൈൻ ഇൻ ചെയ്ത മറ്റെല്ലാ സർവീസുകളും അതിനോട് ചേരുംവിധം അപ്ഡേറ്റ് ചെയ്യും';

  @override
  String get syncAuto => 'ഓട്ടോ സിങ്ക്';

  @override
  String get syncAutoDesc =>
      'ആപ്പ് തുറക്കുമ്പോഴും ഓരോ 30 മിനിറ്റിലും ബാക്ക്ഗ്രൗണ്ടിൽ ഫെച്ച് ചെയ്ത് സിങ്ക് ചെയ്യൂ';

  @override
  String get syncAddMissing => 'ഇല്ലാത്ത എൻട്രികൾ ചേർക്കൂ';

  @override
  String get syncAddMissingDesc =>
      'മറ്റേ സർവീസിൽ ഇതുവരെ ഇല്ലാത്ത എൻട്രികളും ചേർക്കൂ';

  @override
  String get syncDelete => 'പ്രധാന സേവനത്തിന് ഇല്ലാത്തത് ഇല്ലാതാക്കുക';

  @override
  String get syncDeleteDesc =>
      'പ്രധാന ലിസ്റ്റിൽ ഇല്ലാത്ത മറ്റ് സേവനങ്ങളിൽ നിന്നുള്ള എൻട്രികൾ നീക്കം ചെയ്യുക. ഒരു ശീർഷകവുമായി പൊരുത്തപ്പെടുത്താൻ കഴിയുന്ന എൻട്രികൾ മാത്രമേ നീക്കം ചെയ്യപ്പെടുകയുള്ളൂ, അതിനാൽ Simkl സിനിമകളും പരമ്പരകളും പോലെയുള്ള കാര്യങ്ങൾ നിലനിൽക്കും';

  @override
  String get syncDeleteTitle => 'എൻട്രികൾ ഇല്ലാതാക്കണോ?';

  @override
  String syncDeleteConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എൻട്രികൾ',
      one: '1 എൻട്രി',
    );
    return '$_temp0 നിങ്ങളുടെ പ്രധാന ലിസ്റ്റിൽ ഇല്ലാത്തവ മറ്റ് സേവനങ്ങളിൽ നിന്ന് ഇല്ലാതാക്കും. ഇത് പഴയപടിയാക്കാനാകില്ല.';
  }

  @override
  String get syncDeleteAction => 'ഇല്ലാതാക്കുക';

  @override
  String get syncToDelete => 'ഇല്ലാതാക്കാൻ';

  @override
  String get syncDeletedNote => 'ഇല്ലാതാക്കും';

  @override
  String get syncOnlyForward => 'കൂടുതൽ പ്രോഗ്രസ് നിലനിർത്തൂ';

  @override
  String get syncOnlyForwardDesc =>
      'മുന്നിലുള്ള സർവീസിന്റെ പ്രോഗ്രസ് കുറയ്ക്കരുത്';

  @override
  String get animePlanetWontWatch => 'കാണില്ല';

  @override
  String get animePlanetWontRead => 'വായിക്കില്ല';

  @override
  String get animePlanetNewList => 'പുതിയ പട്ടികയുടെ പേര്';

  @override
  String get syncPrivate => 'സ്വകാര്യ എൻട്രികൾ';

  @override
  String get syncPrivateDesc =>
      'നിങ്ങൾ സ്വകാര്യമായി സൂക്ഷിക്കുന്ന എൻട്രികളുമായി എന്തുചെയ്യണം. ഒരു സ്വകാര്യ ഓപ്ഷനുള്ള ഒരു സേവനം അവരെ സ്വകാര്യമാക്കുന്നു; മറ്റുള്ളവർ അത് പരസ്യമായി കാണിക്കും';

  @override
  String get syncPrivateModeAsk => 'ചോദിക്കുക';

  @override
  String get syncPrivateModeSync => 'അവ സമന്വയിപ്പിക്കുക';

  @override
  String get syncPrivateModeSkip => 'അവരെ ഒഴിവാക്കുക';

  @override
  String get syncPrivateTitle => 'സ്വകാര്യ എൻട്രികൾ';

  @override
  String syncPrivateAsk(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എൻട്രികൾ സ്വകാര്യമാണ്',
      one: '1 എൻട്രി സ്വകാര്യമാണ്',
    );
    return '$_temp0. ഒരു സ്വകാര്യ ഓപ്‌ഷനുള്ള സേവനങ്ങൾ (അനിലിസ്റ്റ്, കിറ്റ്‌സു, മംഗബാക്ക) സ്വകാര്യമായി ലഭിക്കും; മറ്റ് സേവനങ്ങൾക്ക് സ്വകാര്യ ഓപ്ഷനുകളൊന്നുമില്ല, അവ പരസ്യമായി കാണിക്കും. അവയെ സമന്വയിപ്പിക്കണോ? നിങ്ങളുടെ ഉത്തരം ഓർക്കുന്നു; സമന്വയ ഓപ്ഷനുകൾക്ക് കീഴിൽ അത് മാറ്റുക.';
  }

  @override
  String get syncPrivateInclude => 'അവ സമന്വയിപ്പിക്കുക';

  @override
  String get syncPrivateSkip => 'അവരെ ഒഴിവാക്കുക';

  @override
  String get syncFetch => 'ഫെച്ച്';

  @override
  String get syncFetchAgain => 'വീണ്ടും ഫെച്ച് ചെയ്യൂ';

  @override
  String get syncAll => 'എല്ലാം സിങ്ക് ചെയ്യൂ';

  @override
  String get syncStop => 'നിർത്തൂ';

  @override
  String get syncResume => 'തുടരൂ';

  @override
  String get syncNothingToSync => 'ഈ തരത്തിന് ഈ സർവീസ് സിങ്ക് ചെയ്യാനാവില്ല';

  @override
  String get syncNoTargets => 'സിങ്ക് ചെയ്യാൻ മറ്റൊരു സർവീസിൽ സൈൻ ഇൻ ചെയ്യൂ';

  @override
  String get syncLoadingMap => 'ഐഡി മാപ്പിംഗ് ലോഡ് ചെയ്യുന്നു';

  @override
  String get syncComparing => 'ലിസ്റ്റുകൾ താരതമ്യം ചെയ്യുന്നു';

  @override
  String get syncIntro =>
      'ഒരു മെയിൻ സർവീസ് തിരഞ്ഞെടുത്ത് ഫെച്ച് അമർത്തൂ. ഓരോ സർവീസിൽ നിന്നും നിന്റെ ലിസ്റ്റ് ഒരു തവണ എടുത്ത് മെയിനുമായി താരതമ്യം ചെയ്യും.';

  @override
  String get syncStateSynced => 'സിങ്ക് ആയി';

  @override
  String get syncStateOutdated => 'സിങ്ക് അല്ല';

  @override
  String get syncStateMissing => 'ലിസ്റ്റിൽ ഇല്ല';

  @override
  String get syncStateUnmapped => 'ചേരുന്നില്ല';

  @override
  String syncPaused(String time) {
    return 'റേറ്റ് ലിമിറ്റിനായി കാത്തിരിക്കുന്നു, $time കഴിഞ്ഞ് തുടരും';
  }

  @override
  String syncOnlyIn(int count, String name) {
    return '$count എണ്ണം $name-ൽ മാത്രം, തൊടാതെ വിട്ടു';
  }

  @override
  String syncProgressOf(int done, int total) {
    return '$total-ൽ $done';
  }

  @override
  String get syncNothingHere => 'കാണിക്കാൻ ഒന്നുമില്ല';

  @override
  String syncLimits(int used, int max, String window) {
    return 'ഈ $window $max-ൽ $used റിക്വസ്റ്റുകൾ ഉപയോഗിച്ചു';
  }

  @override
  String get syncMinute => 'മിനിറ്റ്';

  @override
  String get syncDay => 'ദിവസം';

  @override
  String get syncNotInList => 'ഇതുവരെ ലിസ്റ്റിൽ ഇല്ല';

  @override
  String get syncCleared => 'പ്ലാൻ ക്ലിയർ ചെയ്തു';

  @override
  String get syncClear => 'ക്ലിയർ';

  @override
  String get syncOptions => 'ഓപ്ഷനുകൾ';

  @override
  String get syncShared => 'മറ്റൊരു ഐറ്റവുമായി എൻട്രി പങ്കിടുന്നു';

  @override
  String syncNotFound(String service) {
    return '$service-ൽ കണ്ടില്ല';
  }

  @override
  String syncService(String service, int count) {
    return '$service സിങ്ക് ചെയ്യൂ ($count)';
  }

  @override
  String get syncOnEdit => 'മാറ്റങ്ങൾ ഉടൻ സിങ്ക് ചെയ്യൂ';

  @override
  String get syncOnEditDesc =>
      'ഓരോ പ്രോഗ്രസ് അപ്ഡേറ്റും ലിസ്റ്റ് എഡിറ്റും സൈൻ ഇൻ ചെയ്ത മറ്റ് സർവീസുകളിലേക്ക് ഉടൻ അയയ്ക്കൂ';

  @override
  String syncRemoved(String services) {
    return '$services ൽ നിന്ന് നീക്കം ചെയ്തു';
  }

  @override
  String syncPushed(String services) {
    return '$services-ലേക്ക് സിങ്ക് ചെയ്തു';
  }

  @override
  String syncPushFailed(String service, String error) {
    return '$service: $error';
  }

  @override
  String get syncRateLimited =>
      'റേറ്റ് ലിമിറ്റ് ആയി, അൽപ്പം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കൂ';

  @override
  String get syncAhead => 'ഏതാണോ മുന്നിൽ അത്';

  @override
  String get syncAheadDesc =>
      'ടു-വേ: ഓരോ ടൈറ്റിലിനും ഏറ്റവും മുന്നിലുള്ള എൻട്രി ജയിക്കുകയും നിന്റെ മറ്റ് എല്ലാ സർവീസുകളിലേക്കും പകർത്തുകയും ചെയ്യും';

  @override
  String syncAheadFrom(String service) {
    return '$service-ൽ നിന്ന്';
  }

  @override
  String get syncConfirm => 'സിങ്ക് ചെയ്യുംമുമ്പ് പരിശോധിക്കൂ';

  @override
  String get syncConfirmDesc =>
      'എല്ലാം സിങ്ക് ചെയ്യുമ്പോൾ എന്തൊക്കെ മാറും, എത്ര റിക്വസ്റ്റ് വേണം എന്ന് കാണിക്കൂ';

  @override
  String get syncPreviewTitle => 'സിങ്ക് ചെയ്യാൻ റെഡി';

  @override
  String syncPreviewLine(int updates, int adds) {
    return '$updates അപ്ഡേറ്റുകൾ, $adds ചേർക്കാൻ';
  }

  @override
  String syncPreviewRequests(int count) {
    return 'ഏകദേശം $count റിക്വസ്റ്റുകൾ';
  }

  @override
  String syncPreviewLookups(int count) {
    return '$count ഐഡികൾക്ക് ആദ്യം ലുക്കപ്പ് വേണം';
  }

  @override
  String get syncPreviewNothing => 'മാറ്റാൻ ഒന്നുമില്ല';

  @override
  String get syncStart => 'തുടങ്ങൂ';

  @override
  String get syncRetry => 'വീണ്ടും ശ്രമിക്കൂ';

  @override
  String get syncSkip => 'ഈ ഐറ്റം ഒഴിവാക്കൂ';

  @override
  String get syncInclude => 'ഈ ഐറ്റം വീണ്ടും ഉൾപ്പെടുത്തൂ';

  @override
  String get syncSkippedLabel => 'ഒഴിവാക്കി';

  @override
  String get syncChanges => 'വ്യത്യാസങ്ങൾ';

  @override
  String get syncChangeStatus => 'സ്റ്റാറ്റസ്';

  @override
  String get syncChangeProgress => 'പ്രോഗ്രസ്';

  @override
  String get syncChangeScore => 'സ്കോർ';

  @override
  String get syncChangeDates => 'തീയതികൾ';

  @override
  String get syncChangeRepeat => 'റീവാച്ച് എണ്ണം';

  @override
  String get syncFailedReason => 'എന്തുകൊണ്ട് പരാജയപ്പെട്ടു';

  @override
  String get syncSkippedHint =>
      'ഒഴിവാക്കിയ ഐറ്റങ്ങളെ വീണ്ടും ഫെച്ച് ചെയ്താലും തൊടില്ല';

  @override
  String get commentsRules => 'കമന്റിംഗ് നിയമങ്ങൾ';

  @override
  String get commentsRulesBody =>
      'ഏതെങ്കിലും നിയമം ലംഘിച്ചാൽ പുറത്താകും\n\n1. വംശീയതയോ വിവേചനമോ വിദ്വേഷ പ്രസംഗമോ പാടില്ല\n2. സ്പാമിംഗോ സ്വയം പ്രമോഷനോ പാടില്ല\n3. NSFW കണ്ടന്റ് ഒരിക്കലും പാടില്ല\n4. ഇംഗ്ലീഷ് മാത്രം, ഒഴിവില്ല\n5. ആൾമാറാട്ടം, ശല്യപ്പെടുത്തൽ, അധിക്ഷേപം പാടില്ല\n6. നിയമവിരുദ്ധ കണ്ടന്റോ ഏതെങ്കിലും ഫാൻഡത്തോടുള്ള കടുത്ത അനാദരവോ പാടില്ല\n7. റിപ്പോസിറ്ററികളോ എക്സ്റ്റൻഷനുകളോ ചോദിക്കുകയോ ഷെയർ ചെയ്യുകയോ ചെയ്യരുത്\n8. സ്പോയിലർ ടാഗും മുന്നറിയിപ്പും സഹിതം മാത്രം\n9. പ്രായപൂർത്തിയാകാത്ത കഥാപാത്രങ്ങളെക്കുറിച്ച് ലൈംഗികമോ അനുചിതമോ ആയ കമന്റുകൾ പാടില്ല\n10. തെറ്റാണെങ്കിൽ പോസ്റ്റ് ചെയ്യരുത്!';

  @override
  String get commentsRulesAccept => 'മനസ്സിലായി';

  @override
  String get commentsSortNewest => 'ഏറ്റവും പുതിയത്';

  @override
  String get commentsSortOldest => 'ഏറ്റവും പഴയത്';

  @override
  String get commentsSortHighest => 'ഉയർന്ന റേറ്റിംഗ്';

  @override
  String get commentsSortLowest => 'കുറഞ്ഞ റേറ്റിംഗ്';

  @override
  String commentsEpisodeShort(int number) {
    return 'എപ് $number';
  }

  @override
  String commentsChapterShort(int number) {
    return 'ചാപ് $number';
  }

  @override
  String get commentsFilterEpisodeTitle => 'എപ്പിസോഡ് അനുസരിച്ച് ഫിൽട്ടർ';

  @override
  String get commentsFilterChapterTitle => 'ചാപ്റ്റർ അനുസരിച്ച് ഫിൽട്ടർ';

  @override
  String get commentsFilterTagTitle =>
      'ഒരു എപ്പിസോഡ് അല്ലെങ്കിൽ ചാപ്റ്റർ നമ്പർ നൽകൂ';

  @override
  String get commentsFilterHint => 'നമ്പർ';

  @override
  String get commentsFilterApply => 'ഫിൽട്ടർ';

  @override
  String get commentsFilterClear => 'എല്ലാം കാണിക്കൂ';

  @override
  String get commentsPlaceholder => 'ഒരു കമന്റ് ചേർക്കൂ…';

  @override
  String commentsReplyingTo(String name) {
    return '$name-ന് മറുപടി നൽകുന്നു';
  }

  @override
  String get commentsSend => 'അയയ്ക്കൂ';

  @override
  String get commentsTagButton => 'ടാഗ്';

  @override
  String commentsTagTitle(String label) {
    return 'ടാഗ് $label (ഓപ്ഷണൽ)';
  }

  @override
  String get commentsTagEpisode => 'എപ്പിസോഡ്';

  @override
  String get commentsTagChapter => 'ചാപ്റ്റർ';

  @override
  String commentsTagRange(int total) {
    return '1–$total';
  }

  @override
  String commentsTagNumber(String label) {
    return '$label നമ്പർ';
  }

  @override
  String commentsTagTooHigh(int total) {
    return 'ടാഗ് ആകെ എണ്ണത്തിൽ ($total) കൂടരുത്';
  }

  @override
  String get commentsNoTag => 'ടാഗ് ഇല്ല';

  @override
  String get commentsSpoiler => 'സ്പോയിലർ';

  @override
  String get commentsGif => 'GIF';

  @override
  String get commentsGifSearch => 'GIF തിരയൂ';

  @override
  String get commentsGifEmpty => 'GIF ഒന്നും കണ്ടില്ല';

  @override
  String get commentsEmptyText => 'കമന്റ് ശൂന്യമാകരുത്';

  @override
  String get commentsBannedYou =>
      'നിനക്ക് കമന്റ് ചെയ്യുന്നതിൽ നിന്ന് വിലക്കുണ്ട്';

  @override
  String get commentsEdited => 'കമന്റ് എഡിറ്റ് ചെയ്തു';

  @override
  String get commentsDeleted => 'കമന്റ് ഡിലീറ്റ് ചെയ്തു';

  @override
  String get commentsDeletedPlaceholder => '[ഡിലീറ്റ് ചെയ്തത്]';

  @override
  String get commentsReported => 'കമന്റ് റിപ്പോർട്ട് ചെയ്തു';

  @override
  String get commentsUserBanned => 'യൂസറെ ബാൻ ചെയ്തു';

  @override
  String get commentsReport => 'റിപ്പോർട്ട്';

  @override
  String get commentsReportAsk =>
      'ഈ കമന്റ് മോഡറേറ്റർമാർക്ക് റിപ്പോർട്ട് ചെയ്യണോ?';

  @override
  String get commentsDelete => 'ഡിലീറ്റ്';

  @override
  String get commentsDeleteAsk =>
      'ഈ കമന്റ് എല്ലാവർക്കും വേണ്ടി നീക്കം ചെയ്യപ്പെടും.';

  @override
  String get commentsBan => 'ബാൻ';

  @override
  String get commentsBanAsk =>
      'ഈ യൂസറെ കമന്റ് ചെയ്യുന്നതിൽ നിന്ന് ബാൻ ചെയ്യണോ?';

  @override
  String get commentsCopy => 'കോപ്പി';

  @override
  String get commentsViewReply => '1 മറുപടി കാണൂ';

  @override
  String commentsViewReplies(int count) {
    return '$count മറുപടികൾ കാണൂ';
  }

  @override
  String get commentsHideReplies => 'മറുപടികൾ മറയ്ക്കൂ';

  @override
  String get commentsLoadMore => 'കൂടുതൽ കമന്റുകൾ ലോഡ് ചെയ്യൂ';

  @override
  String get commentsEmpty => 'ഇതുവരെ കമന്റുകൾ ഇല്ല. ആദ്യം നീ ആകൂ!';

  @override
  String get commentsEmptyFiltered => 'ഈ ഫിൽട്ടറിന് കമന്റുകൾ ഇല്ല';

  @override
  String get commentsSignIn =>
      'കമന്റുകൾ വായിക്കാനും എഴുതാനും AniList-ൽ സൈൻ ഇൻ ചെയ്യൂ';

  @override
  String get commentsSignInMessage =>
      'കമന്റുകൾ എല്ലാ സർവീസുകളിലും പൊതുവാണ്, നിന്റെ AniList അക്കൗണ്ട് ഉപയോഗിക്കുന്നു.';

  @override
  String get commentsUnavailable => 'ഈ ടൈറ്റിലിന് കമന്റുകൾ ലഭ്യമല്ല';

  @override
  String get commentsUnavailableMessage =>
      'ഇത് ഒരു AniList എൻട്രിയുമായി ചേർക്കാനായില്ല.';

  @override
  String get commentsDisabled => 'കമന്റുകൾ ഓഫാണ്';

  @override
  String get commentsDisabledMessage =>
      'സെറ്റിംഗ്സ് › പൊതുവായത് എന്നതിൽ നിന്ന് വീണ്ടും ഓണാക്കാം.';

  @override
  String get commentsOffline => 'കമന്റുകൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get commentsSingleTitle => 'ഒരു കമന്റ് കാണിക്കുന്നു';

  @override
  String get commentsShowAll => 'എല്ലാ കമന്റുകളും കാണിക്കൂ';

  @override
  String get commentsSettingsHeader => 'കമന്റുകൾ';

  @override
  String get commentsSettingEnabled => 'കമന്റുകൾ';

  @override
  String get commentsSettingEnabledDesc =>
      'ടൈറ്റിലുകളിൽ കമന്റ്സ് ടാബ് കാണിക്കൂ, നിന്റെ AniList അക്കൗണ്ട് ഉപയോഗിച്ച് കമന്റ് സെർവറിൽ സൈൻ ഇൻ ചെയ്യൂ';

  @override
  String get commentsSettingAlerts => 'മറുപടി നോട്ടിഫിക്കേഷനുകൾ';

  @override
  String get commentsSettingAlertsDesc =>
      'എന്റെ കമന്റുകൾക്ക് ആരെങ്കിലും മറുപടി തന്നാൽ അറിയിക്കൂ';

  @override
  String get commentsNoticeReplyTitle => 'കമന്റിന് പുതിയ മറുപടി';

  @override
  String commentsNoticeReply(String name) {
    return '$name നിന്റെ കമന്റിന് മറുപടി നൽകി';
  }

  @override
  String get commentsNoticeWarningTitle => 'നിനക്ക് ഒരു മുന്നറിയിപ്പ് കിട്ടി';

  @override
  String get commentsNoticeWarning => 'കമന്റുകളിൽ കുറച്ചുകൂടി ശ്രദ്ധിക്കൂ';

  @override
  String get commentsNoticeUpdateTitle => 'Dantotsu-വിൽ നിന്നുള്ള അപ്ഡേറ്റ്';

  @override
  String get barcodeTitle => 'ബാർകോഡ് സ്കാൻ ചെയ്യൂ';

  @override
  String get barcodeTooltip => 'ബാർകോഡ് നോക്കി മംഗയോ നോവലോ കണ്ടെത്തൂ';

  @override
  String get barcodeIntro =>
      'വോള്യത്തിന്റെ പിൻഭാഗത്തെ ബാർകോഡിലേക്ക് ക്യാമറ പിടിക്കൂ, അല്ലെങ്കിൽ ISBN ടൈപ്പ് ചെയ്യൂ.';

  @override
  String get barcodeIntroManual =>
      'വോള്യത്തിന്റെ പിൻഭാഗത്ത് ബാർകോഡിന് മുകളിൽ അച്ചടിച്ച ISBN ടൈപ്പ് ചെയ്യൂ.';

  @override
  String get barcodeIsbnHint => 'ISBN';

  @override
  String get barcodeInvalid => 'അത് സാധുവായ ISBN അല്ല';

  @override
  String barcodeNotFound(String isbn) {
    return '$isbn-ന് പുസ്തകം കണ്ടില്ല';
  }

  @override
  String get barcodeCameraDenied =>
      'ക്യാമറ ലഭ്യമല്ല. ക്യാമറ ആക്സസ് അനുവദിക്കൂ, അല്ലെങ്കിൽ ISBN ടൈപ്പ് ചെയ്യൂ.';

  @override
  String get themesTitle => 'ഓപ്പണിംഗുകളും എൻഡിംഗുകളും';

  @override
  String get themesPlayVideo => 'വീഡിയോ പ്ലേ ചെയ്യൂ';

  @override
  String get themesPlayAudio => 'ഓഡിയോ മാത്രം പ്ലേ ചെയ്യൂ';

  @override
  String get themesOpenSite => 'AnimeThemes-ൽ തുറക്കൂ';

  @override
  String get themesCredit => 'AnimeThemes-ൽ നിന്നുള്ള തീമുകൾ';

  @override
  String get themesVersions => 'വേർഷനുകൾ';

  @override
  String get sauceTitle => 'സോഴ്സ് കണ്ടെത്തൂ';

  @override
  String get sauceIntro =>
      'ഒരു മംഗ പേജോ ആർട്ട്‌വർക്കോ അപ്ലോഡ് ചെയ്യൂ, അല്ലെങ്കിൽ അതിന്റെ ലിങ്ക് പേസ്റ്റ് ചെയ്യൂ, അത് എവിടെ നിന്നാണെന്ന് കണ്ടെത്താം.';

  @override
  String get sauceKeyTitle => 'SauceNAO API കീ';

  @override
  String get sauceKeyHint => 'ഓപ്ഷണൽ, പ്രതിദിന തിരയൽ പരിധി കൂട്ടും';

  @override
  String get sauceKeyDesc => 'saucenao.com/user.php-ൽ നിന്ന് സൗജന്യ കീ എടുക്കൂ';

  @override
  String get sauceOpen => 'സോഴ്സ് തുറക്കൂ';

  @override
  String get sauceCredit => 'SauceNAO നൽകുന്ന ഇമേജ് സെർച്ച്';

  @override
  String get sauceEmpty => 'ചേരുന്നത് കണ്ടില്ല';

  @override
  String get sauceTooltip =>
      'ഒരു മംഗ പേജിന്റെയോ ആർട്ട്‌വർക്കിന്റെയോ സോഴ്സ് കണ്ടെത്തൂ';

  @override
  String get trendzTitle => 'അനിമെ ചാർട്ടുകൾ';

  @override
  String get trendzAnime => 'അനിമെ';

  @override
  String get trendzFemale => 'സ്ത്രീ കഥാപാത്രങ്ങൾ';

  @override
  String get trendzMale => 'പുരുഷ കഥാപാത്രങ്ങൾ';

  @override
  String get trendzCouple => 'കപ്പിൾസ്';

  @override
  String get trendzOpening => 'Opening themes';

  @override
  String get trendzEnding => 'Ending themes';

  @override
  String get trendzCredit => 'AniTrendz-ന്റെ പ്രതിവാര ചാർട്ടുകൾ';

  @override
  String get trendzNew => 'പുതിയത്';

  @override
  String get trendzEmpty => 'ചാർട്ട് ശൂന്യമാണ്';

  @override
  String get shareCard => 'ഷെയർ കാർഡ്';

  @override
  String get shareCardList => 'ലിസ്റ്റ് കാർഡ് ഷെയർ ചെയ്യൂ';

  @override
  String get shareCardSaved => 'കാർഡ് സേവ് ചെയ്തു';

  @override
  String get shareCardFailed => 'കാർഡ് ഉണ്ടാക്കാനായില്ല';

  @override
  String get shareCardListEmpty =>
      'നിന്റെ ലിസ്റ്റിൽ ഷെയർ ചെയ്യാൻ ഇതുവരെ ഒന്നുമില്ല';

  @override
  String get shareCardTop => 'എന്റെ ടോപ്പ് പിക്കുകൾ';

  @override
  String themesEpisodes(String eps) {
    return 'എപ്പിസോഡുകൾ $eps';
  }

  @override
  String sauceSimilarity(String percent) {
    return '$percent% മാച്ച്';
  }

  @override
  String trendzWeek(String week, String season) {
    return 'ആഴ്ച $week · $season';
  }

  @override
  String trendzVotes(String count) {
    return '$count വോട്ടുകൾ';
  }

  @override
  String trendzPeak(String rank) {
    return 'പീക്ക് #$rank';
  }

  @override
  String trendzWeeks(String count) {
    return 'ടോപ്പ് ടെന്നിൽ $count ആഴ്ച';
  }

  @override
  String get imageSearchTitle => 'ചിത്രം നോക്കി തിരയൂ';

  @override
  String get imageSearchTooltip => 'സ്ക്രീൻഷോട്ടിൽ നിന്ന് ഒരു അനിമെ കണ്ടെത്തൂ';

  @override
  String get imageSearchIntro =>
      'ഒരു സ്ക്രീൻഷോട്ട് എടുക്കൂ അല്ലെങ്കിൽ ഇമേജ് ലിങ്ക് പേസ്റ്റ് ചെയ്യൂ, ഏത് എപ്പിസോഡിലെ ഏത് നിമിഷമാണെന്ന് trace.moe കണ്ടെത്തും.';

  @override
  String get imageSearchPick => 'ചിത്രം തിരഞ്ഞെടുക്കൂ';

  @override
  String get imageSearchLinkHint => 'ഇമേജ് ലിങ്ക് പേസ്റ്റ് ചെയ്യൂ';

  @override
  String get imageSearchGo => 'തിരയൂ';

  @override
  String get imageSearchEmpty => 'ചേരുന്നത് കണ്ടില്ല';

  @override
  String get imageSearchAdult => '18+';

  @override
  String imageSearchEpisode(String number) {
    return 'എപ്പിസോഡ് $number';
  }

  @override
  String imageSearchAt(String time) {
    return '$time-ൽ';
  }

  @override
  String get imageSearchPreview => 'പ്രിവ്യൂ ക്ലിപ്പ്';

  @override
  String imageSearchSimilarity(int percent) {
    return '$percent% മാച്ച്';
  }

  @override
  String get imageSearchCredit => 'trace.moe നൽകുന്നത്';

  @override
  String get imageSearchOpenFailed => 'ഈ ടൈറ്റിൽ തുറക്കാനായില്ല';

  @override
  String get groups => 'ഗ്രൂപ്പുകൾ';

  @override
  String get groupsYours => 'നിന്റെ ഗ്രൂപ്പുകൾ';

  @override
  String get groupsPopular => 'ജനപ്രിയം';

  @override
  String get groupsNew => 'പുതിയത്';

  @override
  String get groupsFeatured => 'ഫീച്ചേഡ്';

  @override
  String get groupsSearch => 'ഗ്രൂപ്പുകൾ തിരയൂ';

  @override
  String get groupsAll => 'എല്ലാം';

  @override
  String get groupsEmpty => 'ഗ്രൂപ്പുകൾ ഒന്നും കണ്ടില്ല';

  @override
  String get groupsEmptyYours => 'നീ ഇതുവരെ ഒരു ഗ്രൂപ്പിലും ചേർന്നിട്ടില്ല';

  @override
  String get groupsSignIn => 'ചേർന്ന ഗ്രൂപ്പുകൾ കാണാൻ സൈൻ ഇൻ ചെയ്യൂ';

  @override
  String groupsMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count അംഗങ്ങൾ',
      one: '1 അംഗം',
    );
    return '$_temp0';
  }

  @override
  String get groupsJoin => 'ചേരൂ';

  @override
  String get groupsJoined => 'ചേർന്നു';

  @override
  String get groupsLeave => 'ഗ്രൂപ്പ് വിടൂ';

  @override
  String get groupsLeaveAsk =>
      'ഈ ഗ്രൂപ്പിലെ പോസ്റ്റുകൾ നിന്റെ ഫീഡിൽ ഇനി കാണില്ല.';

  @override
  String get groupsJoinFailed =>
      'ഈ ഗ്രൂപ്പിൽ ചേരാനായില്ല, ഇൻവൈറ്റ് മാത്രമായിരിക്കാം';

  @override
  String get groupsLeaveFailed => 'ഈ ഗ്രൂപ്പ് വിടാനായില്ല';

  @override
  String get groupsPosts => 'പോസ്റ്റുകൾ';

  @override
  String get groupsMembersTab => 'അംഗങ്ങൾ';

  @override
  String get groupsAbout => 'വിവരണം';

  @override
  String get groupsRules => 'നിയമങ്ങൾ';

  @override
  String get groupsPrivacyOpen => 'തുറന്നത്';

  @override
  String get groupsPrivacyRestricted => 'നിയന്ത്രിതം';

  @override
  String get groupsPrivacyClosed => 'അടച്ചത്';

  @override
  String get groupsAdult => '18+';

  @override
  String get groupsRoleAdmin => 'അഡ്മിൻ';

  @override
  String get groupsRoleMod => 'മോഡ്';

  @override
  String get groupsCouldntLoad => 'ഈ ഗ്രൂപ്പ് ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get groupsNewPost => 'ഗ്രൂപ്പിൽ പോസ്റ്റ് ചെയ്യൂ';

  @override
  String get groupsPostHint => 'ഗ്രൂപ്പുമായി എന്തെങ്കിലും ഷെയർ ചെയ്യൂ';

  @override
  String get groupsOpenInBrowser => 'ബ്രൗസറിൽ തുറക്കൂ';

  @override
  String get groupsCategory => 'കാറ്റഗറി';

  @override
  String get groupsLanguage => 'ഭാഷ';

  @override
  String get groupsCreated => 'ഉണ്ടാക്കിയത്';

  @override
  String groupsLeaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ലീഡർമാർ',
      one: '1 ലീഡർ',
    );
    return '$_temp0';
  }

  @override
  String get groupsPrivacy => 'സ്വകാര്യത';

  @override
  String get notificationsAll => 'എല്ലാം';

  @override
  String get notificationsAiring => 'എയറിംഗ്';

  @override
  String get notificationsMedia => 'പുതിയ ടൈറ്റിലുകൾ';

  @override
  String get notificationsReplies => 'മറുപടികൾ';

  @override
  String get notificationsMentions => 'മെൻഷനുകൾ';

  @override
  String get notificationsMessages => 'മെസ്സേജുകൾ';

  @override
  String get notificationsLikes => 'ലൈക്കുകൾ';

  @override
  String get notificationsFollows => 'ഫോളോകൾ';

  @override
  String get notificationsNoServices =>
      'സൈൻ ഇൻ ചെയ്ത ഒരു സർവീസിനും നോട്ടിഫിക്കേഷൻ ഇല്ല';

  @override
  String get notificationsNoServicesMessage =>
      'നോട്ടിഫിക്കേഷൻ അയയ്ക്കുന്ന ഒരു സർവീസിൽ സൈൻ ഇൻ ചെയ്താൽ അവ ഇവിടെ വരും.';

  @override
  String get notificationsEmptyKind => 'ഈ വിഭാഗത്തിൽ ഇതുവരെ ഒന്നുമില്ല';

  @override
  String get notificationsCommentsEmpty => 'കമന്റ് നോട്ടിഫിക്കേഷനുകൾ ഇല്ല';

  @override
  String get notificationsCommentsEmptyMessage =>
      'നിന്റെ കമന്റുകൾക്കുള്ള മറുപടികളും Dantotsu-വിൽ നിന്നുള്ള അറിയിപ്പുകളും ഇവിടെ വരും.';

  @override
  String get notificationsSettings => 'നോട്ടിഫിക്കേഷൻ സെറ്റിംഗ്സ്';

  @override
  String get notificationsPollTitle => 'പുതിയ നോട്ടിഫിക്കേഷനുകൾ പരിശോധിക്കൂ';

  @override
  String notificationsPollDesc(int minutes) {
    return 'ആപ്പ് തുറന്നിരിക്കുമ്പോൾ ഓരോ $minutes മിനിറ്റിലും';
  }

  @override
  String get notificationsNotifyAbout => 'ഇവയെക്കുറിച്ച് അറിയിക്കൂ';

  @override
  String get notificationsCommentsHeader => 'കമന്റ് നോട്ടിഫിക്കേഷനുകൾ';

  @override
  String systemNotificationsDescFor(String service) {
    return 'ആപ്പ് ഓടുമ്പോൾ വായിക്കാത്ത ഓരോ $service നോട്ടിഫിക്കേഷനും ഒരു സിസ്റ്റം നോട്ടിഫിക്കേഷൻ കാണിക്കൂ.';
  }

  @override
  String get notificationsTestSent => 'ടെസ്റ്റ് നോട്ടിഫിക്കേഷൻ അയച്ചു';

  @override
  String get notificationsTestDenied =>
      'Dartotsu-വിന് നോട്ടിഫിക്കേഷൻ അനുവദിച്ചിട്ടില്ല. സിസ്റ്റം സെറ്റിംഗ്സിൽ ഓണാക്കൂ.';

  @override
  String get notificationsTestHint =>
      'ടെസ്റ്റ് നോട്ടിഫിക്കേഷൻ അയയ്ക്കാൻ ലോങ് പ്രസ് ചെയ്യൂ';

  @override
  String get notificationsTestSample => 'ഇതൊരു ടെസ്റ്റ് നോട്ടിഫിക്കേഷനാണ്';

  @override
  String commentsNoticeReplyIn(String name, String media) {
    return '$name $media-ലെ നിന്റെ കമന്റിന് മറുപടി നൽകി';
  }

  @override
  String get imageSearchNotLink => 'ഇത് ഒരു ലിങ്ക് പോലെ തോന്നുന്നില്ല';

  @override
  String get imageSearchQuota => 'തിരയൽ ക്വാട്ട കഴിഞ്ഞു';

  @override
  String get imageSearchBusy =>
      'റിക്വസ്റ്റുകൾ കൂടുതലാണ്, അൽപ്പം കഴിഞ്ഞ് വീണ്ടും ശ്രമിക്കൂ';

  @override
  String imageSearchFailed(int code) {
    return 'തിരയൽ പരാജയപ്പെട്ടു ($code)';
  }

  @override
  String notificationsNewCount(int count) {
    return '$count പുതിയ നോട്ടിഫിക്കേഷനുകൾ';
  }

  @override
  String get reactionsTitle => 'റിയാക്ഷനുകൾ';

  @override
  String get reactionsNeedEntry =>
      'റിയാക്ട് ചെയ്യുംമുമ്പ് ഈ ടൈറ്റിൽ നിന്റെ ലിസ്റ്റിൽ ചേർക്കൂ';

  @override
  String get reactionsAdd => 'ഒരു റിയാക്ഷൻ ചേർക്കൂ';

  @override
  String get reactionsHint =>
      'നിനക്ക് എങ്ങനെ തോന്നി? (ചെറുതായും സ്പോയിലർ ഇല്ലാതെയും)';

  @override
  String get reactionsPost => 'പോസ്റ്റ്';

  @override
  String get reactionsFailed => 'റിയാക്ഷൻ അപ്ഡേറ്റ് ചെയ്യാനായില്ല';

  @override
  String get settingsWatch => 'കാണൂ & വായിക്കൂ';

  @override
  String get settingsWatchDesc =>
      'എപ്പിസോഡ് ലിസ്റ്റുകൾ, സോഴ്സ് മാച്ചിംഗ്, എപ്പിസോഡ് വിശദാംശങ്ങൾ';

  @override
  String get watchSettingsLayout => 'എപ്പിസോഡ് ലിസ്റ്റ്';

  @override
  String get watchSettingsSources => 'സോഴ്സുകൾ';

  @override
  String get watchSettingsMetadata => 'എപ്പിസോഡ് വിശദാംശങ്ങൾ';

  @override
  String get watchLayout => 'ലേഔട്ട്';

  @override
  String get watchListView => 'ലിസ്റ്റ്';

  @override
  String get watchGridView => 'ഗ്രിഡ്';

  @override
  String get watchCompactView => 'കോംപാക്റ്റ്';

  @override
  String get watchDefaultLayoutDesc =>
      'ഒരു ടൈറ്റിലിന് മാറ്റുന്നതുവരെ എപ്പിസോഡുകളും ചാപ്റ്ററുകളും എങ്ങനെ ക്രമീകരിക്കണം';

  @override
  String get watchChunkSize => 'റേഞ്ച് വലുപ്പം';

  @override
  String get watchChunkSizeDesc =>
      'ഓരോ റേഞ്ച് ടാബിലും എത്ര എപ്പിസോഡുകൾ അല്ലെങ്കിൽ ചാപ്റ്ററുകൾ';

  @override
  String get watchShowDescription => 'വിവരണങ്ങൾ കാണിക്കൂ';

  @override
  String get watchShowDescriptionDesc =>
      'ലിസ്റ്റ് ലേഔട്ടിൽ ഓരോ ടൈറ്റിലിനും താഴെ എപ്പിസോഡ് സംഗ്രഹം കാണിക്കൂ';

  @override
  String get watchShowFiller => 'ഫില്ലർ എപ്പിസോഡുകൾ കാണിക്കൂ';

  @override
  String get watchShowFillerDesc =>
      'ഫില്ലർ ആയി അടയാളപ്പെടുത്തിയ എപ്പിസോഡുകൾ മറയ്ക്കാൻ ഓഫ് ആക്കൂ';

  @override
  String get watchBlurUnwatched => 'സ്പോയിലർ തമ്പ്നെയിലുകൾ മറയ്ക്കൂ';

  @override
  String get watchBlurUnwatchedDesc =>
      'ഇതുവരെ കാണാത്ത എപ്പിസോഡുകളുടെ തമ്പ്നെയിൽ ബ്ലർ ചെയ്യൂ';

  @override
  String get watchResumeShelf => 'റെസ്യൂം ഷെൽഫ്';

  @override
  String get watchResumeShelfDesc => 'ഹോമിൽ റെസ്യൂം വരി കാണിക്കൂ';

  @override
  String get watchMarkOnLongPress =>
      'ലോങ് പ്രസ് ചെയ്താൽ പ്രോഗ്രസ് അടയാളപ്പെടുത്തും';

  @override
  String get watchMarkOnLongPressDesc =>
      'എപ്പിസോഡോ ചാപ്റ്ററോ ലോങ് പ്രസ് ചെയ്ത് കണ്ടത്/കാണാത്തത് ആയി അടയാളപ്പെടുത്തൂ';

  @override
  String get watchMatching => 'സോഴ്സ് മാച്ചിംഗ്';

  @override
  String get watchMatchingDesc =>
      '\"ഏറ്റവും അടുത്ത മാച്ച്\" ഏറ്റവും നല്ല തിരയൽ ഫലം എടുക്കും. \"കൃത്യമായ മാച്ച് മാത്രം\" ഏതാണ്ട് ഒരേ ടൈറ്റിൽ മാത്രം സ്വീകരിക്കും, ബാക്കി നീ തിരഞ്ഞെടുക്കാൻ വിടും.';

  @override
  String get watchMatchClosest => 'ഏറ്റവും അടുത്ത മാച്ച്';

  @override
  String get watchMatchExact => 'കൃത്യമായ മാച്ച് മാത്രം';

  @override
  String get watchMetadataDesc =>
      'എപ്പിസോഡ് ടൈറ്റിലുകൾ, സംഗ്രഹങ്ങൾ, തമ്പ്നെയിലുകൾ, സംപ്രേഷണ തീയതികൾ, ഫില്ലർ ഫ്ലാഗുകൾ എവിടെ നിന്ന് വരണം. മുൻഗണന നിശ്ചയിക്കാൻ വലിച്ചിടൂ; മൂല്യമുള്ള ആദ്യ സോഴ്സ് ജയിക്കും.';

  @override
  String get watchMetaAniZipDesc =>
      'എപ്പിസോഡ് ടൈറ്റിലുകൾ, സംഗ്രഹങ്ങൾ, സ്റ്റില്ലുകൾ, സംപ്രേഷണ തീയതികൾ';

  @override
  String get watchMetaKitsuDesc =>
      'എപ്പിസോഡ് ടൈറ്റിലുകൾ, വിവരണങ്ങൾ, തമ്പ്നെയിലുകൾ';

  @override
  String get watchMetaSimklDesc =>
      'എപ്പിസോഡ് ടൈറ്റിലുകൾ, വിവരണങ്ങൾ, സ്റ്റില്ലുകൾ, സംപ്രേഷണ തീയതികൾ';

  @override
  String get watchMetaAniListDesc =>
      'സ്ട്രീമിംഗ് എപ്പിസോഡ് ടൈറ്റിലുകൾ, തമ്പ്നെയിലുകൾ, എയറിംഗ് ഷെഡ്യൂൾ';

  @override
  String get watchMetaTenraiDesc =>
      'Tenrai വഴി MyAnimeList എപ്പിസോഡ് ടൈറ്റിലുകൾ, സംപ്രേഷണ തീയതികൾ, ഫില്ലർ, റീക്യാപ്പ് ഫ്ലാഗുകൾ';

  @override
  String get watchClearMetadata => 'എപ്പിസോഡ് വിശദാംശങ്ങൾ റിഫ്രഷ് ചെയ്യൂ';

  @override
  String get watchClearMetadataDesc =>
      'കാഷെ ചെയ്ത എപ്പിസോഡ് വിശദാംശങ്ങൾ മറക്കൂ, വീണ്ടും ഫെച്ച് ചെയ്യാം';

  @override
  String get watchMetadataCleared =>
      'എപ്പിസോഡ് വിശദാംശങ്ങൾ വീണ്ടും ഫെച്ച് ചെയ്യും';

  @override
  String watchEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എപ്പിസോഡുകൾ',
      one: '1 എപ്പിസോഡ്',
    );
    return '$_temp0';
  }

  @override
  String watchChapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ചാപ്റ്ററുകൾ',
      one: '1 ചാപ്റ്റർ',
    );
    return '$_temp0';
  }

  @override
  String watchEpisodeNumber(String number) {
    return 'എപ്പിസോഡ് $number';
  }

  @override
  String watchChapterNumber(String number) {
    return 'ചാപ്റ്റർ $number';
  }

  @override
  String get watchSearching => 'തിരയുന്നു…';

  @override
  String watchSearchingFor(String term) {
    return 'തിരയുന്നു: $term';
  }

  @override
  String watchSelected(String title) {
    return 'തിരഞ്ഞെടുത്തത്: $title';
  }

  @override
  String watchFound(String title) {
    return 'കണ്ടെത്തി: $title';
  }

  @override
  String get watchNothingFound => 'ഈ സോഴ്സിൽ ഒന്നും കണ്ടില്ല';

  @override
  String get watchSearchFailed => 'സോഴ്സ് തിരയൽ പരാജയപ്പെട്ടു';

  @override
  String get watchLoadFailed => 'ലിസ്റ്റ് ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get watchSignInToTrack => 'പ്രോഗ്രസ് ട്രാക്ക് ചെയ്യാൻ സൈൻ ഇൻ ചെയ്യൂ';

  @override
  String watchInstallSource(String action) {
    return '$action തുടങ്ങാൻ ഒരു എക്സ്റ്റൻഷൻ ഇൻസ്റ്റാൾ ചെയ്യൂ';
  }

  @override
  String get watchSourceMissing => 'ഈ സോഴ്സ് ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല';

  @override
  String get watchWrongTitle => 'ടൈറ്റിൽ മാറിപ്പോയോ?';

  @override
  String get watchSearchAgain => 'വീണ്ടും തിരയൂ';

  @override
  String watchSearchSource(String source) {
    return '$source തിരയൂ';
  }

  @override
  String get watchSource => 'സോഴ്സ്';

  @override
  String get sourceTags => 'ടാഗുകൾ';

  @override
  String get sourceTagsHint =>
      'ഈ ഉറവിടം എന്തിനുവേണ്ടിയാണെന്ന് ടാഗ് ചെയ്യുക. ഒരു ശീർഷകം അതിന് ആദ്യം ടാഗ് ചെയ്‌ത ഉറവിടങ്ങളെ പട്ടികപ്പെടുത്തുന്നു, തുടർന്ന് ടാഗ് ചെയ്യാത്തവ. 18+ ഉറവിടങ്ങൾ മുതിർന്നവർക്കുള്ള ശീർഷകങ്ങൾക്കായി മാത്രം കാണിക്കുന്നു.';

  @override
  String get sourceTagAnime => 'ആനിമേഷൻ';

  @override
  String get sourceTagMovies => 'സിനിമകളും പരമ്പരകളും';

  @override
  String get sourceTagAdult => '18+';

  @override
  String get sourceHiddenByTags => 'ടാഗുകളാൽ മറച്ചിരിക്കുന്നു';

  @override
  String get watchOptions => 'ഓപ്ഷനുകൾ';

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
  String get watchReverse => 'ക്രമം തിരിച്ചിടൂ';

  @override
  String get watchScanlators => 'ഗ്രൂപ്പുകൾ';

  @override
  String get watchResetOptions => 'ഈ ഓപ്ഷനുകൾ റീസെറ്റ് ചെയ്യൂ';

  @override
  String get watchContinue => 'തുടരൂ';

  @override
  String get watchStart => 'തുടങ്ങൂ';

  @override
  String get watchPlay => 'പ്ലേ';

  @override
  String get watchRead => 'വായിക്കൂ';

  @override
  String get watchMarkWatched => 'കണ്ടതായി അടയാളപ്പെടുത്തൂ';

  @override
  String get watchMarkUnwatched => 'കാണാത്തതായി അടയാളപ്പെടുത്തൂ';

  @override
  String get watchMarkRead => 'വായിച്ചതായി അടയാളപ്പെടുത്തൂ';

  @override
  String get watchMarkUnread => 'വായിക്കാത്തതായി അടയാളപ്പെടുത്തൂ';

  @override
  String get watchFiller => 'ഫില്ലർ';

  @override
  String get watchRecap => 'റീക്യാപ്പ്';

  @override
  String get watchNoEpisodes => 'എപ്പിസോഡുകൾ ഒന്നും കണ്ടില്ല';

  @override
  String get watchNoChapters => 'ചാപ്റ്ററുകൾ ഒന്നും കണ്ടില്ല';

  @override
  String get watchSourceTools => 'സോഴ്സ് ടൂളുകൾ';

  @override
  String get watchSourceSettings => 'സോഴ്സ് സെറ്റിംഗ്സ്';

  @override
  String get watchOpenWebView => 'വെബ് വ്യൂവിൽ തുറക്കൂ';

  @override
  String get watchOpenWebViewDesc =>
      'ഒരു Cloudflare ചെക്ക് പരിഹരിക്കൂ അല്ലെങ്കിൽ ലോഗിൻ ചെയ്യൂ; കുക്കികൾ സോഴ്സ് റിക്വസ്റ്റുകളുമായി പങ്കിടും';

  @override
  String watchCookieCount(int count, String host) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$host-ന് $count കുക്കികൾ സേവ് ചെയ്തു',
      one: '$host-ന് 1 കുക്കി സേവ് ചെയ്തു',
      zero: '$host-ന് കുക്കികൾ ഒന്നും സേവ് ചെയ്തിട്ടില്ല',
    );
    return '$_temp0';
  }

  @override
  String watchClearanceActive(String time) {
    return 'Cloudflare ക്ലിയറൻസ് ആക്റ്റീവ്, $time';
  }

  @override
  String get watchClearanceMissing => 'Cloudflare ക്ലിയറൻസ് കുക്കി ഇല്ല';

  @override
  String get watchClearanceSession => 'ആപ്പ് അടയ്ക്കുംവരെ നിലനിൽക്കും';

  @override
  String get watchAgentShared =>
      'റിക്വസ്റ്റുകൾ വെബ് വ്യൂവിന്റെ യൂസർ ഏജന്റ് ഉപയോഗിക്കുന്നു, Cloudflare അത് പരിശോധിക്കും';

  @override
  String get watchAgentCustom =>
      'കസ്റ്റം യൂസർ ഏജന്റ് സെറ്റ് ചെയ്തിട്ടുണ്ട്, അതിനാൽ വെബ് വ്യൂവിൽ നിന്നുള്ള Cloudflare ക്ലിയറൻസ് നിരസിക്കപ്പെട്ടേക്കാം';

  @override
  String get watchTestConnection => 'കണക്ഷൻ ടെസ്റ്റ് ചെയ്യൂ';

  @override
  String get watchSolveChallenge => 'പരിഹരിക്കൂ';

  @override
  String watchProbeOk(int code) {
    return 'എത്തിച്ചേരാം (HTTP $code)';
  }

  @override
  String get watchProbeChallenge => 'Cloudflare ഇപ്പോഴും ചെക്ക് ചോദിക്കുന്നു';

  @override
  String watchProbeBlocked(int code) {
    return 'സൈറ്റ് തടഞ്ഞു (HTTP $code)';
  }

  @override
  String get watchProbeFailed => 'സൈറ്റിൽ എത്താനായില്ല';

  @override
  String get watchClearCookies => 'ഈ സൈറ്റിന്റെ കുക്കികൾ ക്ലിയർ ചെയ്യൂ';

  @override
  String get watchCookiesCleared => 'കുക്കികൾ ക്ലിയർ ചെയ്തു';

  @override
  String get watchFailTimeout => 'കൃത്യസമയത്ത് പരിശോധന പൂർത്തിയായില്ല';

  @override
  String get watchFailBlocked =>
      'സൈറ്റ് ഈ ഉപകരണം തടഞ്ഞു (ആക്സസ് നിരസിച്ചു). ഒരു ചെക്ക് സഹായിക്കില്ല';

  @override
  String get watchFailTurnstile =>
      'ഈ പരിശോധനയ്ക്ക് ബാക്ക്ഗ്രൗണ്ട് സോൾവറിന് ചെയ്യാൻ കഴിയാത്ത ഒരു ടാപ്പ് ആവശ്യമാണ്';

  @override
  String get watchFailLoad =>
      'പേജ് ലോഡ് ചെയ്തില്ല. കണക്ഷനും സൈറ്റ് വിലാസവും പരിശോധിക്കുക';

  @override
  String get watchFailRejected =>
      'സൈറ്റ് ഇപ്പോൾ നൽകിയ ക്ലിയറൻസ് നിരസിച്ചു. വീണ്ടും ശ്രമിക്കുക അല്ലെങ്കിൽ കുക്കികൾ മായ്‌ക്കുക';

  @override
  String get watchFailDismissed => 'ചെക്ക് പൂർത്തിയാകുന്നതിന് മുമ്പ് അടച്ചു';

  @override
  String get watchFailCooldown =>
      'നിങ്ങൾ ഒരു നിമിഷം മുമ്പ് ചെക്ക് അടച്ചു. വീണ്ടും ശ്രമിക്കാൻ അത് പരിഹരിക്കുക അമർത്തുക';

  @override
  String get watchFailQuiet =>
      'പരിശോധനയ്ക്ക് നിങ്ങളെ ആവശ്യമുണ്ട്, ആപ്പ് സ്വന്തമായി പ്രവർത്തിക്കുന്നു';

  @override
  String get watchFailWebView => 'പശ്ചാത്തല വെബ് കാഴ്‌ച ആരംഭിക്കാനായില്ല';

  @override
  String get watchFailUnavailable => 'ചെക്ക് ഓൺ കാണിക്കാൻ സ്ക്രീനില്ല';

  @override
  String get watchStatusReady => 'തയ്യാറാണ്';

  @override
  String get watchStatusChallenge => 'ക്ലൗഡ്ഫ്ലെയർ പരിശോധന ആവശ്യമാണ്';

  @override
  String get watchStatusBlocked => 'സൈറ്റ് തടഞ്ഞു';

  @override
  String get watchStatusOffline => 'സൈറ്റിൽ എത്താൻ കഴിയുന്നില്ല';

  @override
  String get watchStatusUntested => 'ഇതുവരെ പരീക്ഷിച്ചിട്ടില്ല';

  @override
  String get watchStatusTesting => 'കണക്ഷൻ പരിശോധിക്കുന്നു...';

  @override
  String get watchStatusSolving => 'ക്ലൗഡ്ഫ്ലെയർ പരിശോധന പാസാക്കുന്നു...';

  @override
  String watchSolvedBackground(int seconds) {
    return 'ക്ലൗഡ്ഫ്ലെയർ പരിശോധന പശ്ചാത്തലത്തിൽ കടന്നുപോയി ($seconds സെ)';
  }

  @override
  String get watchSolvedByUser => 'ക്ലൗഡ്ഫ്ലെയർ പരിശോധന പാസായി';

  @override
  String watchClearanceIssued(String time) {
    return '$time നേടി';
  }

  @override
  String get watchClearanceStale =>
      'മറ്റൊരു ഉപയോക്തൃ ഏജൻ്റിലൂടെ ക്ലിയറൻസ് നേടിയതിനാൽ അത് അയച്ചില്ല. പുതിയൊരെണ്ണം ലഭിക്കാൻ കണക്ഷൻ പരിശോധിക്കുക';

  @override
  String get watchSectionSession => 'സെഷൻ';

  @override
  String get watchSectionTools => 'ഉപകരണങ്ങൾ';

  @override
  String get watchMetaSource => 'എപ്പിസോഡ് വിശദാംശങ്ങൾ എവിടെ നിന്ന്';

  @override
  String get watchMetaAuto => 'ഓട്ടോമാറ്റിക്';

  @override
  String get watchMetaOff => 'ഓഫ്';

  @override
  String get playerSettingsTitle => 'പ്ലെയർ സെറ്റിംഗ്സ്';

  @override
  String get playerSectionPlayback => 'പ്ലേബാക്ക്';

  @override
  String get playerSectionSkip => 'സ്കിപ്പിംഗ്';

  @override
  String get playerSectionGestures => 'നിയന്ത്രണങ്ങൾ';

  @override
  String get playerSectionSubtitles => 'സബ്ടൈറ്റിലുകൾ';

  @override
  String get playerSectionShaders => 'ഷെയ്ഡറുകൾ';

  @override
  String get playerSectionEngine => 'എൻജിൻ';

  @override
  String get playerSectionMpv => 'mpv';

  @override
  String get playerSpeed => 'പ്ലേബാക്ക് വേഗത';

  @override
  String get localSource => 'പ്രാദേശിക ഫയലുകൾ';

  @override
  String get localMissing =>
      'ഈ ഫയലോ ഫോൾഡറോ ഇനി നിങ്ങളുടെ ലോക്കൽ ഫോൾഡറിൽ ഉണ്ടാകില്ല';

  @override
  String get playerStickyStage => 'സ്റ്റിക്കി വീഡിയോ';

  @override
  String get playerStickyStageDesc =>
      'താഴെയുള്ള എപ്പിസോഡുകളും കമൻ്റുകളും സ്ക്രോൾ ചെയ്യുമ്പോൾ വീഡിയോ മുകളിൽ സ്ഥിരമായി സൂക്ഷിക്കുക';

  @override
  String get playerCursedSpeed => 'അധിക വേഗതകൾ';

  @override
  String get playerCursedSpeedDesc =>
      'ലിസ്റ്റിലേക്ക് 10x വരെയുള്ള വേഗതകൾ ചേർക്കൂ';

  @override
  String get playerResize => 'റീസൈസ് മോഡ്';

  @override
  String get playerFitFit => 'ഫിറ്റ്';

  @override
  String get playerFitCover => 'കവർ';

  @override
  String get playerFitStretch => 'സ്ട്രെച്ച്';

  @override
  String get playerSkipDuration => 'സ്കിപ്പ് ബട്ടൺ ദൈർഘ്യം';

  @override
  String get playerSkipDurationDesc =>
      'ഓപ്പണിംഗുകൾക്കും എൻഡിംഗുകൾക്കും പുറത്ത് സ്കിപ്പ് ബട്ടൺ ചാടുന്ന സെക്കൻഡുകൾ';

  @override
  String get playerSeekDuration => 'ഡബിൾ ടാപ്പ് സീക്ക്';

  @override
  String get playerSeekDurationDesc =>
      'ഡബിൾ ടാപ്പിലോ ആരോ കീയിലോ ചാടേണ്ട സെക്കൻഡുകൾ';

  @override
  String get playerAutoPlay => 'അടുത്തത് ഓട്ടോമാറ്റിക്കായി പ്ലേ ചെയ്യൂ';

  @override
  String get playerAutoPlayDesc => 'ഇത് കഴിയുമ്പോൾ അടുത്ത എപ്പിസോഡ് തുടങ്ങൂ';

  @override
  String get playerResume => 'നിർത്തിയിടത്ത് നിന്ന് തുടരൂ';

  @override
  String get playerResumeDesc => 'എപ്പിസോഡ് അവസാന പൊസിഷനിൽ നിന്ന് തുടരൂ';

  @override
  String get playerAutoRotate => 'Rotate to fullscreen';

  @override
  String get playerAutoRotateDesc =>
      'Turning the phone sideways opens the fullscreen player. Off keeps the player page upright';

  @override
  String get playerOrientation => 'ഓറിയന്റേഷൻ';

  @override
  String get playerOrientationAuto => 'ഉപകരണത്തെ പിന്തുടരൂ';

  @override
  String get playerOrientationLandscape => 'ലാൻഡ്സ്കേപ്പ്';

  @override
  String get playerOrientationPortrait => 'പോർട്രെയ്റ്റ്';

  @override
  String get playerAutoSkipOpening => 'ഓപ്പണിംഗുകൾ സ്കിപ്പ് ചെയ്യൂ';

  @override
  String get playerAutoSkipEnding => 'എൻഡിംഗുകൾ സ്കിപ്പ് ചെയ്യൂ';

  @override
  String get playerAutoSkipRecap => 'റീക്യാപ്പുകൾ സ്കിപ്പ് ചെയ്യൂ';

  @override
  String get playerAutoSkipDesc =>
      'AniSkip-ഉം സ്ട്രീം ടൈംസ്റ്റാമ്പുകളും ഉപയോഗിച്ച് തുടങ്ങിയ ഉടൻ ചാടിക്കടക്കൂ';

  @override
  String get playerDisableSkips => 'ഒഴിവാക്കലുകൾ പ്രവർത്തനരഹിതമാക്കുക';

  @override
  String get playerDisableSkipsDesc =>
      'പ്ലെയറിൽ AniSkip അല്ലെങ്കിൽ സ്ട്രീം ടൈംസ്റ്റാമ്പുകൾ, ചാപ്റ്റർ മാർക്കുകൾ അല്ലെങ്കിൽ സമർപ്പിക്കലുകൾ ഒഴിവാക്കുക';

  @override
  String get playerSkipOnce => 'ഒരു തവണ മാത്രം സ്കിപ്പ് ചെയ്യൂ';

  @override
  String get playerSkipOnceDesc =>
      'പിന്നോട്ട് സീക്ക് ചെയ്താൽ അതേ ഭാഗം വീണ്ടും സ്കിപ്പ് ചെയ്യരുത്';

  @override
  String get playerAdjustBrightness => 'ബ്രൈറ്റ്നസ് ജെസ്ചർ';

  @override
  String get playerAdjustBrightnessDesc =>
      'സ്ക്രീനിന്റെ വലത് പകുതിയിൽ മുകളിലേക്കും താഴേക്കും സ്വൈപ്പ് ചെയ്യൂ';

  @override
  String get playerAdjustVolume => 'വോളിയം ജെസ്ചർ';

  @override
  String get playerAdjustVolumeDesc =>
      'സ്ക്രീനിന്റെ ഇടത് പകുതിയിൽ മുകളിലേക്കും താഴേക്കും സ്വൈപ്പ് ചെയ്യൂ';

  @override
  String get playerHoldToSpeed => 'വേഗത കൂട്ടാൻ അമർത്തിപ്പിടിക്കൂ';

  @override
  String get playerHoldToSpeedDesc =>
      'വേഗത്തിൽ പ്ലേ ചെയ്യാൻ വീഡിയോയിൽ അമർത്തിപ്പിടിക്കൂ, വേഗത മാറ്റാൻ വശത്തേക്ക് വലിക്കൂ';

  @override
  String get playerThumbless => 'കട്ടിയുള്ള സീക്ക് ബാർ';

  @override
  String get playerThumblessDesc => 'തംബ് ഇല്ലാത്ത കട്ടിയുള്ള ബാർ';

  @override
  String get playerShowSubtitles => 'സബ്ടൈറ്റിലുകൾ കാണിക്കൂ';

  @override
  String get playerShowSubtitlesDesc =>
      'എല്ലാ സബ്ടൈറ്റിൽ ട്രാക്കുകളും മറയ്ക്കാൻ ഓഫ് ആക്കൂ';

  @override
  String get playerSubtitleLanguage => 'ഇഷ്ടപ്പെട്ട സബ്ടൈറ്റിൽ ഭാഷ';

  @override
  String get playerSubtitleSize => 'സബ്ടൈറ്റിൽ വലുപ്പം';

  @override
  String get playerSubtitleWeight => 'സബ്ടൈറ്റിൽ വെയ്റ്റ്';

  @override
  String get playerSubtitleBottom => 'സബ്ടൈറ്റിൽ ബോട്ടം പാഡിംഗ്';

  @override
  String get playerSubtitleFont => 'സബ്ടൈറ്റിൽ ഫോണ്ട്';

  @override
  String get playerSubtitleColor => 'സബ്ടൈറ്റിൽ നിറം';

  @override
  String get playerSubtitleBackground => 'സബ്ടൈറ്റിൽ ബാക്ക്ഗ്രൗണ്ട്';

  @override
  String get playerSubtitleOutline => 'സബ്ടൈറ്റിൽ ഔട്ട്‌ലൈൻ';

  @override
  String get playerSubtitleOutlineWidth => 'സബ്ടൈറ്റിൽ ഔട്ട്ലൈൻ വീതി';

  @override
  String get playerSubtitlePreview => 'സബ്ടൈറ്റിൽ പ്രിവ്യൂ';

  @override
  String get playerSubtitlePreviewText => 'സബ്ടൈറ്റിൽ പ്രിവ്യൂ ടെക്സ്റ്റ്';

  @override
  String get playerLibass => 'libass ഉപയോഗിക്കൂ';

  @override
  String get playerLibassDesc =>
      'സ്റ്റൈൽ ചെയ്ത .ass സബ്ടൈറ്റിലുകൾ റെൻഡർ ചെയ്യൂ. മുകളിലെ വലുപ്പം, നിറം, ഫോണ്ട് എന്നിവ അപ്പോൾ ബാധകമല്ല';

  @override
  String get playerShaders => 'ഷെയ്ഡറുകൾ';

  @override
  String get playerShadersEnable => 'ഷെയ്ഡറുകൾ ഓണാക്കൂ';

  @override
  String get playerShadersEnableDesc =>
      'Anime4K പോലുള്ള GLSL ഷെയ്ഡറുകൾ കൊണ്ട് ചിത്രം അപ്സ്കെയിൽ ചെയ്ത് വൃത്തിയാക്കൂ';

  @override
  String get playerShadersOff => 'ഷെയ്ഡറുകൾ ഓഫ്';

  @override
  String get playerShadersMissing => 'Anime4K ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല';

  @override
  String get playerShadersMissingDesc =>
      'ബിൽറ്റ്-ഇൻ മോഡുകൾ ഉപയോഗിക്കാൻ Anime4K ഷെയ്ഡർ പാക്ക് (ഏകദേശം 0.8 MB) ഡൗൺലോഡ് ചെയ്യൂ.';

  @override
  String get playerShadersDownload => 'Anime4K ഡൗൺലോഡ് ചെയ്യൂ';

  @override
  String get playerPictureSave => 'ഈ ഫ്രെയിം സംരക്ഷിക്കുക';

  @override
  String get playerPictureOriginal => 'ഒറിജിനൽ';

  @override
  String get playerPictureOriginalDesc =>
      'ഷേഡറുകളോ നിറങ്ങളോ ഇല്ലാതെ വീഡിയോയിൽ ഉള്ളതുപോലെ ഫ്രെയിം';

  @override
  String get playerPictureProcessed => 'ഷേഡറുകളും നിറങ്ങളും ഉപയോഗിച്ച്';

  @override
  String get playerPictureProcessedDesc =>
      'നിങ്ങൾ ഇപ്പോൾ കാണുന്നതുപോലെ ഫ്രെയിം';

  @override
  String get playerPictureSaved => 'ഫ്രെയിം സംരക്ഷിച്ചു';

  @override
  String get playerPictureSaveFailed => 'ഫ്രെയിം സംരക്ഷിക്കാനായില്ല';

  @override
  String get playerShadersPreview => 'ഈ ഫ്രെയിമിൽ പ്രിവ്യൂ ചെയ്യൂ';

  @override
  String get playerShadersUse => 'ഇത് ഉപയോഗിക്കൂ';

  @override
  String get playerPicture => 'പിക്ചർ';

  @override
  String get playerColors => 'നിറങ്ങൾ';

  @override
  String get playerColorDefault => 'ഡിഫോൾട്ട്';

  @override
  String get playerColorVivid => 'വിവിഡ്';

  @override
  String get playerColorPop => 'അനിമെ പോപ്പ്';

  @override
  String get playerColorSoft => 'സോഫ്റ്റ്';

  @override
  String get playerColorCinematic => 'സിനിമാറ്റിക്';

  @override
  String get playerColorBright => 'ബ്രൈറ്റ്';

  @override
  String get playerColorNight => 'നൈറ്റ്';

  @override
  String get playerColorMono => 'മോണോ';

  @override
  String get playerColorCustom => 'കസ്റ്റം';

  @override
  String get playerColorBrightness => 'ബ്രൈറ്റ്നസ്';

  @override
  String get playerColorContrast => 'കോൺട്രാസ്റ്റ്';

  @override
  String get playerColorSaturation => 'സാച്ചുറേഷൻ';

  @override
  String get playerColorGamma => 'ഗാമ';

  @override
  String get playerColorHue => 'ഹ്യൂ';

  @override
  String get playerColorReset => 'റീസെറ്റ്';

  @override
  String get playerColorAdjust => 'ക്രമീകരിക്കൂ';

  @override
  String get playerShadersOriginal => 'ഒറിജിനൽ';

  @override
  String get playerShadersPreviewFailed =>
      'പ്രിവ്യൂവിന് ഒരു ഫ്രെയിം എടുക്കാനായില്ല';

  @override
  String get playerShadersSoftware =>
      'ഷേഡറുകൾക്ക് ഹാർഡ്‌വെയർ റെൻഡറിംഗ് ആവശ്യമാണ്, കൂടാതെ പ്ലെയർ സോഫ്റ്റ്‌വെയർ റെൻഡറിംഗ് ഉപയോഗിക്കുന്നു. പ്ലെയർ ക്രമീകരണങ്ങളിൽ സോഫ്റ്റ്‌വെയർ റെൻഡറിംഗ് ഓഫാക്കുക.';

  @override
  String get playerSoftwareRender => 'സോഫ്റ്റ്വെയർ റെൻഡറിംഗ്';

  @override
  String get playerSoftwareRenderDesc =>
      'ഒരു ബ്ലാക്ക് വീഡിയോയ്ക്ക് മാത്രം. ഷേഡറുകൾ ഇത് ഉപയോഗിച്ച് പ്രവർത്തിക്കുന്നില്ല. അടുത്ത തവണ പ്ലെയർ തുറക്കുമ്പോൾ ബാധകമാകും';

  @override
  String get playerShadersCustomFiles => 'നിന്റെ ഷെയ്ഡറുകൾ';

  @override
  String get playerShadersCustom => 'കസ്റ്റം ഷെയ്ഡറുകൾ';

  @override
  String get playerShadersImport => '.glsl ഇമ്പോർട്ട് ചെയ്യൂ';

  @override
  String get playerShadersNone =>
      'നിന്റെ സ്വന്തം .glsl അല്ലെങ്കിൽ .hook ഫയലുകൾ ഇമ്പോർട്ട് ചെയ്ത് ടിക്ക് ചെയ്ത് ചെയിൻ ചെയ്യൂ';

  @override
  String get playerShadersBadFile =>
      'ഒരു .glsl അല്ലെങ്കിൽ .hook ഷെയ്ഡർ ഫയൽ തിരഞ്ഞെടുക്കൂ';

  @override
  String get playerDecoder => 'ഡീകോഡർ';

  @override
  String get playerDecoderAuto => 'ഓട്ടോ';

  @override
  String get playerDecoderAutoSafe => 'ഓട്ടോ (സേഫ്)';

  @override
  String get playerDecoderSoftware => 'സോഫ്റ്റ്‌വെയർ';

  @override
  String get playerDecoderHardware => 'ഹാർഡ്‌വെയർ';

  @override
  String get playerDecoderHardwarePlus => 'ഹാർഡ്‌വെയർ+';

  @override
  String get playerVideoOutput => 'വീഡിയോ ഔട്ട്പുട്ട്';

  @override
  String get playerAudioChannels => 'ഓഡിയോ ചാനലുകൾ';

  @override
  String get playerBuffer => 'ബഫർ വലുപ്പം (MB)';

  @override
  String get playerBufferDesc =>
      'ഒരു സ്ട്രീം ബഫർ ചെയ്യാൻ പ്ലെയർക്ക് ഉപയോഗിക്കാവുന്ന മെമ്മറി';

  @override
  String get playerUseMpvConf => 'mpv.conf ഉപയോഗിക്കൂ';

  @override
  String get playerUseMpvConfDesc =>
      'പ്ലേബാക്ക് തുടങ്ങുമ്പോൾ നിന്റെ mpv.conf-ലെ ഓപ്ഷനുകൾ ബാധകമാക്കൂ';

  @override
  String get playerMpvConf => 'mpv.conf';

  @override
  String get playerMpvConfEdit => 'mpv കോൺഫിഗറേഷൻ എഡിറ്റ് ചെയ്യൂ';

  @override
  String get playerMpvConfDesc =>
      'ഓരോ വരിയിലും ഒരു ഓപ്ഷൻ, സാധാരണ mpv.conf-ലെ --hwdec=auto പോലെ. [ബ്രാക്കറ്റിലെ] പ്രൊഫൈലുകൾ അവഗണിക്കും.';

  @override
  String get playerMpvConfSaved => 'mpv.conf സേവ് ചെയ്തു';

  @override
  String get playerUseScripts => 'mpv സ്ക്രിപ്റ്റുകൾ ഉപയോഗിക്കൂ';

  @override
  String get playerUseScriptsDesc =>
      'സ്ക്രിപ്റ്റ്സ് ഫോൾഡറിലെ പ്ലഗിനുകൾ ലോഡ് ചെയ്യൂ. Lua അല്ലെങ്കിൽ JavaScript സപ്പോർട്ടുള്ള libmpv ബിൽഡ് വേണം';

  @override
  String get playerScripts => 'mpv സ്ക്രിപ്റ്റുകൾ';

  @override
  String get playerScriptsManage => 'പ്ലഗിനുകൾ ചേർക്കൂ, നീക്കൂ, മാറ്റൂ';

  @override
  String get playerScriptsAdd => 'സ്ക്രിപ്റ്റ് ചേർക്കൂ';

  @override
  String get playerScriptsDesc =>
      'ഇവിടെ വയ്ക്കുന്ന Lua, JavaScript, നേറ്റീവ് പ്ലഗിനുകൾ പ്ലേബാക്ക് തുടങ്ങുമ്പോൾ ലോഡ് ആകും.';

  @override
  String get playerScriptsNone => 'സ്ക്രിപ്റ്റുകൾ ഇതുവരെ ഇല്ല';

  @override
  String get playerScriptsBadFile =>
      'ഒരു .lua, .js അല്ലെങ്കിൽ നേറ്റീവ് പ്ലഗിൻ ഫയൽ തിരഞ്ഞെടുക്കൂ';

  @override
  String get playerTuning => 'അഡ്വാൻസ്ഡ് വീഡിയോ ട്യൂണിംഗ്';

  @override
  String get playerTuningDesc =>
      'സിങ്ക്, കാഷിംഗ്, സ്കെയിലിംഗ്, ടോൺ മാപ്പിംഗ് എന്നിവ ഓവർറൈഡ് ചെയ്യൂ. തെറ്റായ മൂല്യങ്ങൾ പ്ലേബാക്കിനെ ബാധിക്കാം';

  @override
  String get playerVideoSync => 'വീഡിയോ സിങ്ക്';

  @override
  String get playerInterpolation => 'ഫ്രെയിം ഇന്റർപോളേഷൻ';

  @override
  String get playerInterpolationDesc =>
      'സ്മൂത്ത് മോഷൻ, display-resample സിങ്ക് വേണം';

  @override
  String get playerPitch => 'പിച്ച് കറക്ഷൻ';

  @override
  String get playerPitchDesc =>
      'മറ്റ് വേഗതകളിലും ശബ്ദം സ്വാഭാവികമായി നിലനിർത്തൂ';

  @override
  String get playerCacheSeconds => 'കാഷെ (സെക്കൻഡ്)';

  @override
  String get playerReadahead => 'റീഡ് എഹെഡ് (സെക്കൻഡ്)';

  @override
  String get playerThreads => 'ഡീകോഡർ ത്രെഡുകൾ';

  @override
  String get playerDeband => 'ഡിബാൻഡ്';

  @override
  String get playerDebandDesc => 'ഗ്രേഡിയന്റുകളിലെ കളർ ബാൻഡിംഗ് കുറയ്ക്കൂ';

  @override
  String get playerDebandIterations => 'ഡിബാൻഡ് ഇറ്ററേഷനുകൾ';

  @override
  String get playerDebandThreshold => 'ഡിബാൻഡ് ത്രെഷോൾഡ്';

  @override
  String get playerCorrectDownscaling => 'ശരിയായ ഡൗൺസ്കെയിലിംഗ്';

  @override
  String get playerSigmoid => 'സിഗ്മോയ്ഡ് അപ്സ്കെയിലിംഗ്';

  @override
  String get playerScale => 'അപ്സ്കെയിലർ';

  @override
  String get playerCscale => 'ക്രോമ അപ്സ്കെയിലർ';

  @override
  String get playerDscale => 'ഡൗൺസ്കെയിലർ';

  @override
  String get playerToneMapping => 'ടോൺ മാപ്പിംഗ്';

  @override
  String get playerTargetPeak => 'ടാർഗറ്റ് പീക്ക്';

  @override
  String get playerOpenFiles => 'വീഡിയോ ഫയലുകൾ തുറക്കൂ';

  @override
  String get playerOpenFilesDesc => 'ഈ ഉപകരണത്തിലെ ഫയലുകൾ പ്ലേ ചെയ്യൂ';

  @override
  String get playerOpenFolder => 'ഒരു ഫോൾഡർ തുറക്കൂ';

  @override
  String get playerOpenFolderDesc =>
      'ഒരു ഫോൾഡറിലെ എല്ലാ വീഡിയോയും പ്ലേലിസ്റ്റ് ആയി പ്ലേ ചെയ്യൂ';

  @override
  String get playerNetworkStream => 'നെറ്റ്‌വർക്ക് സ്ട്രീം';

  @override
  String get playerNetworkStreamDesc =>
      'ഡയറക്ട് വീഡിയോ അല്ലെങ്കിൽ HLS ലിങ്ക് തുറക്കൂ';

  @override
  String get playerStreamUrl => 'സ്ട്രീം URL';

  @override
  String get playerStreamReferer => 'റഫറർ (ഓപ്ഷണൽ)';

  @override
  String get playerTorrent => 'ടോറന്റ്';

  @override
  String get playerTorrentDesc =>
      'മാഗ്നറ്റ് ലിങ്കോ .torrent ഫയലോ സ്ട്രീം ചെയ്യൂ';

  @override
  String get playerMagnetLink => 'മാഗ്നറ്റ് ലിങ്ക് അല്ലെങ്കിൽ ടോറന്റ് URL';

  @override
  String get playerPickTorrent => 'ഒരു .torrent ഫയൽ തിരഞ്ഞെടുക്കൂ';

  @override
  String get playerTorrentMissing =>
      'ആദ്യം സെറ്റിംഗ്സ് > ആഡ്-ഓണുകളിൽ നിന്ന് ടോറന്റ് ആഡ്-ഓൺ ഇൻസ്റ്റാൾ ചെയ്യൂ';

  @override
  String get playerNoVideos => 'പ്ലേ ചെയ്യാവുന്ന വീഡിയോകൾ ഒന്നും കണ്ടില്ല';

  @override
  String get playerReset => 'പ്ലെയർ സെറ്റിംഗ്സ് റീസെറ്റ് ചെയ്യൂ';

  @override
  String get playerResetDesc =>
      'എല്ലാ പ്ലെയർ ഓപ്ഷനുകളും ഡിഫോൾട്ടിലേക്ക് മാറ്റൂ';

  @override
  String get playerResetConfirm =>
      'എല്ലാ പ്ലെയർ സെറ്റിംഗ്സും റീസെറ്റ് ചെയ്യണോ?';

  @override
  String get playerResetDone => 'പ്ലെയർ സെറ്റിംഗ്സ് റീസെറ്റ് ചെയ്തു';

  @override
  String get playerQuality => 'ക്വാളിറ്റി';

  @override
  String get streamGroupSub => 'ഉപ';

  @override
  String get streamGroupHardSub => 'ഹാർഡ് സബ്';

  @override
  String get streamGroupSoftSub => 'സോഫ്റ്റ് സബ്';

  @override
  String get streamGroupDub => 'ഡബ്';

  @override
  String get streamGroupRaw => 'അസംസ്കൃത';

  @override
  String get streamGroupOther => 'മറ്റുള്ളവ';

  @override
  String streamsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സ്ട്രീമുകൾ',
      one: '1 സ്ട്രീം',
    );
    return '$_temp0';
  }

  @override
  String get playerStreams => 'സ്ട്രീമുകൾ';

  @override
  String get playerStreamFailedNext =>
      'ആ സ്ട്രീം പ്ലേ ചെയ്യില്ല, അടുത്തത് പരീക്ഷിക്കുന്നു';

  @override
  String get playerAutoSelect => 'സ്ട്രീം ഓട്ടോ സെലക്ട് ചെയ്യൂ';

  @override
  String get playerAutoSelectDesc =>
      'ഈ ടൈറ്റിലിൽ നീ അവസാനം തിരഞ്ഞെടുത്തതിനോട് ഏറ്റവും സാമ്യമുള്ള സ്ട്രീം എടുക്കൂ';

  @override
  String get playerLoadingStreams => 'സ്ട്രീമുകൾ തിരയുന്നു…';

  @override
  String get playerNoStreams => 'ഈ എപ്പിസോഡിന് സ്ട്രീമുകൾ ഇല്ല';

  @override
  String get playerNoStreamsTitle => 'സ്ട്രീമുകൾ ഒന്നും കണ്ടില്ല';

  @override
  String get playerFailed => 'പ്ലേബാക്ക് പരാജയപ്പെട്ടു';

  @override
  String get playerTorrentNeeded => 'ഈ സ്ട്രീം ഒരു ടോറന്റ് ആണ്';

  @override
  String get playerTorrentNeededDesc =>
      'മാഗ്നറ്റ് ലിങ്കുകളും .torrent ഫയലുകളും പ്ലേ ചെയ്യാൻ ടോറന്റ് ആഡ്-ഓൺ ഇൻസ്റ്റാൾ ചെയ്യൂ';

  @override
  String get playerOpenAddons => 'ആഡ്-ഓണുകൾ തുറക്കൂ';

  @override
  String get playerTryAnotherStream => 'മറ്റൊരു സ്ട്രീം നോക്കൂ';

  @override
  String get playerEpisodes => 'എപ്പിസോഡുകൾ';

  @override
  String get playerLock => 'നിയന്ത്രണങ്ങൾ ലോക്ക് ചെയ്യൂ';

  @override
  String get playerFullscreen => 'ഫുൾസ്ക്രീൻ';

  @override
  String get readerChapters => 'ചാപ്റ്ററുകൾ';

  @override
  String get readerSettingsTitle => 'റീഡർ സെറ്റിംഗ്സ്';

  @override
  String get readerPreviousChapter => 'മുൻ ചാപ്റ്റർ';

  @override
  String get readerNextChapter => 'അടുത്ത ചാപ്റ്റർ';

  @override
  String get readerFirstChapter => 'ഇതാണ് ആദ്യ ചാപ്റ്റർ';

  @override
  String get readerLastChapter => 'നീ എല്ലാം വായിച്ചു തീർത്തു';

  @override
  String get readerFailed => 'ഈ ചാപ്റ്റർ തുറക്കാനായില്ല';

  @override
  String get readerOpenBook => 'ഒരു പുസ്തകം തുറക്കുക';

  @override
  String get readerOpenBookDesc =>
      'നിങ്ങളുടെ ഫയലുകളിൽ നിന്ന് ഒരു എപബ് (നോവൽ റീഡർ) അല്ലെങ്കിൽ ഒരു PDF (മാംഗ റീഡർ) വായിക്കുക';

  @override
  String get readerNoText => 'ഈ ചാപ്റ്ററിൽ ടെക്സ്റ്റ് ഇല്ല';

  @override
  String get readerPerTitle => 'ഈ ടൈറ്റിലിന് മാത്രം';

  @override
  String get readerPerTitleDesc =>
      'ഈ റീഡർ സെറ്റിംഗ്സ് ഈ ടൈറ്റിലിന് മാത്രമായി സൂക്ഷിക്കൂ';

  @override
  String get readerSectionReading => 'വായന';

  @override
  String get readerSectionControls => 'നിയന്ത്രണങ്ങൾ';

  @override
  String get readerSectionDisplay => 'ഡിസ്പ്ലേ';

  @override
  String get readerSectionNovel => 'നോവൽ';

  @override
  String get readerMode => 'റീഡിംഗ് മോഡ്';

  @override
  String get readerModeAuto => 'സ്വയമേവ (സീരീസ് തരം അനുസരിച്ച്)';

  @override
  String get readerModeRtl => 'വലത്തു നിന്ന് ഇടത്തേക്ക്';

  @override
  String get readerModeLtr => 'ഇടത്തു നിന്ന് വലത്തേക്ക്';

  @override
  String get readerModeVertical => 'വെർട്ടിക്കൽ പേജുകൾ';

  @override
  String get readerModeWebtoon => 'വെബ്ടൂൺ';

  @override
  String get readerModeContinuous => 'തുടർച്ചയായ സ്ക്രോൾ';

  @override
  String get readerScale => 'ഇമേജ് സ്കെയിൽ';

  @override
  String get readerScaleFit => 'സ്ക്രീനിന് ഫിറ്റ്';

  @override
  String get readerScaleWidth => 'വീതിക്ക് ഫിറ്റ്';

  @override
  String get readerScaleHeight => 'ഉയരത്തിന് ഫിറ്റ്';

  @override
  String get readerScaleOriginal => 'ഒറിജിനൽ വലുപ്പം';

  @override
  String get readerScaleSmart => 'സ്മാർട്ട് ഫിറ്റ്';

  @override
  String get readerDoublePage => 'ഇരട്ട പേജുകൾ';

  @override
  String get readerDoublePageDesc =>
      'ലാൻഡ്സ്കേപ്പിൽ രണ്ട് പേജുകൾ അടുത്തടുത്ത് കാണിക്കൂ';

  @override
  String get readerDoubleTapZoom => 'ഡബിൾ ടാപ്പ് സൂം';

  @override
  String get readerDoubleTapZoomDesc =>
      'ഡബിൾ ടാപ്പ് കൊണ്ട് പേജ് സൂം ഇൻ/ഔട്ട് ചെയ്യൂ';

  @override
  String get readerAnimate => 'പേജ് ആനിമേഷൻ';

  @override
  String get readerAnimateDesc => 'പേജ് മറിക്കുമ്പോൾ ആനിമേറ്റ് ചെയ്യൂ';

  @override
  String get readerSidePadding => 'സൈഡ് പാഡിംഗ്';

  @override
  String get readerSidePaddingDesc => 'പേജുകളുടെ വശത്തെ സ്ഥലം ശതമാനത്തിൽ';

  @override
  String get readerPageGap => 'പേജ് ഗ്യാപ്പ്';

  @override
  String get readerPageGapDesc => 'പേജുകൾക്കിടയിലെ സ്ഥലം';

  @override
  String get readerAutoNext => 'അടുത്ത ചാപ്റ്ററിലേക്ക് തുടരൂ';

  @override
  String get readerAutoNextDesc =>
      'ഇതിന്റെ അവസാനം വായിക്കുമ്പോൾ അടുത്ത ചാപ്റ്റർ ലോഡ് ചെയ്യൂ';

  @override
  String get readerPreload => 'പേജുകൾ പ്രീലോഡ് ചെയ്യൂ';

  @override
  String get readerPreloadDesc => 'എത്ര പേജുകൾ മുൻകൂട്ടി ഡൗൺലോഡ് ചെയ്യണം';

  @override
  String get readerTapZones => 'ടാപ്പ് സോണുകൾ';

  @override
  String get readerTapDefault => 'ഡിഫോൾട്ട്';

  @override
  String get readerTapLShaped => 'L-ആകൃതി';

  @override
  String get readerTapKindle => 'Kindle പോലെ';

  @override
  String get readerTapEdge => 'അരികുകൾ മാത്രം';

  @override
  String get readerTapOff => 'ഓഫ്';

  @override
  String get readerInvertTaps => 'ടാപ്പ് സോണുകൾ തിരിച്ചിടൂ';

  @override
  String get readerInvertTapsDesc => 'മുൻ/അടുത്ത ഭാഗങ്ങൾ പരസ്പരം മാറ്റൂ';

  @override
  String get readerBackground => 'ബാക്ക്ഗ്രൗണ്ട്';

  @override
  String get readerBackgroundBlack => 'കറുപ്പ്';

  @override
  String get readerBackgroundGray => 'ചാരനിറം';

  @override
  String get readerBackgroundWhite => 'വെള്ള';

  @override
  String get readerBackgroundTheme => 'ആപ്പ് തീം';

  @override
  String get readerFilter => 'കളർ ഫിൽട്ടർ';

  @override
  String get readerFilterNone => 'ഒന്നുമില്ല';

  @override
  String get readerFilterGrayscale => 'ഗ്രേസ്കെയിൽ';

  @override
  String get readerFilterInvert => 'ഇൻവെർട്ട്';

  @override
  String get readerFilterSepia => 'സെപിയ';

  @override
  String get readerFilterQuality => 'ചിത്രത്തിൻ്റെ ഫിൽട്ടർ ഗുണനിലവാരം';

  @override
  String get readerFilterQualityNone => 'ഒന്നുമില്ല (അടുത്തുള്ള അയൽക്കാരൻ)';

  @override
  String get readerFilterQualityLow => 'താഴ്ന്ന (ബിലീനിയർ)';

  @override
  String get readerFilterQualityMedium => 'ഇടത്തരം (ട്രൈലീനിയർ)';

  @override
  String get readerFilterQualityHigh => 'ഉയർന്നത് (ബിക്യൂബിക്)';

  @override
  String get readerFilterQualityLanczos => 'ലാൻസോസ് (തുരുമ്പ് ഉയർന്ന നിലവാരം)';

  @override
  String get readerDim => 'ഡിം';

  @override
  String get readerDimDesc => 'പേജുകൾ ഇരുണ്ടതാക്കൂ';

  @override
  String get readerPageNumber => 'പേജ് നമ്പർ';

  @override
  String get readerPageNumberDesc => 'വായിക്കുമ്പോൾ പേജ് നമ്പർ കാണിക്കൂ';

  @override
  String get readerFullscreen => 'ഫുൾസ്ക്രീൻ';

  @override
  String get readerFullscreenDesc => 'സിസ്റ്റം ബാറുകൾ മറയ്ക്കൂ';

  @override
  String get readerCropBorders => 'ബോർഡറുകൾ ക്രോപ്പ് ചെയ്യൂ';

  @override
  String get readerCropBordersDesc =>
      'പേജുകളിലെ ശൂന്യമായ വെള്ളയോ കറുപ്പോ മാർജിനുകൾ വെട്ടിമാറ്റൂ';

  @override
  String get readerLongPressSave => 'ഇത് സംരക്ഷിക്കാൻ ഒരു പേജ് പിടിക്കുക';

  @override
  String get readerLongPressSaveDesc =>
      'സേവ്, ഷെയർ, കോപ്പി ഓപ്ഷനുകൾ തുറക്കാൻ ഒരു പേജ് ദീർഘനേരം അമർത്തുക';

  @override
  String get readerVolumeKeys => 'വോളിയം കീകൾ കൊണ്ട് പേജ് മറിക്കൂ';

  @override
  String get readerVolumeKeysDesc =>
      'വോളിയം ഡൗൺ മുന്നോട്ട്, വോളിയം അപ്പ് പിന്നോട്ട്';

  @override
  String get readerBookmarks => 'ബുക്ക്മാർക്കുകൾ';

  @override
  String get readerBookmarkAdd => 'ബുക്ക്മാർക്ക് ചേർക്കൂ';

  @override
  String get readerBookmarkRemove => 'ബുക്ക്മാർക്ക് നീക്കൂ';

  @override
  String get readerBookmarksEmpty => 'ബുക്ക്മാർക്കുകൾ ഇതുവരെ ഇല്ല';

  @override
  String readerBookmarkPage(int page, int total) {
    return 'പേജ് $page / $total';
  }

  @override
  String get readerAutoScroll => 'ഓട്ടോ സ്ക്രോൾ';

  @override
  String get readerAutoScrollStop => 'ഓട്ടോ സ്ക്രോൾ നിർത്തൂ';

  @override
  String get readerAutoScrollSpeed => 'ഓട്ടോ സ്ക്രോൾ വേഗത';

  @override
  String get readerAutoScrollSpeedDesc =>
      'പേജുകൾ തനിയെ സ്ക്രോൾ ചെയ്യുന്നതോ മറിയുന്നതോ എത്ര വേഗത്തിൽ';

  @override
  String get readerKeepOn => 'സ്ക്രീൻ ഓണാക്കി നിർത്തൂ';

  @override
  String get readerKeepOnDesc => 'വായിക്കുമ്പോൾ സ്ക്രീൻ ഓഫ് ആകാതെ നോക്കൂ';

  @override
  String get readerOrientation => 'ഓറിയന്റേഷൻ';

  @override
  String get readerOrientationFree => 'ഫ്രീ';

  @override
  String get readerOrientationPortrait => 'പോർട്രെയ്റ്റ്';

  @override
  String get readerOrientationLandscape => 'ലാൻഡ്സ്കേപ്പ്';

  @override
  String get readerSaveProgress => 'പ്രോഗ്രസ് സേവ് ചെയ്യൂ';

  @override
  String get readerSaveProgressDesc =>
      'നിന്റെ പേജ് ഓർത്തുവയ്ക്കൂ, ചാപ്റ്ററുകൾ വായിച്ചതായി അടയാളപ്പെടുത്തൂ';

  @override
  String get readerReset => 'റീഡർ സെറ്റിംഗ്സ് റീസെറ്റ് ചെയ്യൂ';

  @override
  String get readerResetDesc => 'ഡിഫോൾട്ടിലേക്ക് തിരിച്ചു പോകൂ';

  @override
  String get readerResetConfirm =>
      'എല്ലാ റീഡർ ക്രമീകരണവും അതിൻ്റെ ഡിഫോൾട്ടിലേക്ക് പുനഃസജ്ജമാക്കണോ?';

  @override
  String get novelSize => 'ടെക്സ്റ്റ് വലുപ്പം';

  @override
  String get novelFont => 'ഫോണ്ട്';

  @override
  String get novelLineHeight => 'ലൈൻ ഹൈറ്റ്';

  @override
  String get novelParagraph => 'പാരഗ്രാഫ് സ്പെയ്സിംഗ്';

  @override
  String get novelMargin => 'മാർജിനുകൾ';

  @override
  String get novelTheme => 'റീഡർ തീം';

  @override
  String get novelThemeApp => 'ആപ്പ് തീം';

  @override
  String get novelThemeLight => 'ലൈറ്റ്';

  @override
  String get novelThemeSepia => 'സെപിയ';

  @override
  String get novelThemeDark => 'ഡാർക്ക്';

  @override
  String get novelThemeBlack => 'ബ്ലാക്ക്';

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
  String get novelJustify => 'ടെക്സ്റ്റ് ജസ്റ്റിഫൈ ചെയ്യൂ';

  @override
  String get novelJustifyDesc => 'ടെക്സ്റ്റ് രണ്ട് അരികുകളിലേക്കും ഒതുക്കൂ';

  @override
  String get trackProgressTitle => 'പ്രോഗ്രസ് സേവ് ചെയ്യണോ?';

  @override
  String trackProgressAnime(String name) {
    return 'കാണുമ്പോൾ $name നിന്റെ ലിസ്റ്റിൽ ട്രാക്ക് ചെയ്യണോ? ലോക്കൽ ആയി സൂക്ഷിക്കാൻ \"ഈ ഉപകരണത്തിൽ മാത്രം\" തിരഞ്ഞെടുക്കൂ, ഒന്നും സേവ് ചെയ്യേണ്ടെങ്കിൽ ഇല്ല.';
  }

  @override
  String trackProgressManga(String name) {
    return 'ഒരു ചാപ്റ്റർ തീരുമ്പോൾ $name നിന്റെ ലിസ്റ്റിൽ ട്രാക്ക് ചെയ്യണോ? ലോക്കൽ ആയി സൂക്ഷിക്കാൻ \"ഈ ഉപകരണത്തിൽ മാത്രം\" തിരഞ്ഞെടുക്കൂ, ഒന്നും സേവ് ചെയ്യേണ്ടെങ്കിൽ ഇല്ല.';
  }

  @override
  String trackProgressAnimeLocal(String name) {
    return 'നിങ്ങൾ കാണുമ്പോൾ ഈ ഉപകരണത്തിലെ നിങ്ങളുടെ ലിസ്റ്റിലേക്ക് $name-ലെ നിങ്ങളുടെ പുരോഗതി സംരക്ഷിക്കണോ?';
  }

  @override
  String trackProgressMangaLocal(String name) {
    return 'നിങ്ങൾ ഒരു അധ്യായം പൂർത്തിയാക്കുമ്പോൾ ഈ ഉപകരണത്തിലെ നിങ്ങളുടെ ലിസ്റ്റിലേക്ക് $name-ലെ നിങ്ങളുടെ പുരോഗതി സംരക്ഷിക്കണോ?';
  }

  @override
  String get downloadClearQueue => 'വ്യക്തമായ ക്യൂ';

  @override
  String downloadClearQueueConfirm(int count) {
    return 'ക്യൂവിലുള്ള എല്ലാ $count ഡൗൺലോഡുകളും റദ്ദാക്കണോ? ഇതിനകം ഡൗൺലോഡ് ചെയ്‌തത് ഇല്ലാതാക്കി.';
  }

  @override
  String downloadSelectedCount(int count) {
    return '$count തിരഞ്ഞെടുത്തു';
  }

  @override
  String get downloadSelectAll => 'എല്ലാം തിരഞ്ഞെടുക്കുക';

  @override
  String get downloadDeleteSelected => 'തിരഞ്ഞെടുത്തത് ഇല്ലാതാക്കുക';

  @override
  String downloadDeleteSelectedConfirm(int count) {
    return '$count ഡൗൺലോഡുകൾ ഇല്ലാതാക്കണോ? അവരുടെ ഫയലുകൾ ഉപകരണത്തിൽ നിന്ന് നീക്കം ചെയ്തു.';
  }

  @override
  String get castTitle => 'ഉപകരണത്തിലേക്ക് കാസ്‌റ്റ് ചെയ്യുക';

  @override
  String get castSearching =>
      'നിങ്ങളുടെ നെറ്റ്‌വർക്കിൽ ഉപകരണങ്ങൾക്കായി തിരയുന്നു...';

  @override
  String get castNoDevices =>
      'ഉപകരണങ്ങളൊന്നും കണ്ടെത്തിയില്ല. ടിവിയോ Chromecast-ഉം ഒരേ വൈഫൈയിലാണെന്ന് ഉറപ്പാക്കുക, തുടർന്ന് വീണ്ടും തിരയുക.';

  @override
  String get castRefresh => 'വീണ്ടും തിരയുക';

  @override
  String get castFailed => 'കാസ്റ്റിംഗ് ആരംഭിക്കാനായില്ല';

  @override
  String get castStop => 'കാസ്റ്റിംഗ് നിർത്തുക';

  @override
  String castNowCasting(String name) {
    return '$name എന്നതിലേക്ക് കാസ്റ്റുചെയ്യുന്നു';
  }

  @override
  String get castProtocolChromecast => 'Chromecast';

  @override
  String get castProtocolDlna => 'DLNA / സ്മാർട്ട് ടിവി';

  @override
  String get castProtocolRoku => 'റോക്കു';

  @override
  String get castRokuNote =>
      'റോക്കുവിന് റിപ്പോർട്ട് ചെയ്യാനോ സ്ഥാനം മാറ്റാനോ കഴിയില്ല';

  @override
  String get castControls => 'നിയന്ത്രണങ്ങൾ';

  @override
  String get castVolume => 'ടിവി വോളിയം';

  @override
  String castSkipPart(String name) {
    return '$name ഒഴിവാക്കുക';
  }

  @override
  String get trackProgressRememberSeries => 'ഈ സീരീസിനായി ഓർക്കുക';

  @override
  String get trackProgressYes => 'സേവ്';

  @override
  String get trackProgressReset =>
      'ഈ തരത്തിന് പ്രോഗ്രസ് സേവ് പ്രോംപ്റ്റ് റീസെറ്റ് ചെയ്തു, വീണ്ടും ചോദിക്കും';

  @override
  String get trackProgressNo => 'ഇല്ല';

  @override
  String get trackProgressOff => 'ഓഫ്';

  @override
  String get trackProgressLocal => 'ഈ ഉപകരണത്തിൽ മാത്രം';

  @override
  String get trackProgressSettingAnime => 'അനിമെ പ്രോഗ്രസ് ട്രാക്ക് ചെയ്യൂ';

  @override
  String get trackProgressSettingManga => 'മംഗ, നോവൽ പ്രോഗ്രസ് ട്രാക്ക് ചെയ്യൂ';

  @override
  String get trackProgressSettingDesc =>
      'ഒരു എപ്പിസോഡ് തുറക്കുമ്പോഴോ ചാപ്റ്റർ തീർക്കുമ്പോഴോ എന്തു ചെയ്യണം';

  @override
  String get trackProgressAsk => 'ചോദിക്കൂ';

  @override
  String get trackProgressAlways => 'എപ്പോഴും';

  @override
  String get dantotsuImport => 'Dantotsu-വിൽ നിന്ന് ഇമ്പോർട്ട് ചെയ്യൂ';

  @override
  String get dantotsuImportDesc =>
      'Dantotsu സെറ്റിംഗ്സ് ബാക്കപ്പ് വായിക്കൂ (.ani, അല്ലെങ്കിൽ എൻക്രിപ്റ്റഡ് .sani)';

  @override
  String get dantotsuPick => 'ഒരു Dantotsu ബാക്കപ്പ് തിരഞ്ഞെടുക്കൂ';

  @override
  String get dantotsuNothing => 'ഈ ഫയലിൽ ഇമ്പോർട്ട് ചെയ്യാൻ ഒന്നുമില്ല';

  @override
  String get dantotsuApply => 'തിരഞ്ഞെടുത്തത് ഇമ്പോർട്ട് ചെയ്യൂ';

  @override
  String dantotsuDone(int done, int total) {
    return '$total-ൽ $done ഇമ്പോർട്ട് ചെയ്തു';
  }

  @override
  String get dantotsuGroupAccounts => 'അക്കൗണ്ടുകൾ';

  @override
  String get dantotsuGroupAppearance => 'രൂപഭാവം';

  @override
  String get dantotsuGroupExtensions => 'എക്സ്റ്റൻഷനുകൾ';

  @override
  String get dantotsuGroupApp => 'ആപ്പ്';

  @override
  String get dantotsuGroupPlayer => 'പ്ലെയർ';

  @override
  String get dantotsuAnilist => 'AniList ലോഗിൻ';

  @override
  String get dantotsuMal => 'MyAnimeList ലോഗിൻ';

  @override
  String get dantotsuDiscord => 'Discord റിച്ച് പ്രസൻസ് ടോക്കൺ';

  @override
  String get dantotsuTheme => 'തീം';

  @override
  String get themePickerTitle => 'തീം';

  @override
  String get dantotsuReposAnime => 'അനിമെ എക്സ്റ്റൻഷൻ റിപ്പോസിറ്ററികൾ';

  @override
  String get dantotsuReposManga => 'മംഗ എക്സ്റ്റൻഷൻ റിപ്പോസിറ്ററികൾ';

  @override
  String get dantotsuReposNovel => 'നോവൽ എക്സ്റ്റൻഷൻ റിപ്പോസിറ്ററികൾ';

  @override
  String get dantotsuUpdates => 'അപ്ഡേറ്റ് പരിശോധന';

  @override
  String get dantotsuComments => 'കമന്റുകൾ';

  @override
  String get dantotsuActivity => 'AniList നോട്ടിഫിക്കേഷൻ പോളിംഗ്';

  @override
  String get dantotsuDns => 'DNS പ്രൊവൈഡർ';

  @override
  String get dantotsuPlayer => 'പ്ലെയർ വേഗതയും സബ്ടൈറ്റിൽ നിറങ്ങളും';

  @override
  String get dantotsuWarning =>
      'ഈ ഫയലിൽ ലോഗിൻ ടോക്കണുകൾ ഉണ്ട്. സ്വകാര്യമായി സൂക്ഷിക്കൂ.';

  @override
  String get novelIndent => 'പാരഗ്രാഫുകൾ ഇൻഡന്റ് ചെയ്യൂ';

  @override
  String get novelIndentDesc => 'ഓരോ പാരഗ്രാഫും ആദ്യ വരിയിൽ ഇൻഡന്റോടെ തുടങ്ങൂ';

  @override
  String get novelLetterSpacing => 'അക്ഷര അകലം';

  @override
  String get novelSectionTranslate => 'വിവർത്തനം';

  @override
  String get sectionExperimental => 'പരീക്ഷണാത്മകം';

  @override
  String get kitsuGraphqlDetail => 'വേഗമേറിയ ഡീറ്റെയിൽ പേജുകൾ (GraphQL)';

  @override
  String get kitsuGraphqlDetailDesc =>
      'ഒരു ടൈറ്റിലിനെ അതിന്റെ കഥാപാത്രങ്ങൾ, സ്റ്റാഫ്, നിന്റെ എൻട്രി എന്നിവയോടൊപ്പം ഒറ്റ റിക്വസ്റ്റിൽ ലോഡ് ചെയ്യൂ';

  @override
  String get togetherTitle => 'ഒരുമിച്ച് കാണാം';

  @override
  String get togetherIntro =>
      'കൂട്ടുകാരൻ അയച്ച റൂം ലിങ്ക് പേസ്റ്റ് ചെയ്യൂ. നീ ഉടൻ ചേരും, അവർ കാണാൻ തുടങ്ങുമ്പോൾ പ്ലെയർ തുറക്കും.';

  @override
  String togetherLinkConfirm(String room) {
    return 'റൂമിൽ ചേരണോ $room? എന്താണ് കളിക്കേണ്ടതെന്ന് ഹോസ്റ്റ് തിരഞ്ഞെടുക്കുന്നു, അവർ കാണാൻ തുടങ്ങുമ്പോൾ പ്ലെയർ സ്വയം തുറക്കുന്നു.';
  }

  @override
  String get togetherJoin => 'ചേരുക';

  @override
  String get togetherName => 'നിന്റെ പേര്';

  @override
  String get togetherConnecting => 'കണക്ട് ചെയ്യുന്നു…';

  @override
  String get togetherLeave => 'റൂം വിടൂ';

  @override
  String get togetherYou => 'നീ';

  @override
  String get togetherNoChat => 'മെസ്സേജുകൾ ഇതുവരെ ഇല്ല';

  @override
  String get togetherChatHint => 'മെസ്സേജ്';

  @override
  String get togetherCopyInvite => 'ഇൻവൈറ്റ് കോപ്പി ചെയ്യൂ';

  @override
  String get togetherShareInvite => 'ക്ഷണം പങ്കിടുക';

  @override
  String togetherShareText(String link) {
    return 'ഡാർട്ടോത്സുവിൽ എന്നോടൊപ്പം കാണുക: $link';
  }

  @override
  String get togetherInviteCopied => 'സെർവറും റൂമും കോപ്പി ചെയ്തു';

  @override
  String get togetherConnectionLost => 'കണക്ഷൻ പോയി';

  @override
  String togetherConnectedTo(String room) {
    return '$room-ൽ കണക്ട് ആയി';
  }

  @override
  String togetherFailed(String error) {
    return 'കണക്ട് ചെയ്യാനായില്ല: $error';
  }

  @override
  String togetherJoined(String name) {
    return '$name ചേർന്നു';
  }

  @override
  String togetherLeft(String name) {
    return '$name പോയി';
  }

  @override
  String togetherPaused(String name) {
    return '$name പോസ് ചെയ്തു';
  }

  @override
  String togetherResumed(String name) {
    return '$name തുടർന്നു';
  }

  @override
  String togetherSeeked(String name, String time) {
    return '$name $time-ലേക്ക് ചാടി';
  }

  @override
  String get togetherFollowFailed =>
      'ഹോസ്റ്റിന്റെ എപ്പിസോഡ് തുറക്കാനായില്ല. നീ തന്നെ തുറക്കൂ.';

  @override
  String get togetherJoinRole => 'റൂമിൽ ചേരൂ';

  @override
  String get togetherOpenHost => 'ഹോസ്റ്റിന്റെ എപ്പിസോഡ് തുറക്കൂ';

  @override
  String get togetherShowChat => 'ലൈവ് ചാറ്റ് കാണിക്കൂ';

  @override
  String get togetherWaitingHost =>
      'ഹോസ്റ്റ് ഒരു എപ്പിസോഡ് തുടങ്ങാൻ കാത്തിരിക്കുന്നു';

  @override
  String get togetherRoomLink => 'റൂം ലിങ്ക്';

  @override
  String get togetherBadLink => 'അത് ഒരു റൂം ലിങ്ക് അല്ല';

  @override
  String get togetherHostClosed => 'ഹോസ്റ്റ് റൂം അടച്ചു';

  @override
  String get togetherNowPlaying => 'ഇപ്പോൾ പ്ലേ ചെയ്യുന്നത്';

  @override
  String togetherWatchingCount(int count) {
    return '$count പേർ കാണുന്നു';
  }

  @override
  String togetherWantsPause(String user) {
    return '$user പോസ് ചെയ്യാൻ ആഗ്രഹിക്കുന്നു';
  }

  @override
  String togetherWantsResume(String user) {
    return '$user തുടരാൻ ആഗ്രഹിക്കുന്നു';
  }

  @override
  String get togetherChip => 'ഒരുമിച്ച്';

  @override
  String get togetherSettingsDesc => 'ലിങ്ക് വഴി കൂട്ടുകാരന്റെ റൂമിൽ ചേരൂ';

  @override
  String get novelBilingual => 'ഒറിജിനലും വിവർത്തനവും കാണിക്കൂ';

  @override
  String get novelBilingualDesc =>
      'ഓരോ പാരഗ്രാഫിലും ഒറിജിനൽ ടെക്സ്റ്റും താഴെ അതിന്റെ വിവർത്തനവും കാണിക്കും';

  @override
  String get novelTranslateTo => 'ഇതിലേക്ക് വിവർത്തനം ചെയ്യൂ';

  @override
  String get novelTranslateOff => 'ഓഫ്';

  @override
  String get novelSectionSpeech => 'ടെക്സ്റ്റ് ടു സ്പീച്ച്';

  @override
  String get novelSpeechRate => 'സംസാര വേഗത';

  @override
  String get novelSpeechPitch => 'സംസാര പിച്ച്';

  @override
  String get novelSpeak => 'ഉറക്കെ വായിക്കൂ';

  @override
  String get novelSpeakStop => 'ഉറക്കെ വായിക്കുന്നത് നിർത്തൂ';

  @override
  String get novelTranslate => 'ചാപ്റ്റർ വിവർത്തനം ചെയ്യൂ';

  @override
  String get novelTranslateShowOriginal => 'ഒറിജിനൽ കാണിക്കൂ';

  @override
  String novelTranslateFailed(String error) {
    return 'വിവർത്തനം പരാജയപ്പെട്ടു: $error';
  }

  @override
  String get novelSpeechUnavailable =>
      'ഈ ഉപകരണത്തിൽ ടെക്സ്റ്റ് ടു സ്പീച്ച് ലഭ്യമല്ല';

  @override
  String get novelSpeechVoice => 'ശബ്ദം';

  @override
  String get novelSpeechVoiceDefault => 'സിസ്റ്റം ഡിഫോൾട്ട്';

  @override
  String get novelSpeakPrevious => 'മുൻ വരി';

  @override
  String get novelSpeakNext => 'അടുത്ത വരി';

  @override
  String get novelTapPaging => 'പേജ് മറിക്കാൻ അരികുകളിൽ ടാപ്പ് ചെയ്യൂ';

  @override
  String get novelTapPagingDesc =>
      'പേജ് സ്ക്രോൾ ചെയ്യാൻ ഇടത്തോ വലത്തോ വശത്ത് ടാപ്പ് ചെയ്യൂ, നടുവിൽ നിയന്ത്രണങ്ങൾ കാണിക്കും';

  @override
  String get novelPaged => 'പേജ് തിരിയുന്നു';

  @override
  String get novelPagedDesc =>
      'അധ്യായത്തെ പേജുകളായി വിഭജിച്ച് സ്‌ക്രോൾ ചെയ്യുന്നതിന് പകരം സ്വൈപ്പ് ചെയ്യുക അല്ലെങ്കിൽ ടാപ്പുചെയ്യുക';

  @override
  String novelPageOf(int current, int total) {
    return 'പേജ് $current of $total';
  }

  @override
  String get novelPaginating => 'പേജുകൾ ഇടുന്നു';

  @override
  String get novelTools => 'ഉള്ളടക്കം, തിരയൽ, ഹൈലൈറ്റുകൾ';

  @override
  String get novelContents => 'ഉള്ളടക്കം';

  @override
  String get novelContentsEmpty => 'ഈ അധ്യായത്തിന് തലക്കെട്ടുകളൊന്നുമില്ല';

  @override
  String get novelSearch => 'തിരയുക';

  @override
  String get novelSearchHint => 'ഈ അധ്യായത്തിൽ തിരയുക';

  @override
  String get novelSearchNone => 'പൊരുത്തങ്ങളൊന്നുമില്ല';

  @override
  String novelSearchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count പൊരുത്തങ്ങൾ',
      one: '1 പൊരുത്തം',
    );
    return '$_temp0';
  }

  @override
  String get novelHighlights => 'ഹൈലൈറ്റുകൾ';

  @override
  String get novelHighlightsEmpty =>
      'കുറച്ച് ടെക്‌സ്‌റ്റ് തിരഞ്ഞെടുത്ത് അത് ഇവിടെ സൂക്ഷിക്കാൻ ഹൈലൈറ്റ് ടാപ്പ് ചെയ്യുക';

  @override
  String get novelHighlight => 'ഹൈലൈറ്റ് ചെയ്യുക';

  @override
  String get novelHighlightNote => 'ശ്രദ്ധിക്കുക';

  @override
  String get novelHighlightNoteHint => 'ഒരു കുറിപ്പ് ചേർക്കുക';

  @override
  String get novelHighlightRemove => 'ഹൈലൈറ്റ് നീക്കം ചെയ്യുക';

  @override
  String get novelHighlightFailed =>
      'ആ തിരഞ്ഞെടുപ്പിനെ വാചകവുമായി പൊരുത്തപ്പെടുത്താനായില്ല';

  @override
  String novelMinutesLeft(int count) {
    return '$count മിനിറ്റ് ബാക്കി';
  }

  @override
  String get novelBold => 'ബോൾഡ് ടെക്സ്റ്റ്';

  @override
  String get novelBoldDesc => 'കട്ടിയുള്ള വെയ്റ്റ് ഉപയോഗിക്കൂ';

  @override
  String readerFinishedChapter(String chapter) {
    return '$chapter തീർത്തു';
  }

  @override
  String readerNextUp(String chapter) {
    return 'അടുത്തത്: $chapter';
  }

  @override
  String readerPreviousUp(String chapter) {
    return 'മുമ്പത്തേത്: $chapter';
  }

  @override
  String get readerNoPages => 'ഈ ചാപ്റ്ററിൽ പേജുകൾ ഇല്ല';

  @override
  String get readerLoadingPages => 'പേജുകൾ ലോഡ് ചെയ്യുന്നു…';

  @override
  String get readerSlowPage => 'ഈ പേജ് ഇപ്പോഴും ലോഡ് ചെയ്യുന്നു…';

  @override
  String get readerPageFailed => 'ഈ പേജ് ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get playerShowComments => 'കമന്റുകൾ കാണിക്കൂ';

  @override
  String get playerHideComments => 'കമന്റുകൾ മറയ്ക്കൂ';

  @override
  String get playerSubtitles => 'സബ്ടൈറ്റിലുകൾ';

  @override
  String get playerSubtitlesOff => 'സബ്ടൈറ്റിലുകൾ ഓഫ്';

  @override
  String get playerAudio => 'ഓഡിയോ';

  @override
  String get playerAddSubtitle => 'സബ്ടൈറ്റിൽ ഫയൽ ചേർക്കൂ';

  @override
  String get playerAddAudio => 'ഓഡിയോ ഫയൽ ചേർക്കൂ';

  @override
  String get playerChapters => 'ചാപ്റ്ററുകൾ';

  @override
  String get playerSkipSubmit => 'ഒഴിവാക്കൽ സമയങ്ങൾ സമർപ്പിക്കുക';

  @override
  String get playerSkipSubmitDesc =>
      'ഈ എപ്പിസോഡിൽ ഓപ്പണിംഗ്, എൻഡിങ്ങ് അല്ലെങ്കിൽ റീക്യാപ്പ് എവിടെ തുടങ്ങുന്നു, അവസാനിക്കുന്നു എന്ന് അടയാളപ്പെടുത്തുകയും അത് AniSkip-മായി പങ്കിടുകയും ചെയ്യുക, അങ്ങനെ എല്ലാവർക്കും ഒഴിവാക്കുക ബട്ടൺ ലഭിക്കും.';

  @override
  String get playerSkipStart => 'ആരംഭിക്കുക';

  @override
  String get playerSkipEnd => 'അവസാനം';

  @override
  String get playerSkipUseNow => 'നിലവിലെ സ്ഥാനം ഉപയോഗിക്കുക';

  @override
  String get playerSkipSend => 'AniSkip-ലേക്ക് സമർപ്പിക്കുക';

  @override
  String get playerSkipSent =>
      'AniSkip-ലേക്ക് സമർപ്പിച്ച സമയങ്ങൾ ഒഴിവാക്കുക, നന്ദി';

  @override
  String playerSkipFailed(String error) {
    return 'AniSkip ഒഴിവാക്കിയ സമയങ്ങൾ നിരസിച്ചു: $error';
  }

  @override
  String get playerUnsupported =>
      'വീഡിയോ പ്ലെയർ ഈ ഉപകരണത്തിൽ റൺ ചെയ്യാൻ കഴിയില്ല (അതിൻ്റെ ആൻഡ്രോയിഡ് പതിപ്പ് ബണ്ടിൽ ചെയ്ത പ്ലേയർ ലൈബ്രറിക്ക് വളരെ പഴയതാണ്). വിശദാംശങ്ങൾ പകർത്താൻ ടാപ്പ് ചെയ്യുക.';

  @override
  String get playerSkipNoMal =>
      'ഈ ശീർഷകത്തിന് MyAnimeList ഐഡി ഇല്ല, AniSkip-ന് അത് എടുക്കാൻ കഴിയില്ല';

  @override
  String get playerNoChapters => 'ചാപ്റ്ററുകൾ ഇല്ല';

  @override
  String get playerTimestamp => 'ടൈംസ്റ്റാമ്പ്';

  @override
  String get playerAutoPlayDelay => 'അടുത്ത എപ്പിസോഡ് കൗണ്ട്ഡൗൺ';

  @override
  String get playerWatchedAt => 'കണ്ടതായി കണക്കാക്കേണ്ട സമയം';

  @override
  String playerNextIn(int seconds) {
    return 'അടുത്ത എപ്പിസോഡ് $seconds സെക്കൻഡിൽ';
  }

  @override
  String get playerPlayNow => 'ഇപ്പോൾ പ്ലേ ചെയ്യൂ';

  @override
  String playerAutoSkipOn(String name) {
    return '$name: ഈ ടൈറ്റിലിന് തനിയെ സ്കിപ്പ് ചെയ്യും';
  }

  @override
  String playerAutoSkipOff(String name) {
    return '$name: ഈ ടൈറ്റിലിന് തനിയെ സ്കിപ്പ് ചെയ്യില്ല';
  }

  @override
  String get playerAudioLanguage => 'ഇഷ്ടപ്പെട്ട ഓഡിയോ ഭാഷ';

  @override
  String get playerLanguageOrderHint =>
      'ഭാഷകളെ കോമ കൊണ്ട് വേർതിരിക്കൂ. ആദ്യം കിട്ടുന്നത് ഉപയോഗിക്കും.';

  @override
  String get playerPip => 'പിക്ചർ ഇൻ പിക്ചർ';

  @override
  String get playerAutoPip => 'വിടുമ്പോൾ പിക്ചർ ഇൻ പിക്ചർ';

  @override
  String get playerAutoPipDesc =>
      'ആപ്പ് വിടുമ്പോൾ ചെറിയ വിൻഡോയിൽ പ്ലേ ചെയ്യുന്നത് തുടരൂ';

  @override
  String get playerPipPlay => 'കളിക്കുക';

  @override
  String get playerPipPause => 'താൽക്കാലികമായി നിർത്തുക';

  @override
  String get playerPipBack => 'റിവൈൻഡ് ചെയ്യുക';

  @override
  String get playerPipForward => 'മുന്നോട്ട്';

  @override
  String get playerPipRestore => 'കളിക്കാരനിലേക്ക് മടങ്ങുക';

  @override
  String get playerPipActive => 'ഒരു ചെറിയ വിൻഡോയിൽ കളിക്കുന്നു';

  @override
  String get listDateAdded => 'പട്ടികയിൽ ചേർത്തു';

  @override
  String get listDateLastWatched => 'അവസാനം കണ്ടത്';

  @override
  String playerAutoPlaying(String title) {
    return 'അടുത്തതായി $title പ്ലേ ചെയ്യുന്നു…';
  }

  @override
  String playerShadersFailed(String error) {
    return 'ഷെയ്ഡറുകൾ ഇൻസ്റ്റാൾ ചെയ്യാനായില്ല: $error';
  }

  @override
  String playerChapter(int number) {
    return 'ചാപ്റ്റർ $number';
  }

  @override
  String get playerPerTitle => 'ഈ ടൈറ്റിലിന് മാത്രം';

  @override
  String get playerPerTitleDesc =>
      'ഈ ഓപ്ഷനുകൾ ഈ ടൈറ്റിലിന് മാത്രമായി സൂക്ഷിക്കൂ, നിന്റെ ഡിഫോൾട്ടുകൾ തൊടരുത്';

  @override
  String get playerSwapGestures => 'സ്വൈപ്പ് വശങ്ങൾ മാറ്റൂ';

  @override
  String get playerSwapGesturesDesc =>
      'ഇടതുവശത്ത് ബ്രൈറ്റ്‌നെസ്, വലതുവശത്ത് വോളിയം';

  @override
  String get playerOpenBig => 'വലിയ വ്യൂവിൽ തുറക്കൂ';

  @override
  String get playerOpenBigDesc =>
      'എപ്പിസോഡ് ലിസ്റ്റ് ഇല്ലാതെ പ്ലേയർ നേരിട്ട് ഫുൾസ്ക്രീനിൽ തുടങ്ങും';

  @override
  String get playerPauseOnBlur => 'ഫോക്കസ് പോയാൽ പോസ് ചെയ്യൂ';

  @override
  String get playerPauseOnBlurDesc =>
      'നോട്ടിഫിക്കേഷൻ പാനൽ പോലുള്ളവ ആപ്പിനെ മറച്ചാൽ പോസ് ആകും, തിരികെ വരുമ്പോൾ തുടരും';

  @override
  String get playerAudioOutput => 'ഓഡിയോ ഔട്ട്പുട്ട്';

  @override
  String get fontAppDefault => 'ആപ്പ് ഫോണ്ട്';

  @override
  String get fontImport => 'ഫോണ്ട് ഇമ്പോർട്ട് ചെയ്യൂ';

  @override
  String get fontSample =>
      'പെട്ടെന്നുള്ള തവിട്ട് കുറുക്കൻ മടിയനായ നായയുടെ മുകളിലൂടെ ചാടുന്നു';

  @override
  String get playerSubtitleDelay => 'സബ്ടൈറ്റിൽ ഡിലേ';

  @override
  String get playerAudioDelay => 'ഓഡിയോ ഡിലേ';

  @override
  String get playerDelayReset => 'റീസെറ്റ്';

  @override
  String get playerOnlineSubtitles => 'ഓൺലൈൻ സബ്ടൈറ്റിലുകൾ';

  @override
  String get playerOnlineSearchHint => 'ടൈറ്റിലും എപ്പിസോഡും';

  @override
  String get playerOnlineNone => 'സബ്ടൈറ്റിലുകൾ ഒന്നും കണ്ടില്ല';

  @override
  String playerOnlineFailed(String error) {
    return 'സബ്ടൈറ്റിൽ തിരയൽ പരാജയപ്പെട്ടു: $error';
  }

  @override
  String playerOnlineDownloadFailed(String error) {
    return 'ഈ സബ്ടൈറ്റിൽ ഡൗൺലോഡ് ചെയ്യാനായില്ല: $error';
  }

  @override
  String get playerOnlineMatch => 'ഈ ഫയലുമായി ചേരും';

  @override
  String get playerOnlineEpisode => 'എപ്പിസോഡ് മാച്ച്';

  @override
  String playerOnlineDownloads(int count) {
    return '$count ഡൗൺലോഡുകൾ';
  }

  @override
  String get playerSeekPreview => 'സീക്ക് പ്രിവ്യൂ';

  @override
  String get playerSeekPreviewDesc =>
      'സ്ക്രബ് ചെയ്യുമ്പോൾ സീക്ക് ബാറിന് മുകളിൽ ചെറിയ ഫ്രെയിം പ്രിവ്യൂ കാണിക്കൂ. രണ്ടാമതൊരു ലോ റെസല്യൂഷൻ ഡീകോഡർ തുറക്കും, അതിനാൽ സ്ട്രീമുകളിൽ കൂടുതൽ ഡാറ്റ ഉപയോഗിക്കും.';

  @override
  String get playerSettingsChip => 'സെറ്റിംഗ്സ്';

  @override
  String get playerAudioDevice => 'ഓഡിയോ ഡിവൈസ്';

  @override
  String get settingsDownloads => 'ഡൗൺലോഡുകൾ';

  @override
  String get settingsDownloadsDesc => 'ഓഫ്‌ലൈൻ എപ്പിസോഡുകൾ, ക്യൂ, ഓഫ്‌ലൈൻ മോഡ്';

  @override
  String get downloadsTitle => 'ഡൗൺലോഡുകൾ';

  @override
  String get widgetContinue => 'തുടരുക';

  @override
  String get widgetReleases => 'ഉടൻ റിലീസ് ചെയ്യുന്നു';

  @override
  String get widgetMore => 'കൂടാതെ പുരോഗതിയിലാണ്';

  @override
  String get widgetNothing => 'ഇനിയും ഒന്നും തുടരാനില്ല';

  @override
  String get downloadStorageTitle => 'സംഭരണം';

  @override
  String downloadStorageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഡൗൺലോഡുകൾ',
      one: '1 ഡൗൺലോഡ്',
    );
    return '$_temp0 · $size';
  }

  @override
  String downloadStorageWatched(String size) {
    return '$size ഇതിനകം കണ്ടു അല്ലെങ്കിൽ വായിച്ചു';
  }

  @override
  String get downloadFreeUp => 'ഇടം ശൂന്യമാക്കുക';

  @override
  String downloadFreeUpConfirm(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഡൗൺലോഡുകൾ കണ്ടു',
      one: '1 ഡൗൺലോഡ് കണ്ടു',
    );
    return 'ഇല്ലാതാക്കുക $_temp0 കൂടാതെ സൗജന്യ $size?';
  }

  @override
  String downloadFreed(String size) {
    return 'മോചിപ്പിച്ചു $size';
  }

  @override
  String get downloadDeleteWatched => 'ഇല്ലാതാക്കുക കണ്ടു';

  @override
  String get downloadDeleteAll => 'എല്ലാം ഇല്ലാതാക്കുക';

  @override
  String downloadDeleteAllConfirm(String title) {
    return '$title ൻ്റെ എല്ലാ ഡൗൺലോഡും ഇല്ലാതാക്കണോ?';
  }

  @override
  String get downloadNothingWatched =>
      'നിങ്ങൾ പൂർത്തിയാക്കിയതൊന്നും ഡൗൺലോഡ് ചെയ്തിട്ടില്ല';

  @override
  String get downloadStorageEmpty =>
      'ഡൗൺലോഡുകളൊന്നും സ്‌പെയ്‌സ് ഉപയോഗിക്കുന്നില്ല';

  @override
  String get downloadsOpenDesc => 'ക്യൂവും ഈ ഉപകരണത്തിൽ സേവ് ചെയ്തതെല്ലാം കാണൂ';

  @override
  String get downloadTitle => 'ഡൗൺലോഡ്';

  @override
  String get downloadMetaOnly => 'മെറ്റാഡാറ്റ മാത്രം';

  @override
  String get downloadMetaFailed => 'ടൈറ്റിൽ ഫോൾഡർ സൃഷ്‌ടിക്കാനായില്ല';

  @override
  String downloadMetaSaved(String path) {
    return 'സംരക്ഷിച്ചു. നിങ്ങളുടെ ഫയലുകൾ $path-ൽ ഇടുക';
  }

  @override
  String get downloadAlready => 'ഇതിനകം ഡൗൺലോഡ് ചെയ്തു അല്ലെങ്കിൽ ക്യൂവിലുണ്ട്';

  @override
  String get downloadPickStream => 'ഏത് സ്ട്രീം ഡൗൺലോഡ് ചെയ്യണം?';

  @override
  String get downloadPickSubtitle => 'ഏത് സബ്ടൈറ്റിൽ ഡൗൺലോഡ് ചെയ്യണം?';

  @override
  String get downloadPickAudio => 'ഏത് ഓഡിയോ ട്രാക്ക് ഡൗൺലോഡ് ചെയ്യണം?';

  @override
  String get downloadAudio => 'ഓഡിയോ';

  @override
  String get downloadHlsNeedsFfmpeg =>
      'ഈ സ്ട്രീം ഒരു HLS പ്ലേലിസ്റ്റ് ആണ്. ഡൗൺലോഡ് ചെയ്യാൻ FFmpeg ആഡ്-ഓൺ വേണം.';

  @override
  String get downloadSourceMissing =>
      'ഈ എപ്പിസോഡിന്റെ സോഴ്സ് ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല';

  @override
  String get downloadDashDrm => 'ഈ സ്ട്രീം DRM പരിരക്ഷിതമാണ്';

  @override
  String get downloadDashNoVideo => 'DASH മാനിഫെസ്റ്റിന് വീഡിയോ ഇല്ല';

  @override
  String get downloadWaitingConnection => 'കണക്ഷനായി കാത്തിരിക്കുന്നു';

  @override
  String get downloadSubtitles => 'സബ്ടൈറ്റിലുകൾ';

  @override
  String get downloadDownloaded => 'ഡൗൺലോഡ് ചെയ്തത്';

  @override
  String get downloadOffline => 'ഓഫ്‌ലൈൻ';

  @override
  String get downloadDelete => 'ഡൗൺലോഡ് ഡിലീറ്റ് ചെയ്യൂ';

  @override
  String get downloadCancel => 'റദ്ദാക്കൂ';

  @override
  String get downloadPause => 'പോസ്';

  @override
  String get downloadPaused => 'പോസ് ചെയ്തു';

  @override
  String get downloadResume => 'തുടരൂ';

  @override
  String get downloadPauseAll => 'എല്ലാം പോസ് ചെയ്യൂ';

  @override
  String get downloadResumeAll => 'എല്ലാം തുടരൂ';

  @override
  String get downloadQueuedState => 'ക്യൂവിൽ കാത്തിരിക്കുന്നു';

  @override
  String get downloadResolving => 'സ്ട്രീം എടുക്കുന്നു…';

  @override
  String get downloadUsedFallback =>
      'ചേരുന്ന സ്ട്രീം ഇല്ല, ആദ്യത്തേത് ഉപയോഗിച്ചു';

  @override
  String get downloadTabQueue => 'ക്യൂ';

  @override
  String get downloadTabDone => 'കഴിഞ്ഞു';

  @override
  String get downloadTabFailed => 'പരാജയപ്പെട്ടു';

  @override
  String get downloadEmptyQueue => 'ഒന്നും ഡൗൺലോഡ് ആകുന്നില്ല';

  @override
  String get downloadEmptyDone => 'ഇതുവരെ ഒന്നും ഡൗൺലോഡ് ചെയ്തിട്ടില്ല';

  @override
  String get downloadEmptyFailed => 'പരാജയപ്പെട്ട ഡൗൺലോഡുകൾ ഇല്ല';

  @override
  String get downloadNext => 'അടുത്ത എപ്പിസോഡ്';

  @override
  String downloadNextN(int count) {
    return 'അടുത്ത $count എപ്പിസോഡുകൾ';
  }

  @override
  String get downloadCustom => 'Custom amount…';

  @override
  String downloadCustomPrompt(int max) {
    return 'How many from here? (1–$max)';
  }

  @override
  String downloadUnwatched(int count) {
    return 'കാണാത്തവ എല്ലാം ($count)';
  }

  @override
  String downloadRange(int count) {
    return 'ഈ റേഞ്ച് ($count)';
  }

  @override
  String downloadAll(int count) {
    return 'എല്ലാ എപ്പിസോഡുകളും ($count)';
  }

  @override
  String downloadQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count എപ്പിസോഡുകൾ ക്യൂവിൽ ചേർത്തു',
      one: '1 എപ്പിസോഡ് ക്യൂവിൽ ചേർത്തു',
    );
    return '$_temp0';
  }

  @override
  String downloadFinished(String name) {
    return '$name ഡൗൺലോഡ് ചെയ്തു';
  }

  @override
  String downloadFailedBody(String name) {
    return '$name ഡൗൺലോഡ് പരാജയപ്പെട്ടു';
  }

  @override
  String downloadStorage(String size) {
    return 'ഡൗൺലോഡുകൾ $size ഉപയോഗിച്ചു';
  }

  @override
  String get downloadQueueHeader => 'ക്യൂ';

  @override
  String get downloadParallel => 'ഒരേസമയം ഡൗൺലോഡുകൾ';

  @override
  String get downloadParallelDesc =>
      'ഒരു സമയം ഒരു ഡൗൺലോഡ് അല്ലെങ്കിൽ പലതും ഒരുമിച്ച് ഓടിക്കൂ';

  @override
  String get downloadOneByOne => 'ഒന്നൊന്നായി';

  @override
  String get downloadNotifications => 'ഡൗൺലോഡ് നോട്ടിഫിക്കേഷനുകൾ';

  @override
  String get downloadNotificationsDesc =>
      'സിസ്റ്റം സപ്പോർട്ട് ചെയ്യുന്നിടത്ത് ലൈവ് പ്രോഗ്രസ്, അല്ലെങ്കിൽ ഡൗൺലോഡ് തീരുമ്പോൾ ഒരു കുറിപ്പ്';

  @override
  String get downloadNotifyLive => 'ലൈവ്';

  @override
  String get downloadNotifyDone => 'തീരുമ്പോൾ';

  @override
  String get downloadNotifyOff => 'ഓഫ്';

  @override
  String get downloadInfoFile => 'ഓരോ ഡൗൺലോഡിനും അടുത്ത് ഒരു ഇൻഫോ ഫയൽ എഴുതൂ';

  @override
  String get downloadInfoFileDesc =>
      'സ്ട്രീം, ക്വാളിറ്റി, സബ്ടൈറ്റിൽ, സ്കിപ്പ് സമയങ്ങൾ എന്നിവ ചെറിയ .json ഫയലായി സേവ് ചെയ്യും';

  @override
  String get offlineHeader => 'ഓഫ്‌ലൈൻ';

  @override
  String get offlineModeDesc =>
      'ഓട്ടോ ആണെങ്കിൽ ആപ്പ് കണക്ഷൻ ഇല്ലാതെ തുടങ്ങുമ്പോൾ മാത്രം ഓഫ്‌ലൈൻ ആകും. എപ്പോഴും ആണെങ്കിൽ നീ മാറ്റുംവരെ ഓഫ്‌ലൈൻ തന്നെ.';

  @override
  String get offlineModeOff => 'ഓഫ്';

  @override
  String get offlineModeAlways => 'എപ്പോഴും';

  @override
  String get offlineModeOn =>
      'ഓഫ്‌ലൈൻ മോഡ് ഓണാണ്. മാറ്റങ്ങൾ ഇവിടെ സേവ് ചെയ്യും, ഓൺലൈൻ ആകുമ്പോൾ അയയ്ക്കും.';

  @override
  String get offlineSaved =>
      'ഈ ഉപകരണത്തിൽ സേവ് ചെയ്തു, ഓൺലൈൻ ആകുമ്പോൾ സിങ്ക് ചെയ്യും';

  @override
  String offlineSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മാറ്റങ്ങൾ സിങ്ക് ചെയ്തു',
      one: '1 മാറ്റം സിങ്ക് ചെയ്തു',
    );
    return '$_temp0';
  }

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count മാറ്റങ്ങൾ സിങ്കിനായി കാത്തിരിക്കുന്നു',
      one: '1 മാറ്റം സിങ്കിനായി കാത്തിരിക്കുന്നു',
    );
    return '$_temp0';
  }

  @override
  String get offlinePendingTitle => 'സിങ്കിനായി കാത്തിരിക്കുന്ന മാറ്റങ്ങൾ';

  @override
  String get offlinePendingNone => 'ഒന്നും കാത്തിരിക്കുന്നില്ല';

  @override
  String get offlineSyncNow => 'ഇപ്പോൾ സിങ്ക് ചെയ്യൂ';

  @override
  String get offlineDiscard => 'ഉപേക്ഷിക്കൂ';

  @override
  String get downloadNotOffline =>
      'ഈ എപ്പിസോഡ് ഡൗൺലോഡ് ചെയ്തിട്ടില്ല, അതിനാൽ ഓഫ്‌ലൈനിൽ ലഭ്യമല്ല';

  @override
  String get offlineModeChip => 'ഓഫ്‌ലൈൻ';

  @override
  String get downloadNextChapter => 'അടുത്ത ചാപ്റ്റർ';

  @override
  String downloadNextChapters(int count) {
    return 'അടുത്ത $count ചാപ്റ്ററുകൾ';
  }

  @override
  String downloadUnread(int count) {
    return 'വായിക്കാത്തവ എല്ലാം ($count)';
  }

  @override
  String downloadAllChapters(int count) {
    return 'എല്ലാ ചാപ്റ്ററുകളും ($count)';
  }

  @override
  String downloadPagesProgress(int done, int total) {
    return '$done / $total പേജുകൾ';
  }

  @override
  String downloadPagesCount(int count) {
    return '$count പേജുകൾ';
  }

  @override
  String get downloadFfmpegTitle => 'FFmpeg ആഡ്-ഓൺ വേണം';

  @override
  String get downloadFfmpegBody =>
      'ഈ സ്ട്രീം ഒരു HLS പ്ലേലിസ്റ്റ് ആണ്. FFmpeg ആഡ്-ഓൺ അതിന്റെ കഷ്ണങ്ങൾ ചേർത്ത് ഒറ്റ mp4 ഫയലാക്കും. ഇല്ലെങ്കിൽ കഷ്ണങ്ങൾ ഒരു എപ്പിസോഡ് ഫോൾഡറിൽ സൂക്ഷിച്ച് അവിടെ നിന്ന് പ്ലേ ചെയ്യും.';

  @override
  String get downloadFfmpegInstall => 'ഇൻസ്റ്റാൾ';

  @override
  String get downloadFfmpegInstalling =>
      'FFmpeg ഇൻസ്റ്റാൾ ചെയ്യുന്നു, കുറച്ച് സമയമെടുക്കാം…';

  @override
  String get downloadFinishing => 'കഷ്ണങ്ങൾ ഒറ്റ ഫയലാക്കുന്നു…';

  @override
  String downloadSegmentsProgress(int done, int total) {
    return '$done / $total ഭാഗങ്ങൾ';
  }

  @override
  String get downloadTorrentNoFile =>
      'ഈ ടോറന്റിൽ ഡൗൺലോഡ് ചെയ്യാൻ വീഡിയോ ഫയൽ ഇല്ല';

  @override
  String downloadServiceText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഐറ്റങ്ങൾ ഡൗൺലോഡ് ചെയ്യുന്നു',
      one: '1 ഐറ്റം ഡൗൺലോഡ് ചെയ്യുന്നു',
    );
    return '$_temp0';
  }

  @override
  String get downloadAutoDelete => 'കണ്ട ഡൗൺലോഡുകൾ ഡിലീറ്റ് ചെയ്യൂ';

  @override
  String get downloadAutoDeleteDesc =>
      'നിന്റെ പ്രോഗ്രസ് ആ എപ്പിസോഡിലോ ചാപ്റ്ററിലോ എത്തുമ്പോൾ ഡൗൺലോഡ് നീക്കം ചെയ്യും';

  @override
  String get downloadConnections => 'ഒരു ഡൗൺലോഡിന് കണക്ഷനുകൾ';

  @override
  String get downloadConnectionsDesc =>
      'വലിയ ഫയലിനെ ഒരേസമയം എടുക്കുന്ന ഭാഗങ്ങളായി പിളർത്തും. ചില സെർവറുകൾ ഇത് പരിമിതപ്പെടുത്തും.';

  @override
  String get downloadPlayChoice => 'ഇതിൽ നിന്ന് പ്ലേ ചെയ്യൂ';

  @override
  String get downloadPlayLocalDesc => 'ഈ ഉപകരണത്തിൽ സേവ് ചെയ്ത ഫയൽ';

  @override
  String get downloadPlayStream => 'ഓൺലൈനായി സ്ട്രീം ചെയ്യൂ';

  @override
  String get downloadPlayStreamDesc => 'സോഴ്സിൽ നിന്ന് എപ്പിസോഡ് ലോഡ് ചെയ്യൂ';

  @override
  String get offlineFeedTitle => 'ഈ ഉപകരണത്തിൽ ഡൗൺലോഡ് ചെയ്തത്';

  @override
  String get offlineFeedEmpty =>
      'ഓൺലൈനിൽ ഇരിക്കുമ്പോൾ എന്തെങ്കിലും ഡൗൺലോഡ് ചെയ്താൽ അത് ഇവിടെ കാണും';

  @override
  String get offlineEnabled => 'ഓഫ്‌ലൈൻ മോഡ് ഓണാണ്';

  @override
  String get offlineDisabled => 'ഓഫ്‌ലൈൻ മോഡ് ഓഫാണ്';

  @override
  String get downloadReadChoice => 'ഇതിൽ നിന്ന് വായിക്കൂ';

  @override
  String get downloadReadLocalDesc => 'ഈ ഉപകരണത്തിൽ സേവ് ചെയ്ത പേജുകൾ';

  @override
  String get downloadReadOnline => 'ഓൺലൈനായി വായിക്കൂ';

  @override
  String get downloadReadOnlineDesc => 'സോഴ്സിൽ നിന്ന് ചാപ്റ്റർ ലോഡ് ചെയ്യൂ';

  @override
  String downloadDeleteConfirm(String name) {
    return '$name ഈ ഉപകരണത്തിൽ നിന്ന് ഡിലീറ്റ് ചെയ്യണോ?';
  }

  @override
  String downloadCancelConfirm(String name) {
    return '$name ഡൗൺലോഡ് റദ്ദാക്കണോ? ഇതുവരെ ഡൗൺലോഡ് ചെയ്തത് ഡിലീറ്റ് ചെയ്യപ്പെടും.';
  }

  @override
  String get downloadFfmpegFolder => 'ഫോൾഡറായി സൂക്ഷിക്കൂ';

  @override
  String offlineDiscardConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'അയയ്ക്കാത്ത $count മാറ്റങ്ങൾ ഉപേക്ഷിക്കണോ? ഇത് തിരിച്ചെടുക്കാനാവില്ല.',
      one: 'അയയ്ക്കാത്ത മാറ്റം ഉപേക്ഷിക്കണോ? ഇത് തിരിച്ചെടുക്കാനാവില്ല.',
    );
    return '$_temp0';
  }

  @override
  String get downloadWaitingWifi => 'Wi-Fi-ക്കായി കാത്തിരിക്കുന്നു';

  @override
  String get downloadWaitingMetered => 'മീറ്റേർഡ് കണക്ഷനിൽ പോസ് ചെയ്തു';

  @override
  String get downloadWifiOnly => 'Wi-Fi മാത്രം';

  @override
  String get downloadWifiOnlyDesc =>
      'മൊബൈൽ ഡാറ്റയിൽ ഇരിക്കുമ്പോൾ ഡൗൺലോഡുകൾ കാത്തിരിക്കും';

  @override
  String get downloadMetered => 'മീറ്റേർഡ് കണക്ഷനുകളിൽ പോസ് ചെയ്യൂ';

  @override
  String get downloadMeteredDesc =>
      'നിന്റെ ഉപകരണം മീറ്റേർഡ് എന്ന് അടയാളപ്പെടുത്തിയ Wi-Fi-യിലും കാത്തിരിക്കും';

  @override
  String get downloadSpeedLimit => 'സ്പീഡ് ലിമിറ്റ്';

  @override
  String get downloadSpeedLimitDesc => 'ആകെ ഡൗൺലോഡ് വേഗതയ്ക്ക് പരിധി വയ്ക്കും';

  @override
  String get downloadUnlimited => 'അൺലിമിറ്റഡ്';

  @override
  String get downloadMoveToTop => 'മുകളിലേക്ക് മാറ്റൂ';

  @override
  String downloadSwarm(int seeds, int peers) {
    return '$seeds സീഡുകൾ · $peers പിയറുകൾ';
  }

  @override
  String get downloadTorrentFile => 'ഏത് ഫയൽ?';

  @override
  String get downloadTorrentAuto => 'എപ്പിസോഡ് തനിയെ ചേർക്കൂ';

  @override
  String get downloadTorrentLoading => 'ടോറന്റ് വായിക്കുന്നു…';

  @override
  String get watchAutoSource => 'അടുത്ത സോഴ്സിലേക്ക് തനിയെ മാറൂ';

  @override
  String get watchAutoSourceDesc =>
      'സോഴ്സിന് ടൈറ്റിൽ കണ്ടെത്താനായില്ലെങ്കിലോ ലോഡ് പരാജയപ്പെട്ടാലോ, ഇൻസ്റ്റാൾ ചെയ്ത അടുത്ത സോഴ്സ് നോക്കൂ';

  @override
  String get extensionTest => 'എക്സ്റ്റൻഷനുകൾ ടെസ്റ്റ് ചെയ്യൂ';

  @override
  String get extensionTestCopy => 'പരാജയങ്ങളും അവയുടെ ലോഗുകളും കോപ്പി ചെയ്യൂ';

  @override
  String get extensionTestQuery => 'തിരയൽ വാക്ക്';

  @override
  String get extensionTestRun => 'ഓടിക്കൂ';

  @override
  String get extensionTestStop => 'നിർത്തൂ';

  @override
  String get extensionTestNone =>
      'ഈ തരത്തിൽ ഇൻസ്റ്റാൾ ചെയ്ത എക്സ്റ്റൻഷനുകൾ ഇല്ല';

  @override
  String get extensionTestNotRun => 'ഇതുവരെ ടെസ്റ്റ് ചെയ്തിട്ടില്ല';

  @override
  String get extensionTestSearch => 'തിരയൂ';

  @override
  String get extensionTestDetail => 'വിശദാംശങ്ങൾ';

  @override
  String get extensionTestUnits => 'എപ്പിസോഡുകൾ / ചാപ്റ്ററുകൾ';

  @override
  String get extensionTestLinks => 'സ്ട്രീമുകൾ / പേജുകൾ';

  @override
  String extensionTestFailedAt(String step) {
    return '$step-ൽ പരാജയപ്പെട്ടു';
  }

  @override
  String extensionTestSummary(int done, int total, int passed, int failed) {
    return '$total-ൽ $done ടെസ്റ്റ് ചെയ്തു · $passed വിജയിച്ചു · $failed പരാജയപ്പെട്ടു';
  }

  @override
  String get extensionTestCopyLogs => 'മുഴുവൻ ലോഗുകളോടെ എല്ലാം കോപ്പി ചെയ്യൂ';

  @override
  String get onboardingFeaturesTitle => 'എല്ലാം ഒരിടത്ത്';

  @override
  String get onboardingFeaturesBody =>
      'നീ ട്രാക്ക് ചെയ്യുന്നതും കാണുന്നതും വായിക്കുന്നതുമെല്ലാം, ആപ്പുകൾ മാറിമാറി ഉപയോഗിക്കാതെ.';

  @override
  String get onboardingFeatureTrack => 'എല്ലാം ട്രാക്ക് ചെയ്യൂ';

  @override
  String get onboardingFeatureTrackDesc =>
      'AniList, MyAnimeList, Simkl, Kitsu, MangaBaka എന്നിവയിലെ ലിസ്റ്റുകൾ, പ്രോഗ്രസ്, സ്കോറുകൾ.';

  @override
  String get onboardingFeatureWatch => 'കാണൂ, വായിക്കൂ';

  @override
  String get onboardingFeatureWatchDesc =>
      'എക്സ്റ്റൻഷനുകൾ ഇൻസ്റ്റാൾ ചെയ്ത് അനിമെ സ്ട്രീം ചെയ്യൂ, മംഗയും നോവലുകളും ആപ്പിൽ തന്നെ വായിക്കൂ.';

  @override
  String get onboardingFeatureOffline => 'ഓഫ്‌ലൈനിലും തുടരൂ';

  @override
  String get onboardingFeatureOfflineDesc =>
      'എപ്പിസോഡുകളും ചാപ്റ്ററുകളും ഡൗൺലോഡ് ചെയ്ത് കണക്ഷൻ ഇല്ലാതെയും തുടരൂ.';

  @override
  String get onboardingFeatureSync => 'ലിസ്റ്റുകൾ സിങ്കിൽ നിർത്തൂ';

  @override
  String get onboardingFeatureSyncDesc =>
      'നിന്റെ ലിസ്റ്റ് സർവീസുകളിലുടനീളം പകർത്തൂ, അല്ലെങ്കിൽ ആരാണോ മുന്നിൽ അത് ജയിക്കട്ടെ.';

  @override
  String get onboardingServices => 'ഇവയുമായി പ്രവർത്തിക്കും';

  @override
  String sourceNotifyOn(String source) {
    return '$source ന് പുതിയ എന്തെങ്കിലും ലഭിക്കുമ്പോൾ നിങ്ങളോട് പറയും';
  }

  @override
  String get sourceNotifyOff => 'അറിയിപ്പുകൾ റിലീസ് ചെയ്യുക';

  @override
  String get sourceNotifyNeedsSource =>
      'ആദ്യം പൊരുത്തമുള്ള ഒരു ഉറവിടം തിരഞ്ഞെടുക്കുക';

  @override
  String sourceNotifyAllOut(int count) {
    return 'എല്ലാം ($count) ഇതിനകം പുറത്തായി, കാത്തിരിക്കാൻ ഒന്നുമില്ല';
  }

  @override
  String get sourceNotifyTooltipOn => 'റിലീസ് അറിയിപ്പുകൾ നിർത്തുക';

  @override
  String get sourceNotifyTooltipOff =>
      'പുതിയ റിലീസുകളെക്കുറിച്ച് എന്നെ അറിയിക്കുക';

  @override
  String sourceFoundEpisode(String number, String source) {
    return 'എപ്പിസോഡ് $number $source-ന് പുറത്തിറങ്ങി';
  }

  @override
  String sourceFoundEpisodes(String from, String to, String source) {
    return 'എപ്പിസോഡുകൾ $from–$to $source-ൽ പുറത്തിറങ്ങി';
  }

  @override
  String sourceFoundChapter(String number, String source) {
    return 'ചാപ്റ്റർ $number $source-ന് പുറത്തിറങ്ങി';
  }

  @override
  String sourceFoundChapters(String from, String to, String source) {
    return 'അധ്യായങ്ങൾ $from–$to $source-ന് പുറത്ത്';
  }

  @override
  String sourceFoundSummary(int count) {
    return '$count തലക്കെട്ടുകൾക്ക് പുതിയ എന്തെങ്കിലും ഉണ്ട്';
  }

  @override
  String get navSources => 'ഉറവിടങ്ങൾ';

  @override
  String sourceInactiveOpen(String manager) {
    return 'ഈ ഉറവിടം $manager-യുടേതാണ്, അത് സജീവമായ വിപുലീകരണ സേവനമല്ല';
  }

  @override
  String get sourceAlertsHeader => 'അറിയിപ്പുകൾ റിലീസ് ചെയ്യുക';

  @override
  String get sourceAlertsSwitch =>
      'സബ്‌സ്‌ക്രൈബ് ചെയ്‌ത ശീർഷകങ്ങൾ പരിശോധിക്കുക';

  @override
  String get sourceAlertsSwitchDesc =>
      'ഓരോ തവണയും ആപ്പ് തുറക്കുമ്പോൾ, ശീർഷകങ്ങൾക്കായി നിങ്ങൾ ബെൽ ഓണാക്കി';

  @override
  String get sourceSkipUnstarted =>
      'നിങ്ങൾ ആരംഭിച്ചിട്ടില്ലാത്ത ശീർഷകങ്ങൾ ഒഴിവാക്കുക';

  @override
  String get sourceSkipUnstartedDesc =>
      'ഇതുവരെ ഒന്നും കാണുകയോ വായിക്കുകയോ ചെയ്തിട്ടില്ല, എന്നാൽ എപ്പിസോഡുകൾ ഇതിനകം നിലവിലുണ്ട്';

  @override
  String get sourceSkipUnseen =>
      'നിങ്ങൾക്ക് കാണാത്ത എപ്പിസോഡുകൾ ഉള്ളപ്പോൾ ഒഴിവാക്കുക';

  @override
  String get sourceSkipUnseenDesc =>
      'നിങ്ങൾ ഇപ്പോഴും എപ്പിസോഡുകൾ റിലീസ് ചെയ്തിട്ടുണ്ട്';

  @override
  String get sourceManage => 'സബ്സ്ക്രിപ്ഷനുകൾ';

  @override
  String sourceManageDesc(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count തലക്കെട്ടുകൾ',
      one: '1 തലക്കെട്ട്',
      zero: 'ശീർഷകങ്ങളൊന്നുമില്ല',
    );
    return '$_temp0';
  }

  @override
  String get sourceCheckNow => 'ഇപ്പോൾ പരിശോധിക്കുക';

  @override
  String get sourceCheckNowDesc =>
      'ഷെഡ്യൂളും ഒഴിവാക്കൽ നിയമങ്ങളും അവഗണിക്കുന്നു';

  @override
  String get sourceChecking => 'പരിശോധിക്കുന്നു...';

  @override
  String sourceCheckResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count തലക്കെട്ടുകൾക്ക് പുതിയ എന്തെങ്കിലും ഉണ്ട്',
      one: '1 ശീർഷകത്തിൽ പുതിയ എന്തെങ്കിലും ഉണ്ട്',
      zero: 'പുതിയതായി ഒന്നുമില്ല',
    );
    return '$_temp0';
  }

  @override
  String get sourceEmpty => 'ഇതുവരെ സബ്‌സ്‌ക്രിപ്‌ഷനുകളൊന്നുമില്ല';

  @override
  String get sourceEmptyMessage =>
      'പുതിയവയെക്കുറിച്ച് പറയാൻ ഒരു ശീർഷകത്തിൻ്റെ എപ്പിസോഡുകൾക്ക് മുകളിലുള്ള ബെൽ ടാപ്പുചെയ്യുക';

  @override
  String get sourceAll => 'എല്ലാം';

  @override
  String sourceInactive(String manager) {
    return 'നിഷ്ക്രിയം: $manager';
  }

  @override
  String sourceMissingDesc(String source) {
    return 'ഈ വിപുലീകരണ സേവനത്തിൽ $source ഇൻസ്റ്റാൾ ചെയ്തിട്ടില്ല';
  }

  @override
  String get sourceUnreachable => 'ഉറവിടം പ്രതികരിക്കുന്നില്ല';

  @override
  String get sourceFinished => 'തീർന്നു';

  @override
  String get sourceSkippedCompleted => 'ഒഴിവാക്കി: പൂർത്തിയായി';

  @override
  String get sourceSkippedUnstarted => 'ഒഴിവാക്കി: ആരംഭിച്ചിട്ടില്ല';

  @override
  String get sourceSkippedUnseen => 'ഒഴിവാക്കി: കാണാത്ത എപ്പിസോഡുകൾ';

  @override
  String get sourceWaiting => 'അടുത്ത റിലീസിനായി കാത്തിരിക്കുന്നു';

  @override
  String sourceNextCheck(String when) {
    return 'അടുത്ത പരിശോധന $when';
  }

  @override
  String get sourceSoon => 'ഉടൻ';

  @override
  String sourceInHours(int count) {
    return '${count}h-ൽ';
  }

  @override
  String sourceInDays(int count) {
    return '${count}d-ൽ';
  }

  @override
  String sourceLatest(String number) {
    return 'ഏറ്റവും പുതിയത്: $number';
  }

  @override
  String get sourceMute => 'നിശബ്ദമാക്കുക';

  @override
  String get sourceUnmute => 'അൺമ്യൂട്ട് ചെയ്യുക';

  @override
  String get sourceMuted => 'നിശബ്ദമാക്കി';

  @override
  String get sourceUnsubscribe => 'അൺസബ്സ്ക്രൈബ് ചെയ്യുക';

  @override
  String get sourcePickAnother => 'മറ്റൊരു ഉറവിടം തിരഞ്ഞെടുക്കുക';

  @override
  String get sourceOpenExtensions => 'വിപുലീകരണങ്ങൾ തുറക്കുക';

  @override
  String get sourceNoticesEmpty => 'ഇതുവരെ റിലീസ് അറിയിപ്പുകളൊന്നുമില്ല';

  @override
  String get sourceNoticesEmptyMessage =>
      'നിങ്ങൾ സബ്‌സ്‌ക്രൈബ് ചെയ്‌ത ശീർഷകങ്ങളിൽ നിന്നുള്ള പുതിയ എപ്പിസോഡുകളും അധ്യായങ്ങളും ഇവിടെ കാണിക്കും';

  @override
  String get sourceOpenTitle => 'തലക്കെട്ട് തുറക്കുക';

  @override
  String get extensionsLoading => 'വിപുലീകരണങ്ങൾ ലോഡുചെയ്യുന്നു...';

  @override
  String get updateWhatsNew => 'എന്താണ് പുതിയത്';

  @override
  String get updateLater => 'പിന്നീട്';

  @override
  String get updateSkipVersion => 'ഈ പതിപ്പ് ഒഴിവാക്കുക';

  @override
  String get updatePreparing => 'തയ്യാറെടുക്കുന്നു...';

  @override
  String get updateDownloading => 'ഡൗൺലോഡ് ചെയ്യുന്നു';

  @override
  String get updateInstalling => 'ഇൻസ്റ്റാൾ ചെയ്യുന്നു...';

  @override
  String updateSizeOf(String done, String total) {
    return '$done of $total';
  }

  @override
  String updateSpeed(String speed) {
    return '$speed/സെ';
  }

  @override
  String updateReleased(String date) {
    return 'റിലീസ് $date';
  }

  @override
  String get updateNoAsset => 'ഈ റിലീസിന് നിങ്ങളുടെ ഉപകരണത്തിന് ഡൗൺലോഡ് ഇല്ല';

  @override
  String get updateUpToDate => 'നിങ്ങൾ ഏറ്റവും പുതിയ പതിപ്പിലാണ്';

  @override
  String get updateIosHint =>
      'iOS ബിൽഡുകൾ ആപ്പ് സ്റ്റോറിൽ ഇല്ല. റിലീസ് പേജിൽ നിന്ന് .ipa എടുത്ത് AltStore അല്ലെങ്കിൽ SideStore ഉപയോഗിച്ച് സൈഡ്‌ലോഡ് ചെയ്യുക';

  @override
  String get updateOpenedBrowser => 'നിങ്ങളുടെ ബ്രൗസർ പരിശോധിക്കുക';

  @override
  String get updateTryAgain => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get settingsNotifications => 'അറിയിപ്പുകൾ';

  @override
  String get settingsNotificationsDesc =>
      'നിങ്ങളുടെ ലിസ്‌റ്റുകൾ, പുതിയ എപ്പിസോഡുകൾ, ചാപ്റ്ററുകൾ, കമൻ്റ് മറുപടികൾ എന്നിവയ്‌ക്കായുള്ള അലേർട്ടുകൾ';

  @override
  String get settingsAboutUpdates => 'വിവരങ്ങളും അപ്‌ഡേറ്റുകളും';

  @override
  String get settingsAboutUpdatesDesc =>
      'ആപ്പ് അപ്‌ഡേറ്റുകൾ, പതിപ്പ്, ലോഗുകൾ, ലിങ്കുകൾ, പിന്തുണ എന്നിവ';

  @override
  String get settingsGroupAccount => 'നിങ്ങളുടെ അക്കൗണ്ട്';

  @override
  String get settingsGroupContent => 'ഉള്ളടക്കം';

  @override
  String get settingsGroupApp => 'ആപ്പ്';

  @override
  String get settingsAnimeDesc =>
      'പ്ലെയർ, സബ്ടൈറ്റിലുകൾ, സ്കിപ്പിംഗ്, എപ്പിസോഡ് ലിസ്റ്റ്, എപ്പിസോഡ് വിശദാംശങ്ങൾ';

  @override
  String get settingsMangaDesc =>
      'റീഡർ മോഡ്, നിയന്ത്രണങ്ങൾ, ഡിസ്പ്ലേ, ചാപ്റ്റർ ട്രാക്കിംഗ്';

  @override
  String get settingsNovelDesc =>
      'വാചകം, പേജ് തിരിയുക, വിവർത്തനം ചെയ്യുക, ഉറക്കെ വായിക്കുക';

  @override
  String get settingsLocalPlay => 'പ്രാദേശിക കളി';

  @override
  String get settingsLocalPlayDesc =>
      'ഫയലുകൾ, ഫോൾഡറുകൾ, നെറ്റ്‌വർക്ക് സ്ട്രീമുകൾ, ടോറൻ്റുകൾ എന്നിവ പ്ലേ ചെയ്യുക അല്ലെങ്കിൽ ഒരു പുസ്തകം തുറക്കുക';

  @override
  String get settingsLocalPlayVideo => 'വീഡിയോ';

  @override
  String get settingsLocalPlayBooks => 'പുസ്തകങ്ങൾ';

  @override
  String get settingsWatchSections => 'വിഭാഗങ്ങൾ';

  @override
  String get settingsSectionLists => 'എപ്പിസോഡും ചാപ്റ്റർ ലിസ്റ്റുകളും';

  @override
  String get settingsSectionProgress => 'പുരോഗതി ട്രാക്കിംഗ്';

  @override
  String get updateChannelDesc =>
      'സ്ഥിരതയുള്ളതാണ് പരീക്ഷിച്ച റിലീസ്. പ്രീ-റിലീസിനും ആൽഫയ്ക്കും പുതിയ ഫീച്ചറുകൾ ഉടൻ ലഭിക്കുന്നു, പക്ഷേ തകർന്നേക്കാം';

  @override
  String get checkNowDesc => 'ഉടൻ തന്നെ ഒരു പുതിയ പതിപ്പിനായി തിരയുക';

  @override
  String get generalSectionBasics => 'ഭാഷയും പെരുമാറ്റവും';

  @override
  String get generalSectionSecurity => 'സുരക്ഷ';

  @override
  String get generalSectionPrivacy => 'സ്വകാര്യത';

  @override
  String get secPlayerPlayback =>
      'ഡിഫോൾട്ട് വേഗത, ഓട്ടോ പ്ലേ, വീഡിയോ ഫിറ്റ്, ഓറിയൻ്റേഷൻ, ചിത്രത്തിൽ ചിത്രം';

  @override
  String get secPlayerSkip =>
      'ഓപ്പണിംഗുകൾ, അവസാനങ്ങൾ, റീക്യാപ്പുകൾ എന്നിവ സ്വയമേവ ഒഴിവാക്കുക';

  @override
  String get secPlayerControls =>
      'ആംഗ്യങ്ങൾ സ്വൈപ്പുചെയ്‌ത് പിടിക്കുക, ടാപ്പ് ചെയ്‌ത് പ്രിവ്യൂ തേടുക';

  @override
  String get secPlayerSubtitles => 'ഭാഷകൾ, രൂപം, സബ്ടൈറ്റിൽ റെൻഡറിംഗ്';

  @override
  String get secPlayerShaders =>
      'ആനിമേഷൻ അപ്‌സ്‌കേലിംഗും നിങ്ങളുടെ സ്വന്തം ഷേഡറുകളും';

  @override
  String get secPlayerEngine =>
      'ഡീകോഡർ, വീഡിയോ, ഓഡിയോ ഔട്ട്പുട്ട്, ബഫറിംഗ്. പ്ലേബാക്ക് പ്രശ്‌നങ്ങളുണ്ടെങ്കിൽ മാത്രം ഇവ മാറ്റുക';

  @override
  String get secPlayerMpv => 'mpv.conf, സ്ക്രിപ്റ്റുകളും വിപുലമായ ട്യൂണിംഗും';

  @override
  String get secAnimeList => 'ഫില്ലർ എപ്പിസോഡുകളും കാണാത്ത ലഘുചിത്രങ്ങളും';

  @override
  String get secProgress =>
      'നിങ്ങൾ കണ്ടതോ വായിച്ചതോ ആയ പുരോഗതി നിങ്ങളുടെ ലിസ്റ്റിൽ സംരക്ഷിക്കപ്പെടുമ്പോൾ';

  @override
  String get secAnimeDetails =>
      'എപ്പിസോഡ് ശീർഷകങ്ങളും ലഘുചിത്രങ്ങളും സംഗ്രഹങ്ങളും എവിടെ നിന്നാണ് വരുന്നത്';

  @override
  String get secReaderReading =>
      'റീഡിംഗ് മോഡ്, പേജ് ടേണിംഗ്, സൂം, അടുത്ത അദ്ധ്യായം';

  @override
  String get secReaderControls =>
      'സോണുകൾ, വോളിയം കീകൾ, യാന്ത്രിക സ്ക്രോൾ എന്നിവ ടാപ്പ് ചെയ്യുക';

  @override
  String get secReaderDisplay =>
      'പശ്ചാത്തലം, തെളിച്ചം, പൂർണ്ണസ്ക്രീൻ, പേജ് നമ്പർ';

  @override
  String get secNovelText =>
      'ഫോണ്ട്, വലിപ്പം, സ്‌പെയ്‌സിംഗ്, മാർജിനുകൾ, പേജ് ടേണിംഗ്';

  @override
  String get secNovelTranslate =>
      'നിങ്ങൾ വായിക്കുമ്പോൾ അധ്യായങ്ങൾ വിവർത്തനം ചെയ്യുക';

  @override
  String get secNovelSpeech => 'ഉറക്കെ വായിക്കുന്നതിനുള്ള ശബ്ദം, വേഗത, പിച്ച്';

  @override
  String get secNotifyAbout =>
      'ഏത് തരത്തിലുള്ള പ്രവർത്തനമാണ് അലേർട്ട് അയയ്ക്കേണ്ടതെന്ന് തിരഞ്ഞെടുക്കുക';

  @override
  String get layoutTitle => 'ലേഔട്ട്';

  @override
  String get layoutDesc =>
      'ബാറുകളിലെ ബട്ടണുകൾ തിരഞ്ഞെടുക്കുക, നീക്കുക, മറയ്ക്കുക';

  @override
  String get layoutHint =>
      'അത് നീക്കാൻ ഒരു ബട്ടൺ വലിച്ചിടുക (ടച്ച് സ്ക്രീനിൽ ആദ്യം പിടിക്കുക). മുറിക്കാനോ നീക്കാനോ മറയ്ക്കാനോ ഒരെണ്ണം ടാപ്പുചെയ്യുക';

  @override
  String layoutDropInto(String zone) {
    return 'ഡ്രോപ്പ് ഇൻ: $zone';
  }

  @override
  String layoutCutting(String name) {
    return '$name നീക്കുന്നു. ഇത് സ്ഥാപിക്കാൻ ഒരു പേസ്റ്റ് ബട്ടൺ അമർത്തുക';
  }

  @override
  String get layoutTitleFixed => 'തലക്കെട്ട്';

  @override
  String get layoutZoneTopStart => 'ശീർഷകത്തിന് മുമ്പുള്ള മുകളിലെ ബാർ';

  @override
  String get layoutZoneTopEnd => 'ശീർഷകത്തിന് ശേഷം മുകളിലെ ബാർ';

  @override
  String get layoutZoneBottomStart => 'താഴെയുള്ള ബാർ, ഇടത്';

  @override
  String get layoutZoneBottomEnd => 'താഴെയുള്ള ബാർ, വലത്';

  @override
  String get layoutZoneSecondRow =>
      'മറച്ചിരിക്കുന്നു: സാധാരണ കാഴ്ചയിൽ രണ്ടാമത്തെ വരി';

  @override
  String get layoutZoneOverflow => 'മറച്ചിരിക്കുന്നു: കൂടുതൽ മെനുവിൽ';

  @override
  String get layoutEmptyZone => 'ഇവിടെ ഡ്രോപ്പ് ബട്ടണുകൾ';

  @override
  String get layoutCut => 'മുറിക്കുക';

  @override
  String get layoutPaste => 'ഇവിടെ ഒട്ടിക്കുക';

  @override
  String get layoutHide => 'മറയ്ക്കുക';

  @override
  String layoutMoveTo(String zone) {
    return '$zone എന്നതിലേക്ക് നീക്കുക';
  }

  @override
  String get layoutReset => 'സ്ഥിരസ്ഥിതിയിലേക്ക് പുനഃസജ്ജമാക്കുക';

  @override
  String get layoutMore => 'കൂടുതൽ';

  @override
  String get sourceWhyAction => 'എന്തുകൊണ്ട് ജാഗ്രതയില്ല?';

  @override
  String get sourceWhyStatus => 'നില';

  @override
  String get sourceWhyLastCheck => 'അവസാനം പരിശോധിച്ചത്';

  @override
  String get sourceWhyNever => 'ഇതുവരെ ഇല്ല';

  @override
  String get sourceWhyNextCheck => 'അടുത്ത പരിശോധന';

  @override
  String get sourceWhyNewest => 'ഉറവിടത്തിൽ ഏറ്റവും പുതിയത്';

  @override
  String get sourceWhyProgress => 'നിങ്ങളുടെ പുരോഗതി';

  @override
  String get sourceWhyListStatus => 'ലിസ്റ്റ് നില';

  @override
  String get sourceWhyFailures => 'തുടർച്ചയായി പരിശോധനകൾ പരാജയപ്പെട്ടു';

  @override
  String get sourceWhyLastRelease => 'അവസാനം കണ്ട പുതിയ റിലീസ്';

  @override
  String get sourceWhyVerdictNew =>
      'ഉറവിടം അത് ലിസ്‌റ്റ് ചെയ്‌ത് അടുത്ത ചെക്ക് റൺ ചെയ്താലുടൻ ഒരു പുതിയ പതിപ്പ് ഇവിടെ ദൃശ്യമാകും.';

  @override
  String get sourceWhyVerdictAhead =>
      'ഉറവിടം നിങ്ങളുടെ പുരോഗതിക്ക് മുമ്പിലാണ്, അതിനാൽ നിങ്ങളോട് അതിനെക്കുറിച്ച് ഒരിക്കൽ പറഞ്ഞു. അടുത്ത അലേർട്ട് ലഭിക്കാൻ ഇത് വരെ വായിക്കുകയോ കാണുകയോ ചെയ്യുക.';

  @override
  String get sourceWhyVerdictSkipped =>
      'മുകളിലുള്ള നിയമങ്ങളാൽ ഈ തലക്കെട്ട് ഒഴിവാക്കിയിരിക്കുന്നു. അറിയിപ്പ് ക്രമീകരണങ്ങളിൽ അവ മാറ്റുക, അല്ലെങ്കിൽ ഏതുവിധേനയും പ്രവർത്തിപ്പിക്കാൻ ഇപ്പോൾ പരിശോധിക്കുക.';

  @override
  String get sourceWhyVerdictBroken =>
      'ഉറവിടത്തിൽ എത്തിച്ചേരാനാകാത്തതോ നീക്കം ചെയ്തതോ ആയതിനാൽ ഒന്നും പരിശോധിക്കുന്നില്ല.';

  @override
  String get sourceWhyVerdictMuted =>
      'ഈ സബ്‌സ്‌ക്രിപ്‌ഷൻ നിശബ്ദമാക്കിയിരിക്കുന്നു.';

  @override
  String get externalPlayerTitle => 'മറ്റൊരിടത്ത് സ്ട്രീം തുറക്കുക';

  @override
  String get externalCopyUrl => 'സ്ട്രീം ലിങ്ക് പകർത്തുക';

  @override
  String get externalCopied => 'സ്ട്രീം ലിങ്ക് പകർത്തി';

  @override
  String get externalChooser => 'മറ്റൊരു ആപ്പിൽ തുറക്കുക';

  @override
  String get externalVlc => 'വിഎൽസിയിൽ തുറക്കുക';

  @override
  String get externalMpv => 'എംപിവിയിൽ തുറക്കുക';

  @override
  String get externalWebVideoCast => 'വെബ് വീഡിയോ കാസ്റ്റ്';

  @override
  String get castViaAppHint =>
      'വെബ് വീഡിയോ കാസ്റ്റ് ആപ്പിലേക്ക് സ്ട്രീം അയയ്‌ക്കുക';

  @override
  String get externalFailed =>
      'സ്ട്രീം തുറക്കാനായില്ല. പ്ലേയർ ഇൻസ്റ്റാൾ ചെയ്തിട്ടുണ്ടോ?';

  @override
  String get addonInstalled => 'ഇൻസ്റ്റാൾ ചെയ്തു';

  @override
  String get loadFailedActivity => 'പ്രവർത്തനം ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get loadFailedFavourites =>
      'പ്രിയപ്പെട്ടവ ലോഡ് ചെയ്യാനായില്ല. വീണ്ടും ശ്രമിക്കുക';

  @override
  String get loadFailedStats => 'സ്ഥിതിവിവരക്കണക്കുകൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get loadFailedReplies => 'മറുപടികൾ ലോഡ് ചെയ്യാനായില്ല';

  @override
  String get cantBeUndone => 'ഇത് പഴയപടിയാക്കാനാകില്ല.';

  @override
  String get searchTags => 'ടാഗുകൾ തിരയുക';

  @override
  String get spoilerTapToView => 'സ്‌പോയിലർ, കാണാൻ ടാപ്പ് ചെയ്യുക';

  @override
  String get mediaVideo => 'വീഡിയോ';

  @override
  String get notificationSomeone => 'ആരോ';

  @override
  String get notificationATitle => 'ഒരു തലക്കെട്ട്';

  @override
  String get notificationAddedDetail => 'അനിലിസ്റ്റിലേക്ക് ചേർത്തു';

  @override
  String get updateNoReleases => 'റിലീസുകളൊന്നും കണ്ടെത്തിയില്ല';

  @override
  String get updateInvalidResponse => 'അപ്ഡേറ്റ് പ്രതികരണം അസാധുവാണ്';

  @override
  String anilistRateLimited(String seconds) {
    return 'AniList rate limit reached. Try again in $seconds seconds.';
  }

  @override
  String get commentsRateLimited => 'നിരക്ക് പരിമിതം';

  @override
  String get commentsConnectFailed => 'ബന്ധിപ്പിക്കുന്നതിൽ പരാജയപ്പെട്ടു';

  @override
  String get dnsNoRecords => 'എ റെക്കോർഡുകളൊന്നും തിരികെ നൽകിയില്ല';

  @override
  String get importTokenRejected => 'ടോക്കൺ നിരസിച്ചു';

  @override
  String get developerRoleLead => 'ലീഡ് ഡെവലപ്പർ';

  @override
  String get developerRoleModerator => 'ഡിസ്കോർഡ് മോഡറേറ്റർ';

  @override
  String extensionManagerTitle(String type) {
    return '$type മാനേജർ';
  }

  @override
  String extensionsOfType(String type) {
    return '$type വിപുലീകരണങ്ങൾ';
  }

  @override
  String extensionSettingsTitle(String name) {
    return '$name ക്രമീകരണങ്ങൾ';
  }

  @override
  String extensionNoSettings(String name) {
    return '$name ക്രമീകരണങ്ങളൊന്നും നൽകുന്നില്ല.';
  }

  @override
  String notificationAired(String episode, String title) {
    return '$title-ൻ്റെ $episode എപ്പിസോഡ് സംപ്രേഷണം ചെയ്തു';
  }

  @override
  String notificationAiredDetail(String episode) {
    return 'എപ്പിസോഡ് $episode സംപ്രേക്ഷണം ചെയ്തു';
  }

  @override
  String notificationAdded(String title) {
    return '$title അനിലിസ്റ്റിലേക്ക് ചേർത്തു';
  }

  @override
  String updateNotFound(String message) {
    return 'അപ്‌ഡേറ്റ് സെർവറിന് ആ റിലീസ് കണ്ടെത്താൻ കഴിഞ്ഞില്ല: $message';
  }

  @override
  String get installStepJre => 'ജാവ റൺടൈം';

  @override
  String get installStepCore => 'റൺടൈം കോർ';

  @override
  String installStepsProgress(int current, int total) {
    return 'ഘട്ടം $current of $total';
  }

  @override
  String get stepChecking => 'പരിശോധിക്കുന്നു...';

  @override
  String get stepUpToDate => 'കാലികമായത്';

  @override
  String stepUpToDateWith(String detail) {
    return 'കാലികമായത് · $detail';
  }

  @override
  String get stepWillInstall => 'ഇൻസ്റ്റാൾ ചെയ്യും';

  @override
  String get stepWillUpdate => 'അപ്ഡേറ്റ് ചെയ്യും';

  @override
  String stepWillUpdateTo(String version) {
    return '$version എന്നതിലേക്ക് അപ്‌ഡേറ്റ് ചെയ്യും';
  }

  @override
  String get stepInstalled => 'ഇൻസ്റ്റാൾ ചെയ്തു';

  @override
  String get stepNotNeeded => 'ഇവിടെ ആവശ്യമില്ല';

  @override
  String get stepFailed => 'പരാജയപ്പെട്ടു';

  @override
  String stepFailedWith(String reason) {
    return 'പരാജയപ്പെട്ടു: $reason';
  }

  @override
  String get installNeedsRuntime =>
      'ഇത് ജാവ റൺടൈമിലും പങ്കിട്ട റൺടൈം കോറിലും പ്രവർത്തിക്കുന്നു. അവ ആദ്യം ഇൻസ്റ്റാൾ ചെയ്യുകയും അവ മാറിയാൽ അപ്‌ഡേറ്റ് ചെയ്യുകയും ചെയ്യുന്നു.';

  @override
  String get installRuntimeNewer =>
      'ഈ മാനേജർ പ്രവർത്തിക്കുന്ന റൺടൈമിന് ഒരു അപ്ഡേറ്റ് ഉണ്ട്.';

  @override
  String get removeJvmTitle => 'ജാവ റൺടൈം നീക്കം ചെയ്യണോ?';

  @override
  String get removeJvmMessage =>
      'ഡെസ്‌ക്‌ടോപ്പ് എക്‌സ്‌റ്റൻഷൻ മാനേജർമാർ അത് വീണ്ടും ഇൻസ്റ്റാൾ ചെയ്യുന്നത് വരെ പ്രവർത്തിക്കുന്നത് നിർത്തുന്നു. അടുത്ത തവണ ഇൻസ്റ്റാൾ ചെയ്യുകയോ തുറക്കുകയോ ചെയ്യുമ്പോൾ അത് വീണ്ടും ഡൗൺലോഡ് ചെയ്യപ്പെടും.';

  @override
  String get runtimePreparing => 'റൺടൈം തയ്യാറാക്കുന്നു...';

  @override
  String get calendarAll => 'എല്ലാം';

  @override
  String get calendarAnime => 'ആനിമേഷൻ';

  @override
  String get calendarManga => 'മാംഗ';

  @override
  String get readerCloudflare => 'ബ്രൗസറിൽ തുറക്കുക (Cloudflare പരിശോധന)';

  @override
  String get badgeBoardHint =>
      'ആദ്യത്തെ കാർഡിൻ്റെ ഒരു കോണിലേക്ക് ഒരു ബാഡ്‌ജ് വലിച്ചിടുക, അല്ലെങ്കിൽ അത് നീക്കാൻ അതിൽ ഇതിനകം ഒരു ബാഡ്ജ് വലിച്ചിടുക. ബാഡ്ജുകൾ സ്ഥലങ്ങൾ സ്വാപ്പ് ചെയ്യുന്നു, അതിനാൽ ഒന്നും ഓവർലാപ്പ് ചെയ്യില്ല. അത് ഓണാക്കാനോ ഓഫാക്കാനോ താഴെയുള്ള ഒരു ബാഡ്‌ജ് ടാപ്പ് ചെയ്യുക.';

  @override
  String get unreadCounter => 'വായിക്കാത്ത കൗണ്ടർ';

  @override
  String get settingsShortcuts => 'കീബോർഡ് കുറുക്കുവഴികൾ';

  @override
  String get settingsShortcutsDesc => 'ഓരോ കീയും കാണുക, മാറ്റുക, ഓഫാക്കുക';

  @override
  String get shortcutGroupApp => 'ആപ്പ്';

  @override
  String get shortcutGroupPlayer => 'വീഡിയോ പ്ലെയർ';

  @override
  String get shortcutGroupReader => 'വായനക്കാരൻ';

  @override
  String get shortcutsEnableApp => 'ആപ്പ് കുറുക്കുവഴികൾ';

  @override
  String get shortcutsEnablePlayer => 'പ്ലെയർ കുറുക്കുവഴികൾ';

  @override
  String get shortcutsEnableReader => 'റീഡർ കുറുക്കുവഴികൾ';

  @override
  String get shortcutsEnableDesc =>
      'ഈ ഗ്രൂപ്പിലെ എല്ലാ കീകളും ഓൺ അല്ലെങ്കിൽ ഓഫ് ചെയ്യുക';

  @override
  String get shortcutNotSet => 'സജ്ജമാക്കിയിട്ടില്ല';

  @override
  String get shortcutAddKey => 'ഒരു കീ ചേർക്കുക';

  @override
  String get shortcutResetOne => 'സ്ഥിരസ്ഥിതിയിലേക്ക് പുനഃസജ്ജമാക്കുക';

  @override
  String get shortcutResetAll => 'എല്ലാ കുറുക്കുവഴികളും പുനഃസജ്ജമാക്കുക';

  @override
  String get shortcutResetAllDesc =>
      'ഓരോ കീയും അതിൻ്റെ ഡിഫോൾട്ടിലേക്ക് തിരികെ വയ്ക്കുക';

  @override
  String get shortcutPress =>
      'നിങ്ങൾക്ക് ആവശ്യമുള്ള കീ അല്ലെങ്കിൽ കോമ്പിനേഷൻ അമർത്തുക';

  @override
  String get shortcutPressHint =>
      'ഓരോ കോമ്പിനേഷനും ഒരു പ്രവൃത്തിയിൽ മാത്രമേ ഉൾപ്പെടൂ, അതിനാൽ ഒന്ന് എടുക്കുന്നത് അത് നീക്കുന്നു.';

  @override
  String get shortcutSeekPercent => 'വീഡിയോയുടെ ഒരു പോയിൻ്റിലേക്ക് പോകുക';

  @override
  String get shortcutSeekPercentKeys => '0 - 9';

  @override
  String get shortcutAppBack => 'തിരികെ പോകൂ';

  @override
  String get shortcutAppFullscreen => 'പൂർണ്ണസ്‌ക്രീൻ ടോഗിൾ ചെയ്യുക';

  @override
  String get shortcutAppGlass => 'ഗ്ലാസ് മോഡ് ടോഗിൾ ചെയ്യുക';

  @override
  String get shortcutAppMaterialYou => 'നിങ്ങൾ മെറ്റീരിയൽ ടോഗിൾ ചെയ്യുക';

  @override
  String get shortcutAppDark => 'ഡാർക്ക് മോഡ് ടോഗിൾ ചെയ്യുക';

  @override
  String get shortcutAppOled => 'OLED കറുപ്പ് ടോഗിൾ ചെയ്യുക';

  @override
  String get shortcutAppSearch => 'തിരയൽ തുറക്കുക';

  @override
  String get shortcutAppSettings => 'ക്രമീകരണങ്ങൾ തുറക്കുക';

  @override
  String get shortcutAppDownloads => 'ഡൗൺലോഡുകൾ തുറക്കുക';

  @override
  String get shortcutAppNotifications => 'അറിയിപ്പുകൾ തുറക്കുക';

  @override
  String get shortcutAppIncognito => 'ആൾമാറാട്ടം മാറ്റുക';

  @override
  String get shortcutAppShortcuts => 'കീബോർഡ് കുറുക്കുവഴികൾ കാണിക്കുക';

  @override
  String get shortcutPlayerPlayPause =>
      'പ്ലേ ചെയ്യുക അല്ലെങ്കിൽ താൽക്കാലികമായി നിർത്തുക';

  @override
  String get shortcutPlayerSeekForward => 'മുന്നോട്ട് അന്വേഷിക്കുക';

  @override
  String get shortcutPlayerSeekBack => 'തിരികെ അന്വേഷിക്കുക';

  @override
  String get shortcutPlayerSeekForwardLong => '30 സെക്കൻഡ് മുന്നോട്ട് നോക്കുക';

  @override
  String get shortcutPlayerSeekBackLong => '30 സെക്കൻഡ് പിന്നോട്ട് നോക്കുക';

  @override
  String get shortcutPlayerFrameForward => 'അടുത്ത ഫ്രെയിം';

  @override
  String get shortcutPlayerFrameBack => 'മുമ്പത്തെ ഫ്രെയിം';

  @override
  String get shortcutPlayerVolumeUp => 'വോളിയം കൂട്ടുക';

  @override
  String get shortcutPlayerVolumeDown => 'വോളിയം കുറയുന്നു';

  @override
  String get shortcutPlayerMute => 'നിശബ്ദമാക്കുക';

  @override
  String get shortcutPlayerFullscreen => 'പൂർണ്ണസ്ക്രീൻ';

  @override
  String get shortcutPlayerNext => 'അടുത്ത എപ്പിസോഡ്';

  @override
  String get shortcutPlayerPrevious => 'മുമ്പത്തെ എപ്പിസോഡ്';

  @override
  String get shortcutPlayerSkip => 'ആമുഖമോ അവസാനമോ ഒഴിവാക്കുക';

  @override
  String get shortcutPlayerPanel => 'എപ്പിസോഡ് ലിസ്റ്റ്';

  @override
  String get shortcutPlayerSpeedUp => 'വേഗതയേറിയ പ്ലേബാക്ക്';

  @override
  String get shortcutPlayerSpeedDown => 'വേഗത കുറഞ്ഞ പ്ലേബാക്ക്';

  @override
  String get shortcutPlayerSpeedReset => 'സാധാരണ വേഗത';

  @override
  String get shortcutPlayerSubtitleToggle => 'സബ്‌ടൈറ്റിലുകൾ ഓൺ അല്ലെങ്കിൽ ഓഫ്';

  @override
  String get shortcutPlayerSubtitleCycle => 'അടുത്ത സബ്ടൈറ്റിൽ ട്രാക്ക്';

  @override
  String get shortcutPlayerAudioCycle => 'അടുത്ത ഓഡിയോ ട്രാക്ക്';

  @override
  String get shortcutPlayerStreamCycle => 'അടുത്ത സ്ട്രീം';

  @override
  String get shortcutPlayerFit => 'വീഡിയോ ഫിറ്റ് മാറ്റുക';

  @override
  String get shortcutReaderRight => 'വലത്തോട്ട് പേജ്';

  @override
  String get shortcutReaderLeft => 'ഇടത്തേക്ക് പേജ്';

  @override
  String get shortcutReaderNextPage => 'അടുത്ത പേജ്';

  @override
  String get shortcutReaderPreviousPage => 'മുൻ പേജ്';

  @override
  String get shortcutReaderControls =>
      'നിയന്ത്രണങ്ങൾ കാണിക്കുക അല്ലെങ്കിൽ മറയ്ക്കുക';

  @override
  String get shortcutReaderNextChapter => 'അടുത്ത അധ്യായം';

  @override
  String get shortcutReaderPreviousChapter => 'മുൻ അധ്യായം';

  @override
  String shortcutTaken(String action) {
    return '$action ൽ നിന്ന് എടുത്തത്';
  }

  @override
  String get incognitoTurnedOn => 'ആൾമാറാട്ട മോഡ് ഓണാണ്';

  @override
  String get incognitoTurnedOff => 'ആൾമാറാട്ട മോഡ് ഓഫാണ്';

  @override
  String get onHoldAnime => 'ഹോൾഡ് ആനിമേഷൻ';

  @override
  String get onHoldManga => 'ഹോൾഡ് മാംഗ';

  @override
  String get droppedAnime => 'ആനിമേഷൻ ഉപേക്ഷിച്ചു';

  @override
  String get droppedManga => 'മാങ്ങ ഉപേക്ഷിച്ചു';

  @override
  String get generalSectionDesktop => 'ഡെസ്ക്ടോപ്പ്';

  @override
  String get closeAction => 'ജനൽ അടച്ചിരിക്കുമ്പോൾ';

  @override
  String get closeActionQuit => 'ആപ്പ് ഉപേക്ഷിക്കുക';

  @override
  String get closeActionWhenBusy =>
      'എന്തെങ്കിലും ഓടിക്കൊണ്ടിരിക്കുമ്പോൾ ട്രേയിൽ ഓടിക്കൊണ്ടിരിക്കുക';

  @override
  String get closeActionAlways => 'എപ്പോഴും ട്രേയിൽ ഓടിക്കൊണ്ടിരിക്കുക';

  @override
  String get gamepadNav => 'ഗെയിംപാഡ് നാവിഗേഷൻ';

  @override
  String get gamepadNavDesc =>
      'ആപ്പിന് ചുറ്റും നീങ്ങി ഒരു ഗെയിം കൺട്രോളർ ഉപയോഗിച്ച് കളിക്കാരനെ നിയന്ത്രിക്കുക';

  @override
  String get trayShow => 'ഡാർട്ടോത്സു കാണിക്കുക';

  @override
  String get trayQuit => 'ഉപേക്ഷിക്കുക';

  @override
  String get trayIdle => 'ഒന്നും ഓടുന്നില്ല';

  @override
  String trayDownloading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഇനങ്ങൾ ഡൗൺലോഡ് ചെയ്യുന്നു',
      one: '$count ഇനം ഡൗൺലോഡ് ചെയ്യുന്നു',
    );
    return '$_temp0';
  }

  @override
  String get traySyncing => 'നിങ്ങളുടെ ലിസ്റ്റുകൾ സമന്വയിപ്പിക്കുന്നു';

  @override
  String get trayUpdating => 'ആപ്പ് അപ്ഡേറ്റ് ചെയ്യുന്നു';

  @override
  String get trayPlaying => 'ഒരു ചെറിയ വിൻഡോയിൽ കളിക്കുന്നു';

  @override
  String get traySearch => 'തിരയുക';

  @override
  String get trayPauseDownloads => 'ഡൗൺലോഡുകൾ താൽക്കാലികമായി നിർത്തുക';

  @override
  String get trayResumeDownloads => 'ഡൗൺലോഡുകൾ പുനരാരംഭിക്കുക';

  @override
  String get playerDownloadTitle => 'പ്ലെയർ ഡൗൺലോഡ് ചെയ്യുന്നു';

  @override
  String get playerDownloadBody =>
      'Dartotsu അതിൻ്റെ വീഡിയോ എഞ്ചിൻ ഒരിക്കൽ ലഭ്യമാക്കുന്നു. അത് തയ്യാറായാലുടൻ പ്ലേബാക്ക് ആരംഭിക്കുന്നു.';

  @override
  String get playerDownloadStarting => 'ഡൗൺലോഡ് ആരംഭിക്കുന്നു...';

  @override
  String get playerDownloadFailedTitle => 'കളിക്കാരനെ കണ്ടെത്താനായില്ല';

  @override
  String get playerDownloadFailedBody =>
      'നിങ്ങളുടെ കണക്ഷൻ പരിശോധിച്ച് വീണ്ടും ശ്രമിക്കുക. ഡൗൺലോഡ് നിർത്തിയിടത്ത് നിന്ന് ആരംഭിക്കുന്നു.';

  @override
  String get playerDownloadRetry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get playerDownloadCopy => 'വിശദാംശങ്ങൾ പകർത്തുക';

  @override
  String get removePlayerTitle => 'പ്ലേയർ നീക്കം ചെയ്യണോ?';

  @override
  String get removePlayerMessage =>
      'പ്ലേയർ വീണ്ടും ഡൗൺലോഡ് ചെയ്യുന്നതുവരെ വീഡിയോകൾ പ്ലേ ചെയ്യാനാകില്ല.';

  @override
  String get trailerFailed =>
      'ബ്രൗസറിൽ തുറക്കുന്ന ട്രെയിലർ ഇവിടെ പ്ലേ ചെയ്യാനായില്ല';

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
