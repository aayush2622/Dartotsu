// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Pushto Pashto (`ps`).
class AppLocalizationsPs extends AppLocalizations {
  AppLocalizationsPs([String locale = 'ps']) : super(locale);

  @override
  String get appName => 'Dartotsu';

  @override
  String get appTagline => 'د انیمې او مانګا د تعقیب لپاره\nنوې غوره اپلیکېشن';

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
  String get loadMore => 'نور پورته کړه';

  @override
  String get login => 'ننوتل';

  @override
  String get continueAsGuest => 'د میلمه په توګه دوام ورکړه';

  @override
  String get getStarted => 'پیل وکړه';

  @override
  String get loginWithToken => 'د ټوکن په مرسته ننوځه';

  @override
  String get pasteTokenHint => 'خپل د لاسرسي ټوکن پیسټ کړه';

  @override
  String loginTo(String service) {
    return 'په $service کې ننوځه';
  }

  @override
  String get settings => 'تنظیمات';

  @override
  String get account => 'حساب';

  @override
  String get about => 'په اړه';

  @override
  String get language => 'ژبه';

  @override
  String get animationSpeed => 'انیمېشنونه';

  @override
  String get animationSpeedDesc =>
      'په ټول اپ کې د لېږد او د ننوتلو اغېزو چټکتیا';

  @override
  String get animationSpeedOff => 'بند';

  @override
  String extension(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اکستنشنونه',
      one: 'اکستنشن',
    );
    return '$_temp0';
  }

  @override
  String get unknownSource => 'نامعلومه سرچینه';

  @override
  String get install => 'نصب کړه';

  @override
  String get update => 'تازه کړه';

  @override
  String get uninstall => 'لرې کړه';

  @override
  String get updateInstallCancelled =>
      'نصب لغوه شو. که اندروید ووې چې اپ له نصب شوې نسخې سره ټکر لري، لاسلیک توپیر لري: لومړی اوسنۍ نسخه حذف کړه، بیا تازه والی نصب کړه';

  @override
  String updateInstallFailed(String error) {
    return 'تازه والی ونه شو: $error';
  }

  @override
  String get appLock => 'د اپ قفل';

  @override
  String get appLockDesc =>
      'کله چې اپ پرانیستل شي یا وروسته له یو وخته بیرته راشي، پن کوډ وغواړه';

  @override
  String get appLockBiometric => 'د بایومیټریک سره خلاص کړئ';

  @override
  String get appLockBiometricDesc =>
      'د پاس کوډ ټایپ کولو پرځای د خپل ګوتې نښه یا مخ وکاروئ';

  @override
  String get appLockBiometricReason => 'Dartotsu خلاص کړئ';

  @override
  String get appLockDelay => 'کله چې بې کاره وي لاک کړئ';

  @override
  String get appLockDelayAlways => 'تل';

  @override
  String get appLockDelayNever => 'هیڅکله نه';

  @override
  String appLockDelayAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقیقې',
      one: '1 دقیقه',
    );
    return 'وروسته $_temp0';
  }

  @override
  String get appLockUseBiometric => 'بایومتریک استعمال کړئ';

  @override
  String get appLockUnlock => 'خپل پن کوډ ولیکه';

  @override
  String get appLockWrong => 'پن کوډ غلط دی';

  @override
  String appLockWait(String seconds) {
    return 'ډېر هڅې وشوې، $seconds ثانیې انتظار وکړه';
  }

  @override
  String get appLockNew => 'یو پن کوډ وټاکه';

  @override
  String get appLockNewHint => '۴ تر ۸ عددونه';

  @override
  String get appLockConfirm => 'بیا یې ولیکه';

  @override
  String get appLockMismatch => 'پن کوډونه سره نه جوړېږي';

  @override
  String get appLockOn => 'پن کوډ ټاکل شو';

  @override
  String get appLockRemoveTitle => 'د قفل بندولو لپاره خپل پن کوډ ولیکه';

  @override
  String get installFailed => 'نصب ناکام شو';

  @override
  String get updateFailed => 'تازه کېدل ناکام شول';

  @override
  String extensionUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تازه معلومات شتون لري',
      one: '1 تازه کول شتون لري',
    );
    return '$_temp0';
  }

  @override
  String get updateAll => 'ټول تازه کړئ';

  @override
  String extensionsUpdated(int done, int total) {
    return 'د $done د $total توسیعونه تازه شوي';
  }

  @override
  String get updateConflictTitle => 'تازه نه دی نصب شوی';

  @override
  String updateConflictBody(String names) {
    return '$names په موجوده نسخه کې نصب نشو. دا معمولا پدې معنی ده چې نصب شوی کاپي په بل ډول لاسلیک شوی و. دا غیر نصب کړئ او نوې نسخه یې نصب کړئ؟';
  }

  @override
  String get updateConflictAction => 'غیر نصب او بیا نصب کړئ';

  @override
  String get noSourceSettings => 'دې سرچینې هېڅ تنظیمات نلري';

  @override
  String get addPluginRepository => 'د پلګین ذخیره اضافه کړه';

  @override
  String get pluginIndexUrlHint => 'د پلګین د فهرست URL';

  @override
  String get addRepository => 'ذخیره اضافه کړه';

  @override
  String get importRepositoryFile => 'یو فایل وارد کړئ';

  @override
  String get pluginRepoUpdated => 'د پلګین ذخیره تازه شوه';

  @override
  String get pluginRepoUpdateFailed => 'د پلګین ذخیره تازه کول ناکام شول';

  @override
  String get ok => 'ښه';

  @override
  String get cancel => 'لغوه';

  @override
  String get yes => 'هو';

  @override
  String get no => 'نه';

  @override
  String get save => 'خوندي کړه';

  @override
  String get reset => 'بیا تنظیم';

  @override
  String get clear => 'پاک کړه';

  @override
  String get test => 'ازموینه';

  @override
  String get testing => 'ازموینه روانه ده…';

  @override
  String get resolving => 'حل کېږي…';

  @override
  String get none => 'هېڅ';

  @override
  String get selectMediaService => 'د رسنۍ خدمت وټاکه';

  @override
  String get manageServices => 'د رسنیو خدمتونه';

  @override
  String get manageServicesDesc =>
      'خدمتونه بیا تنظیم کړئ او غوره کړئ چې کوم یې په غوره کونکي کې ښیې';

  @override
  String get manageServicesHint =>
      'د بیا تنظیم کولو لپاره کش کړئ، هغه بند کړئ چې تاسو یې نه کاروئ';

  @override
  String get pickColor => 'یو رنګ وټاکه';

  @override
  String get colorPickerCustom => 'دودیز';

  @override
  String get colorPickerTransparent => 'شفاف';

  @override
  String get ltr => 'له کيڼ څخه ښي ته';

  @override
  String get searchSettings => 'په تنظیماتو کې لټون';

  @override
  String nothingMatches(String query) {
    return 'له \"$query\" سره هېڅ نه برابرېږي';
  }

  @override
  String searchCategory(String category) {
    return 'په $category کې لټون';
  }

  @override
  String get settingsAppearance => 'ښکارېدنه';

  @override
  String get settingsAppearanceDesc => 'تم، رنګونه، شیشه‌یي حالت';

  @override
  String get settingsGeneral => 'عمومي';

  @override
  String get settingsGeneralDesc => 'ژبه او چلند';

  @override
  String get settingsNetwork => 'شبکه';

  @override
  String get settingsNetworkDesc => 'User agent, certificates, DNS and proxy';

  @override
  String get settingsAccountDesc => 'د تعقیب خدمت او ننوتل';

  @override
  String get settingsUpdates => 'تازه معلومات';

  @override
  String get amoledBlack => 'AMOLED تور';

  @override
  String get amoledBlackDesc => 'په تیاره حالت کې خالص تور سطحې';

  @override
  String get immersiveMode => 'Immersive mode';

  @override
  String get immersiveModeDesc =>
      'Hide the system bars across the app. Swipe from an edge to show them';

  @override
  String get glassMode => 'شیشه‌یي حالت';

  @override
  String get glassModeDesc => 'ستا د کتابتون د انځورونو پر سر یخ شوې سطحې';

  @override
  String get shelfFrame => 'د برخو شاوخوا چوکاټ';

  @override
  String get shelfFrameDesc =>
      'د هر شیلف تر شا یو کارت وښیه، یا قطارونه په مستقیم ډول پر پاڼه پرېږده';

  @override
  String get settingsExtensionsDesc =>
      'د سرچینو مدیران، ذخیرې او د اکستنشن غوراوي';

  @override
  String get settingsAddons => 'اضافي توکي';

  @override
  String get customPath => 'دودیز د ذخیرې لار';

  @override
  String get stories => 'کیسې';

  @override
  String get watchOrder => 'امر وګورئ';

  @override
  String get watchOrderOpenSite => 'په chiaki.site کې خلاص کړئ';

  @override
  String get watchOrderUnavailable => 'د دې سرلیک لپاره د لید امر ونه موندل شو';

  @override
  String get watchOrderOpenFailed => 'هغه سرلیک خلاص نشو';

  @override
  String get watchOrderCurrent => 'تاسو دلته یاست';

  @override
  String get watchOrderCredit => 'د chiaki.site لخوا امرونه وګورئ';

  @override
  String get customPathDesc =>
      'د اپ ډیټا چېرته ساتل کېږي. د بیا تنظیم لپاره اوږد وساته';

  @override
  String get selectDirectory => 'لارښود وټاکه';

  @override
  String get differentCacheManager => 'بدیل د انځور کېش';

  @override
  String get differentCacheManagerDesc =>
      'د انځورونو لپاره بل د کېش مدیر وکاروه';

  @override
  String get settingsSync => 'د ترکیب تنظیمات';

  @override
  String get settingsSyncDesc =>
      'خپل ترتیبات په هر وسیله ورته وساتئ. دوی ستاسو د GitHub حساب کې په شخصي لنډیز کې زیرمه شوي';

  @override
  String get settingsSyncSwitch => 'په بدلون کې همغږي';

  @override
  String get settingsSyncModeGithub => 'GitHub';

  @override
  String get settingsSyncSignIn => 'د GitHub سره لاسلیک وکړئ';

  @override
  String get settingsSyncToken => 'د شخصي لاسرسي نښه وکاروئ';

  @override
  String get settingsSyncTokenDesc =>
      'یوازې د لنډې اجازې سره github.com/settings/tokens کې یو جوړ کړئ';

  @override
  String get settingsSyncTokenField => 'ټوکن';

  @override
  String settingsSyncSignedIn(Object user) {
    return 'د $user په توګه لاسلیک شوی';
  }

  @override
  String get settingsSyncSignOut => 'ننوتل';

  @override
  String get settingsSyncSignInFailed => 'GitHub ته ننوتل نشو کولی';

  @override
  String get dcSampleWatching => 'کتل';

  @override
  String get dcSampleReading => 'لوستل';

  @override
  String get dcSampleBrowsing => 'لټون کول';

  @override
  String get dcSampleLive => 'همدا اوس';

  @override
  String get dcLiveNothing =>
      'اوس هیڅ شی نه څرګندیږي. سرلیک خلاص کړئ ، یوه برخه یا فصل پیل کړئ او دا دلته څرګندیږي.';

  @override
  String get dcMemberList => 'د غړو په لیست کې';

  @override
  String get dcSignOut => 'ننوتل';

  @override
  String get dcConnect => 'Discord وصل کړئ';

  @override
  String get dcConnectDesc =>
      'د ډیسکارډ اختیار پاڼه خلاصوي او د اختیار شوي ایپس لاندې ډارټوټو اضافه کوي. Discord ستاسو د شتون تازه کولو غوښتنه کوي. یوازې د تازه کولو نښه خوندي کیږي ، نه ستاسو د حساب نښه.';

  @override
  String get dcConnectFailed => 'Discord وصل نشو';

  @override
  String get dcConnectedSnack => 'اختلاف سره وصل شو';

  @override
  String get dcDisconnect => 'منحل کول';

  @override
  String get dcDisconnectedSnack => 'نفاق منحل شو';

  @override
  String get dcUseToken => 'پرځای نښه وکاروئ';

  @override
  String get dcRouteDesktop => 'د ډیسکارډ ډیسټاپ ایپ له لارې';

  @override
  String get dcRouteHeadless => 'ستاسو د حساب له لارې';

  @override
  String get dcRouteGateway => 'ستاسو د حساب له لارې، ژوندۍ';

  @override
  String get dcRouteLinked => 'نښلول شوی اپلیکیشن';

  @override
  String get dcRouteNone => 'تړلی نه دی';

  @override
  String get dcStatusNeedsToken =>
      'د اختلاف نښه ته اړتیا لري. د اپلیکیشن سره نښلول ستاسو آنلاین حالت نه تنظیموي.';

  @override
  String get dcAccountOnly => 'یو لاسلیک شوي حساب ته اړتیا لري';

  @override
  String get dcStatusSection => 'حالت';

  @override
  String get dcControlStatus => 'زما حالت کنټرول کړئ';

  @override
  String get dcControlStatusDesc =>
      'د ډیسکارډ سره ژوندۍ اړیکه ساتي پداسې حال کې چې د بډایه شتون شتون لري ، نو ډارټوسو کولی شي ستاسو حالت تنظیم کړي.';

  @override
  String get dcStatusOnline => 'آنلاین';

  @override
  String get dcStatusIdle => 'بې کاره';

  @override
  String get dcStatusDnd => 'ګډوډي مه کوئ';

  @override
  String get dcStatusInvisible => 'د لیدو وړ';

  @override
  String get dcCustomStatus => 'دودیز حالت';

  @override
  String get dcCustomStatusHint => 'ته څه کوې؟';

  @override
  String get dcActivitySection => 'فعالیت';

  @override
  String get dcShowWatching => 'د لیدلو پرمهال ښکاره کړئ';

  @override
  String get dcShowReading => 'د لوستلو پرمهال ښکاره کړئ';

  @override
  String get dcListening => 'اوریدل';

  @override
  String get dcCompeting => 'سیالي کول';

  @override
  String get dcActivityName => 'د فعالیت نوم';

  @override
  String get dcNameApp => 'Dartotsu';

  @override
  String get dcNameTitle => 'عنوان';

  @override
  String get dcNameCustom => 'ګمرک';

  @override
  String get dcCustomNameHint => 'نوم د \"لید\" وروسته ښودل شوی';

  @override
  String get dcStatusText => 'د وضعیت متن';

  @override
  String get dcStatusTextDesc => 'هغه څه چې د غړو لیست ستاسو د نوم سره سم ښیې';

  @override
  String get dcDisplayName => 'نوم';

  @override
  String get dcDisplayState => 'ریاست';

  @override
  String get dcDisplayDetails => 'جزیات';

  @override
  String get dcTextSection => 'متن';

  @override
  String get dcDetails => 'پورته کرښه';

  @override
  String get dcState => 'لاندې کرښه';

  @override
  String get dcTemplateHint => 'خالی ډیفالټ کاروي';

  @override
  String get dcVariables => 'د ارزښت داخلولو لپاره ټایپ کړئ';

  @override
  String get dcImagesSection => 'انځورونه';

  @override
  String get dcLargeImage => 'لوی انځور';

  @override
  String get dcLargeAuto => 'اتومات';

  @override
  String get dcLargeCover => 'پوښ';

  @override
  String get dcLargeLogo => 'لوګو';

  @override
  String get dcSmallImage => 'کوچنی انځور';

  @override
  String get dcSmallAuto => 'لوګو';

  @override
  String get dcSmallNone => 'هیڅ نه';

  @override
  String get dcTimerStyle => 'د ټایمر سټایل';

  @override
  String get dcTimerAuto => 'اتومات';

  @override
  String get dcTimerElapsed => 'تېر شو';

  @override
  String get dcTimerRemaining => 'پاتې';

  @override
  String get dcButtonsSection => 'تڼۍ';

  @override
  String get dcButtonMedia => 'د سرلیک سره لینک';

  @override
  String get dcButtonApp => 'د Dartotsu سره اړیکه';

  @override
  String get dcButtonCustom => 'دودیز تڼۍ';

  @override
  String get dcButtonLabel => 'لیبل';

  @override
  String get dcButtonUrl => 'لینک';

  @override
  String get dcPrivacySection => 'محرمیت';

  @override
  String get dcPrivateText => 'شخصي متن';

  @override
  String get dcPrivateHint => 'یو څه شخصي';

  @override
  String get dcTokenWarning =>
      'لاسلیک کول ستاسو د حساب نښه کاروي. د Discord قواعد دا هڅوي، نو دا په خپل خطر کې وکاروئ.';

  @override
  String get dcConnected => 'نښلول شوی';

  @override
  String get dcConnection => 'پیوستون';

  @override
  String get dcMethodDesktop => 'د ډیسکټاپ ایپ ډیسکارډ کړئ';

  @override
  String get dcMethodDesktopDesc =>
      'په اتوماتيک ډول کارول کیږي کله چې نور هیڅ شی وصل نه وي. Discord باید په دې کمپیوټر کې خلاص وي.';

  @override
  String get dcMethodToken => 'د حساب نښه';

  @override
  String get dcInUse => 'په استعمال کې';

  @override
  String get dcRecommended => 'وړاندیز شوی';

  @override
  String dcSignedInAs(String name) {
    return 'د $name په توګه لاسلیک شوی';
  }

  @override
  String get settingsSyncOn => 'پر';

  @override
  String get settingsSyncCustom => 'ګمرک';

  @override
  String get settingsSyncChangedHeader => 'تنظیمات بدل کړل';

  @override
  String get settingsSyncNoneChanged =>
      'تاسو تر اوسه له دې څخه هیڅ هم نه دي بدل کړي، نو د همغږي کولو لپاره هیڅ شی شتون نلري.';

  @override
  String get settingsSyncChangedOnly =>
      'یوازې هغه ترتیبات چې تاسو بدل کړي ساتل شوي دي. نور هرڅه په هره وسیله خپل ډیفالټ کاروي. د کلاوډ آئیکون هغه څه ښیې چې دمخه په سرور کې شتون لري.';

  @override
  String get settingsSyncOffCategory =>
      'همغږي نه ده. دا په دې وسیله پاتې کیږي او د سرور کاپي همداسې پاتې کیږي.';

  @override
  String get settingsSyncPartsNote =>
      'په هر وسیله. بند د هرې وسیلې خپل ارزښت ساتي ، نو تلیفون او تلویزیون توپیر کولی شي.';

  @override
  String get settingsSyncPartSubtitles => 'د فرعي سرلیک اندازه او رنګونه';

  @override
  String get settingsSyncPartSubtitlesDesc => 'اندازه، وزن، رنګونه او موقعیت';

  @override
  String get settingsSyncPartPictureColors => 'د انځور رنګونه';

  @override
  String get settingsSyncPartPictureColorsDesc =>
      'روښانتیا، برعکس، سنتریت، ګاما، رنګ او HDR';

  @override
  String get settingsSyncPartPalette => 'د موضوع رنګونه';

  @override
  String get settingsSyncPartPaletteDesc => 'موضوع، د تلفظ رنګ او OLED تور';

  @override
  String get settingsSyncCatOther => 'کتل، لوستل او خدمتونه';

  @override
  String get settingsSyncTitles => 'پرمختګ او سرلیکونه وګورئ';

  @override
  String settingsSyncTitlesCount(Object records, Object resume) {
    return 'په سرور کې $records سرلیکونه او $resume بیا پیلول';
  }

  @override
  String get settingsSyncTitlesNone => 'تراوسه هیڅ شی نه دی پورته شوی';

  @override
  String get settingsSyncTitlesNote =>
      'موقعیتونه وګورئ او ولولئ، د بیا پیل کولو شیلف، ستاسو محلي لیستونه، بک مارکونه، لوړ ټکي او د هر سرلیک اختیارونه. د سرچینې میچونه او جریانونه په هر وسیله کې پاتې کیږي ځکه چې دوی ستاسو په توسیع پورې اړه لري. سرلیکونه په هرو 45 ثانیو کې پورته کیږي.';

  @override
  String get settingsSyncConnect => 'تړلی نه دی';

  @override
  String get settingsSyncConnectDesc =>
      'د GitHub سره لاسلیک وکړئ ترڅو خپل ترتیبات په هر وسیله ورته وساتئ.';

  @override
  String get settingsSyncFailedTitle => 'همغږي ناکامه شوه';

  @override
  String get settingsSyncPaused => 'ودریدل';

  @override
  String get settingsSyncPausedDesc =>
      'هیڅ شی اپلوډ یا ډاونلوډ نه کیږي پداسې حال کې چې دا بند وي.';

  @override
  String get settingsSyncUpToDate => 'تر نیټې پورې';

  @override
  String get settingsSyncRetry => 'بیا هڅه وکړئ';

  @override
  String get settingsSyncAccount => 'د GitHub حساب';

  @override
  String get settingsSyncAccountDesc =>
      'ستاسو معلومات ستاسو په خپل حساب کې شخصي لنډیز ته ځي.';

  @override
  String get settingsSyncWaiting => 'په GitHub کې ستاسو تصویب ته انتظار کول';

  @override
  String get settingsSyncCopyCode => 'د کاپي کولو لپاره کوډ ټایپ کړئ';

  @override
  String get settingsSyncCancel => 'لغوه کړئ';

  @override
  String get settingsSyncStatSettings => 'ترتیبات';

  @override
  String get settingsSyncStatTitles => 'عنوانونه';

  @override
  String get settingsSyncStatShelf => 'بیا پیل کړئ';

  @override
  String settingsSyncUploaded(Object time, Object device) {
    return 'پورته شوی $time له $device څخه';
  }

  @override
  String settingsSyncChanged(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بدل شو',
      one: '1 بدل شو',
      zero: 'تر اوسه هیڅ شی نه دی بدل شوی',
    );
    return '$_temp0';
  }

  @override
  String get settingsSyncSecrets => 'حسابونه او پاسورډونه';

  @override
  String get settingsSyncSecretsDesc =>
      'خپل لاسلیکونه (AniList، MAL، Kitsu، Simkl، MangaBaka، MangaUpdates)، د API کیلي او اپلیکیشن ستاسو د وسیلو ترمنځ همغږي کړئ. دوی د پاسفریج سره کوډ شوي چې ستاسو په وسیلو کې پاتې کیږي، نو GitHub هیڅکله دوی نه ګوري.';

  @override
  String get settingsSyncSecretsOn => 'حسابونه همغږي شوي او کوډ شوي دي';

  @override
  String get settingsSyncSecretsOnDesc =>
      'په یوه وسیله لاسلیک کول تاسو په نورو کې لاسلیک نه کوي.';

  @override
  String get settingsSyncSecretsBroken =>
      'پاسفریز نور په سرور کې له یو سره سمون نه خوري. د حسابونو همغږي ساتلو لپاره یې بیا دننه کړئ.';

  @override
  String get settingsSyncPassphraseSet => 'پاسفریج ترتیب کړئ';

  @override
  String get settingsSyncPassphraseEnter => 'خپل پاسفریج دننه کړئ';

  @override
  String get settingsSyncPassphraseField => 'پاسفراس';

  @override
  String get settingsSyncPassphraseConfirm => 'پاسفراس تکرار کړئ';

  @override
  String get settingsSyncPassphraseNew =>
      'لږترلږه د 6 حروفونو یوه پاسفریج غوره کړئ. دا هرچیرې نه ساتل کیږي مګر ستاسو وسایل او بیرته نشي اخیستل کیدی. که تاسو دا هیر کړئ، د سرور کاپي حذف کړئ او بیا پیل کړئ.';

  @override
  String get settingsSyncPassphraseExisting =>
      'هغه پاسفریج دننه کړئ چې تاسو په خپل بل وسیله غوره کړی. په دې وسیله حسابونه به د همغږي شوي حسابونو سره بدل شي.';

  @override
  String get settingsSyncPassphraseWrong => 'غلط پاسفریس';

  @override
  String get settingsSyncPassphraseMismatch => 'پاسفراسونه سره سمون نه خوري';

  @override
  String get settingsSyncPassphraseShort => 'لږترلږه 6 حروف وکاروئ';

  @override
  String get settingsSyncSecretsStop => 'د حسابونو همغږي کول بند کړئ';

  @override
  String get settingsSyncSecretsDelete => 'د GitHub څخه حذف کړئ';

  @override
  String get settingsSyncSecretsDeleteMessage =>
      'دا ستاسو له لنډیز څخه د کوډ شوي حسابونو فایل لرې کوي. نور وسایل خپل لاسلیکونه ساتي او کولی شي یو نوی پاسفریج ترتیب کړي.';

  @override
  String get settingsSyncWhat => 'څه همغږي کول';

  @override
  String get settingsSyncServerEmpty => 'تراوسه هیڅ شی نه دی پورته شوی';

  @override
  String get settingsSyncThisDevice => 'دا وسیله';

  @override
  String settingsSyncCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'په سرور کې $count ترتیبات',
      one: 'په سرور کې 1 ترتیب',
      zero: 'په سرور کې هیڅ شی نشته',
    );
    return '$_temp0';
  }

  @override
  String get settingsSyncNow => 'همدا اوس همغږي کړئ';

  @override
  String get settingsSyncRunning => 'همغږي کول…';

  @override
  String get settingsSyncNever => 'تر اوسه همغږي نه ده';

  @override
  String settingsSyncLast(Object time) {
    return 'وروستی همغږي شوی $time';
  }

  @override
  String get settingsSyncScope =>
      'یوازې هغه ترتیبات چې هرچیرې ورته کار کوي همغږي شوي. حسابونه، ټوکنونه، فولډرې، توسیعونه، خبرتیاوې، ډیسکارډ، تازه معلومات او د کړکۍ اندازه په هر وسیله کې پاتې کیږي.';

  @override
  String get backupAndRestore => 'بیک‌اپ او بیا راګرځول';

  @override
  String get backupAndRestoreDesc => 'خپل غوراوي خوندي کړه یا پورته کړه';

  @override
  String get backup => 'بیک‌اپ';

  @override
  String get restore => 'بیا راګرځول';

  @override
  String get loadExtensionsIcon => 'د اکستنشن آیکنونه پورته کړه';

  @override
  String get autoUpdateRuntimes => 'د تمدید چلولو وخت په اوتومات ډول تازه کړئ';

  @override
  String get autoUpdateRuntimesDesc =>
      'په شاليد کې نوي انیومي ، کلاوډ سټریم او نور د چلولو نسخې ډاونلوډ کړئ. بند ، د دې پرځای د مدیر سره نږدې د تازه کولو عکس څرګندیږي.';

  @override
  String get loadExtensionsIconDesc =>
      'د اکستنشنونو په لیست کې د سرچینو آیکنونه وښیه';

  @override
  String get sectionStorage => 'ذخیره';

  @override
  String get sectionManagers => 'مدیران';

  @override
  String get sectionOptions => 'غوراوي';

  @override
  String get backupTabBackup => 'بیک‌اپ واخله';

  @override
  String get backupTabRestore => 'بیرته راوګرځوه';

  @override
  String backupSummary(Object keys, Object categories) {
    return '$keys تنظیمات په $categories کټګوریو کې';
  }

  @override
  String backupLastBackup(Object time) {
    return 'وروستی بیک‌اپ $time';
  }

  @override
  String get backupNever => 'تر اوسه بیک‌اپ نشته';

  @override
  String get backupSelectAll => 'ټول وټاکه';

  @override
  String get backupClearAll => 'پاک کړه';

  @override
  String backupKeys(Object count) {
    return '$count تنظیمات';
  }

  @override
  String get backupPasswordRequired => 'پټنوم (د حساب معلوماتو لپاره اړین دی)';

  @override
  String get backupProtectedNeedsPassword =>
      'د حساب ډیټا بیک اپ کولو لپاره پاسورډ تنظیم کړئ ، یا یې خلاص کړئ';

  @override
  String get backupProtectedSkipped =>
      'دا بیک اپ هیڅ پټنوم نلري، نو د دې حساب ډاټا پریښودل شوې';

  @override
  String get backupPassword => 'پټنوم (اختیاري)';

  @override
  String get backupPasswordHint => 'د ډیفالټ کارولو لپاره یې خالي پرېږده';

  @override
  String get backupSensitive => 'د ننوتلو ټوکنونه لري. دا فایل خوندي وساته';

  @override
  String get backupCreate => 'بیک‌اپ جوړ کړه';

  @override
  String backupSaved(Object name) {
    return 'بیک‌اپ په $name کې خوندي شو';
  }

  @override
  String backupFailed(Object error) {
    return 'بیک‌اپ ناکام شو: $error';
  }

  @override
  String get backupPickFile => 'د بیک‌اپ فایل وټاکه';

  @override
  String get backupPickFileDesc => 'یو .json فایل وټاکه چې Dartotsu جوړ کړی';

  @override
  String get backupChooseAnother => 'بل فایل وټاکه';

  @override
  String get backupCreatedAt => 'جوړ شو';

  @override
  String get backupAppVersion => 'د اپ نسخه';

  @override
  String get backupDevice => 'وسیله';

  @override
  String get backupAccounts => 'حسابونه';

  @override
  String get backupSize => 'اندازه';

  @override
  String get backupEncrypted => 'په پټنوم خوندي';

  @override
  String get backupUnlock => 'پرانیځه';

  @override
  String get backupWrongPassword => 'دا فایل ونه لوستل شو. پټنوم وګوره';

  @override
  String get backupRestoreSelected => 'ټاکل شوي بیرته راوګرځوه';

  @override
  String backupRestoreConfirm(Object count) {
    return '$count تنظیمات بیرته راوګرځوې؟ په دې کټګوریو کې موجودې ارزښتونه به بدل شي.';
  }

  @override
  String get backupRestored =>
      'بیرته راوګرځول شو. د ټولو د پلي کېدو لپاره اپ بیا پیل کړه';

  @override
  String backupRestoreFailed(Object error) {
    return 'بیرته راګرځول ناکام شول: $error';
  }

  @override
  String get backupSelectOne => 'لږ تر لږه یوه کټګوري وټاکه';

  @override
  String get backupCatTheme => 'ښکارېدنه';

  @override
  String get backupCatThemeDesc => 'تم، رنګونه، شیشه، فونټونه او د کارت سټایل';

  @override
  String get backupCatCommon => 'عمومي';

  @override
  String get backupCatCommonDesc => 'ژبه، ذخیره، شبکه او د اکستنشن غوراوي';

  @override
  String get backupCatPlayer => 'پلیر';

  @override
  String get backupCatPlayerDesc => 'د پلیر غوراوي';

  @override
  String get backupCatReader => 'لوستونکی';

  @override
  String get backupCatReaderDesc => 'د لوستونکي غوراوي';

  @override
  String get backupCatProtected => 'حسابونه';

  @override
  String get backupCatProtectedDesc => 'د ننوتلو ټوکنونه او د ننوتلو معلومات';

  @override
  String get backupCatOther => 'خدمتونه او فیډونه';

  @override
  String get backupCatOtherDesc =>
      'د فیډ ترتیبونه، لیستونه او د خدمتونو غوراوي';

  @override
  String get logFile => 'د لاګ فایل';

  @override
  String get logFileDesc => 'د اپ لاګ شریک کړه، یا په لینکس کې یې لار کاپي کړه';

  @override
  String get logDelete => 'د لاګ فایلونه حذف کړئ';

  @override
  String get logDeleteDesc =>
      'د ځای خالي کولو لپاره خوندي شوي ایپ لاګونه پاک کړئ';

  @override
  String logDeleted(String size) {
    return 'د لاګونو $size حذف شوي';
  }

  @override
  String get missingSequel => 'ورک شوی سیکویل';

  @override
  String get rising => 'راپورته کیږي';

  @override
  String get stacks => 'سټکونه';

  @override
  String get stacksAll => 'ټول';

  @override
  String get stacksFeatured => 'انځور شوی';

  @override
  String get stacksMine => 'ستاسو';

  @override
  String get stacksSaved => 'خوندي شوی';

  @override
  String get stacksFollowing => 'تعقیب';

  @override
  String get stacksEmpty => 'دلته لا تر اوسه هیڅ سټیک نشته';

  @override
  String get stacksSignIn => 'منګا باکا ته ننوتئ ترڅو خپل سټیکس وګورئ';

  @override
  String get stacksScopeNeeded =>
      'ستاسو سټیکونه نوي اجازې ته اړتیا لري. منګاباکا ته بیا ننوتل ترڅو اجازه ورکړي.';

  @override
  String get stacksSignInAgain => 'بیا ننوتل';

  @override
  String get stacksCouldntLoad => 'ډډونه نشي پورته کولی';

  @override
  String stackSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لړۍ',
      one: '1 لړۍ',
    );
    return '$_temp0';
  }

  @override
  String stackSavesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خوندي کوي',
      one: '1 خوندي کول',
    );
    return '$_temp0';
  }

  @override
  String stackBy(String name) {
    return 'د $name لخوا';
  }

  @override
  String get stackSpoilers => 'سپویلرز';

  @override
  String get stackEmptyEntries => 'دا کڅوړه خالي ده';

  @override
  String get stackSave => 'ذخیره خوندي کړئ';

  @override
  String get stackUnsave => 'له خوندي شوي څخه لرې کړئ';

  @override
  String get stackSavedToast => 'ستاسو په کڅوړو کې خوندي شوی';

  @override
  String get stackRemovedToast => 'ستاسو د خوندي شوي سټیکونو څخه لرې شوی';

  @override
  String userStacks(String name) {
    return 'د $name لخوا سټیکس';
  }

  @override
  String get newsTitle => 'خبرونه';

  @override
  String get newsEmpty => 'اوس خبر نشته';

  @override
  String get newsCouldntLoad => 'خبرونه پورته نشو کړای';

  @override
  String get logFileCopied => 'د لاګ لار کاپي شوه';

  @override
  String get donateSheetTitle => 'له Dartotsu خوند اخلې؟';

  @override
  String get donateSheetMessage =>
      'Dartotsu یو کس جوړ او ساتي. که ستا په کار راځي، د پراختیا ملاتړ وکړه.';

  @override
  String get donateLater => 'ښايي وروسته';

  @override
  String get glassBackground => 'د شیشې شاليد';

  @override
  String get glassBackgroundDesc =>
      'ستا د پروفایل بینر، که چېرې تا د انځور لینک نه وي ټاکلی';

  @override
  String get glassBackgroundHint =>
      'د انځور لینک (د خپل بینر لپاره یې خالي پرېږده)';

  @override
  String get followCover => 'پوښ تعقیب کړه';

  @override
  String get followCoverDesc =>
      'رنګونه شاليد تعقیبوي، او په جزیاتو پاڼو کې پوښ';

  @override
  String get followCoverMediaOnly => 'یوازې د رسنیو لپاره';

  @override
  String get followCoverMediaOnlyDesc =>
      'یوازې د رسنیو په پاڼو کې پوښ تعقیب کړئ، هر ځای نورمال رنګونه ساتي';

  @override
  String get cardStyle => 'د کارت سټایل';

  @override
  String get cardStyleDesc => 'د سرلیک ځای، اندازه، پرمختګ او نښې';

  @override
  String get customFont => 'فونټ';

  @override
  String get customFontDesc => 'ډیفالټ، ستا له وسیلې یو فایل، یا Google Fonts';

  @override
  String get customFontError => 'هغه فونټ فایل ونه لوستل شو';

  @override
  String get googleFontError => 'هغه فونټ ډاونلوډ نه شو';

  @override
  String get yourFonts => 'ستا فونټونه';

  @override
  String get addFontFile => 'د فونټ فایل اضافه کړه…';

  @override
  String get browseGoogleFonts => 'Google Fonts وڅاره…';

  @override
  String get searchGoogleFonts => 'په Google Fonts کې لټون';

  @override
  String get defaultFont => 'ډیفالټ';

  @override
  String get materialYou => 'Material You';

  @override
  String get materialYouDesc => 'د سیستم متحرک رنګ';

  @override
  String get jsonTheme => 'دودیز د تم فایل';

  @override
  String get jsonThemeDesc =>
      'له ~/.config/dartotsu/theme.json څخه ژوندي رنګونه (دودیز سکریپټ، یا ستا خپلې سمونې)';

  @override
  String get themeMode => 'د تم حالت';

  @override
  String get mode => 'حالت';

  @override
  String get trackingService => 'د تعقیب خدمت';

  @override
  String get signOut => 'وتل';

  @override
  String get signIn => 'ننوتل';

  @override
  String get notSignedIn => 'نه یې ننوتی';

  @override
  String signOutOf(String service) {
    return 'له $service څخه وځې؟';
  }

  @override
  String get checkForUpdates => 'د تازه معلوماتو ازموینه';

  @override
  String get checkForUpdatesDesc => 'د GitHub پر نوې خپرونې خبر راکړه';

  @override
  String get updateChannel => 'د تازه معلوماتو چینل';

  @override
  String get channel => 'چینل';

  @override
  String get stable => 'ثابت';

  @override
  String get preRelease => 'مخکې له خپرونې';

  @override
  String get alpha => 'الفا';

  @override
  String get checkNow => 'همدا اوس وګوره';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get settingDefault => 'ډیفالټ';

  @override
  String currentlyUsing(String value) {
    return 'اوس: $value';
  }

  @override
  String get dnsOverHttps => 'DNS-over-HTTPS';

  @override
  String get dnsDefault => 'ډیفالټ (Cloudflare)';

  @override
  String get proxy => 'پراکسي';

  @override
  String get proxyProtocol => 'ډول';

  @override
  String get proxyHost => 'کوربه';

  @override
  String get proxyPort => 'پورټ';

  @override
  String get proxyUsername => 'کارن‌نوم';

  @override
  String get proxyPassword => 'پټنوم';

  @override
  String get optional => 'اختیاري';

  @override
  String get clearCookies => 'کوکیز پاک کړه';

  @override
  String get clearCookiesDesc => 'ټول خوندي شوي کوکیز لرې کړه';

  @override
  String notImplementedArea(String area) {
    return '$area — ډیر ژر راځي';
  }

  @override
  String notImplementedService(String service) {
    return '$service تر اوسه دا نه ملاتړ کوي.';
  }

  @override
  String get couldNotLoadResults => 'پایلې پورته نه شوې';

  @override
  String get updateCheckFailed => 'د تازه معلوماتو ازموینه ونه شوه';

  @override
  String get highRefreshRate => 'لوړ ریفرېش ریټ';

  @override
  String get highRefreshRateDesc =>
      'د خپل سکرین تر ټولو لوړ ملاتړ شوی ریفرېش ریټ وکاروه';

  @override
  String get imageSave => 'انځور خوندي کړه';

  @override
  String imageSavedTo(String path) {
    return 'په $path کې خوندي شو';
  }

  @override
  String get imageActionFailed => 'انځور ډاونلوډ نه شو';

  @override
  String get imageTitleCover => 'پوښ';

  @override
  String get imageTitlePage => 'پاڼه';

  @override
  String get imageTitleBanner => 'بینر';

  @override
  String get imageTitleAvatar => 'د پروفایل انځور';

  @override
  String get verifyTls => 'سندونه تایید کړه';

  @override
  String get verifyTlsDesc =>
      'هغه سرورونه رد کړه چې ناسم HTTPS سند لري. یوازې د هغې سرچینې لپاره یې بند کړه چې خپل لاسلیک شوی سند کاروي';

  @override
  String get clearCookiesConfirm =>
      'ټول خوندي شوي کوکیز لرې کړې؟ ښايي ته له ځينو سرچینو څخه ووځې.';

  @override
  String get version => 'نسخه';

  @override
  String get gitHub => 'GitHub';

  @override
  String get gitHubDesc => 'سرچینه، ستونزې او خپرونې';

  @override
  String get discordDesc => 'ټولنه او ملاتړ';

  @override
  String get supportDeveloper => 'د پراختیا کونکي ملاتړ وکړئ';

  @override
  String get buyMeCoffee => 'ما ته یو قهوه راکړه';

  @override
  String get upiId => 'UPI ID';

  @override
  String get upiCopied => 'د UPI ID کاپي شوی';

  @override
  String get donateDesc => 'د پراختیا ملاتړ وکړه';

  @override
  String get contributors => 'ونډه والا';

  @override
  String get contributorsDesc => 'هغه خلک چې Dartotsu یې جوړ کړ';

  @override
  String get contributorsLoadFailed => 'ونډه والا پورته نه شول';

  @override
  String get forks => 'Forks';

  @override
  String get forksDesc => 'هغه پروژې چې پر Dartotsu جوړې شوې';

  @override
  String get forksEmpty => 'هېڅ فورک ونه موندل شو';

  @override
  String get sectionColors => 'رنګونه';

  @override
  String get sectionDisplay => 'ښودنه';

  @override
  String get sectionStyle => 'سټایل';

  @override
  String get sectionCommunity => 'ټولنه';

  @override
  String get sectionAppInfo => 'د اپ معلومات';

  @override
  String get sectionRequests => 'غوښتنې';

  @override
  String get sectionDnsProxy => 'DNS او پراکسي';

  @override
  String get onboardingBack => 'شاته';

  @override
  String get onboardingNext => 'بل';

  @override
  String get onboardingSkip => 'پرېږده';

  @override
  String get onboardingLanguageBody =>
      'هغه ژبه غوره کړئ چې Dartotsu پکې ښودل شوې ده. تاسو کولی شئ وروسته په ترتیباتو کې بدل کړئ.';

  @override
  String get onboardingPaletteTitle => 'خپل یې کړه';

  @override
  String get onboardingPaletteBody =>
      'یو پیلټ وټاکه. هر تأکید، له کارتونو څخه تر پلیر پورې، تعقیبوي یې.';

  @override
  String get themeModeAuto => 'اتومات';

  @override
  String get themeModeLight => 'روښانه';

  @override
  String get themeModeDark => 'تیاره';

  @override
  String get onboardingSyncTitle => 'خپل کتابتون همغږی کړه';

  @override
  String get onboardingSyncBody =>
      'په AniList کې ننوځه چې خپل لیستونه، پرمختګ او نمرې له ځان سره ولرې. یا یې پرېږده او د میلمه په توګه وګوره.';

  @override
  String get onboardingOpenLinks =>
      'د AniList او ذخیرو لینکونه په Dartotsu کې پرانیزه';

  @override
  String get onboardingPermsTitle => 'اجازې';

  @override
  String get onboardingPermsBody =>
      'اوس یې اجازه ورکړه چې ډاونلوډونه، تازه معلومات او خبرتیاوې بې وقفې کار وکړي. وروسته یې کولای شې د سیستم په تنظیماتو کې بدل کړې.';

  @override
  String get permNotifications => 'خبرتیاوې';

  @override
  String get permNotificationsDesc => 'د ډاونلوډ پرمختګ، نوې برخې او ځوابونه';

  @override
  String get permStorage => 'د ټولو فایلونو لاسرسی';

  @override
  String get permStorageDesc =>
      'ډاونلوډونه د Dartotsu په عامه پوښۍ کې خوندي کړه';

  @override
  String get permInstall => 'تازه معلومات نصب کړه';

  @override
  String get permInstallDesc =>
      'پرېږده چې Dartotsu خپل تازه معلومات پخپله نصب کړي';

  @override
  String get permBattery => 'بې حدودې بیټرۍ';

  @override
  String get permBatteryDesc => 'اوږده ډاونلوډونه په شاليد کې روان وساته';

  @override
  String get permGrant => 'اجازه ورکړه';

  @override
  String get linkOpenInApp => 'لینکونه په Dartotsu کې پرانیزه';

  @override
  String get linkOpenInAppDesc =>
      'پرېږده چې د AniList او ذخیرو لینکونه اپ پرانیزي';

  @override
  String get reviewsTitle => 'بیاکتنې';

  @override
  String get reviewsEmpty => 'تر اوسه بیاکتنه نشته';

  @override
  String get reviewsFailed => 'بیاکتنې پورته نه شوې';

  @override
  String get reviewHelpfulQuestion => 'ایا دا بیاکتنه ګټوره وه؟';

  @override
  String get reviewVoteFailed => 'ستا رایه خوندي نه شوه';

  @override
  String reviewHelpful(int n, int total) {
    return 'له $total څخه $n کسانو دا ګټور وګڼله';
  }

  @override
  String get calendarTitle => 'د خپرېدو مهال ویش';

  @override
  String get calendarToday => 'نن';

  @override
  String get calendarEmpty => 'پدې ورځ هېڅ نه خپرېږي';

  @override
  String get calendarFailed => 'مهال ویش پورته نه شو';

  @override
  String calendarChapter(int n) {
    return 'څپرکی $n';
  }

  @override
  String get calendarExpected => 'په تمه';

  @override
  String get castReceiverFailed => 'Chromecast خپل پلیر پیل نه کړ';

  @override
  String get castPlaybackFailed => 'وسیله نشي کولی دا جریان پلی کړي';

  @override
  String get shortcutNothingToContinue => 'د دوام لپاره هیڅ شی نشته';

  @override
  String shortcutNoCalendar(String service) {
    return '$service هیڅ کیلنڈر نلري';
  }

  @override
  String calendarEpisode(int n) {
    return 'برخه $n';
  }

  @override
  String get shareAnalytics => 'بې‌نومه کارونې معلومات شریک کړه';

  @override
  String get shareAnalyticsDesc =>
      'د کاروونکو بې‌نومه شمېر او د کریش راپورونه. هېڅ حساب یا شخصي معلومات نه';

  @override
  String get linkOpenAnilist => 'د AniList لینکونه په Dartotsu کې پرانیزه';

  @override
  String get linkOpenAnilistDesc =>
      'د لینکونو اداره چالان کړه چې د anilist.co لینکونه اپ پرانیزي';

  @override
  String get linkSettingsFailed => 'د سیستم تنظیمات ونه پرانیستل شول';

  @override
  String get discordRichPresence => 'Rich Presence';

  @override
  String get discordBrowsing => 'د کتنې فعالیت وښیه';

  @override
  String get discordBrowsingDesc =>
      'نه یوازې هغه څه چې ګورې یا لولې یې، بلکې هغه ټب، پاڼه یا پروفایل هم وښیه چې ګورې یې.';

  @override
  String get discordActivityType => 'د فعالیت ډول';

  @override
  String get discordActivityTypeDesc =>
      'Discord یې څنګه لیکي: \"Watching …\" یا \"Playing …\". اتومات د انیمې لپاره Watching او د نورو ټولو لپاره Playing کاروي.';

  @override
  String get discordWatching => 'ګوري';

  @override
  String get discordPlaying => 'لوبوي';

  @override
  String get discordCovers => 'پوښونه وښیه';

  @override
  String get discordCoversDesc => 'په کارت کې د پوښ انځور او د Dartotsu آیکن.';

  @override
  String get discordTimer => 'ټایمر وښیه';

  @override
  String get discordTimerDesc => 'د سرلیک لاندې تېر شوی یا پاتې وخت.';

  @override
  String get discordButtons => 'تڼۍ وښیه';

  @override
  String get discordButtonsDesc =>
      '\"View anime / manga\" او \"Open Dartotsu\" تڼۍ.';

  @override
  String get discordHideTitles => 'سرلیکونه پټ کړه';

  @override
  String get discordHideTitlesDesc =>
      'د انیمې او مانګا نومونه (او د هغوی پوښ او لینک) د \"Something private\" په نوم بدل کړه.';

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
  String get listSearchHint => 'پدې لیست کې لټون';

  @override
  String get listSort => 'ترتیب';

  @override
  String get listFilter => 'فلټر';

  @override
  String get listRandom => 'ناڅاپي سرلیک';

  @override
  String get listReverse => 'ترتیب بدل کړه';

  @override
  String get listSortDefault => 'د لیست ترتیب';

  @override
  String get listSortScore => 'ستا نمره';

  @override
  String get listSortTitle => 'سرلیک';

  @override
  String get listSortUpdated => 'وروستی تازه';

  @override
  String get listSortProgress => 'پرمختګ';

  @override
  String get listSortReleased => 'د خپرېدو نېټه';

  @override
  String get listSortAverage => 'منځنۍ نمره';

  @override
  String get listFilterFormat => 'بڼه';

  @override
  String get listFilterStatus => 'حالت';

  @override
  String get listFilterGenres => 'ژانرونه';

  @override
  String get listFilterClear => 'فلټرونه پاک کړه';

  @override
  String get listNoMatches => 'پدې لیست کې هېڅ نه برابرېږي';

  @override
  String get discordLogin => 'په Discord کې ننوځه';

  @override
  String get discordToken => 'د Discord ټوکن';

  @override
  String get discordTokenSavedSnack => 'د Discord ټوکن خوندي شو';

  @override
  String get discordTokenRemovedSnack => 'د Discord ټوکن لرې شو';

  @override
  String get discordRichPresenceRow => 'Discord Rich Presence';

  @override
  String get discordRichPresenceRowOn => 'روښانه · د بڼې د بدلولو لپاره ټچ کړه';

  @override
  String get discordRichPresenceRowOff =>
      'په خپل Discord پروفایل کې وښیه چې ته څه کوې';

  @override
  String get loginCancelled => 'ننوتل لغوه شو';

  @override
  String get invalidToken => 'ناسم ټوکن';

  @override
  String loginFailed(String error) {
    return 'ننوتل ناکام شو: $error';
  }

  @override
  String get malLoginFailed => 'د MyAnimeList ننوتل ناکام شو';

  @override
  String get kitsuLoginFailed =>
      'د Kitsu ننوتل ناکام شو. خپل بریښنالیک او پټنوم وګوره.';

  @override
  String get kitsuLoginTitle => 'په Kitsu کې ننوځه';

  @override
  String get emailOrUsername => 'بریښنالیک یا کارن‌نوم';

  @override
  String get password => 'پټنوم';

  @override
  String get kitsuProfile => 'د Kitsu پروفایل';

  @override
  String get mangaBakaLoginFailed => 'د MangaBaka ننوتل ناکام شو';

  @override
  String get comickLoginFailed => 'کامیک ننوت ناکام شو';

  @override
  String get tagline => 'ټګ لاین';

  @override
  String get trending => 'رجحان';

  @override
  String get anticipated => 'اټکل شوی';

  @override
  String get watchlist => 'د څار لیست';

  @override
  String get recommendedShows => 'وړاندیز شوي نندارې';

  @override
  String get recommendedMovies => 'وړاندیز شوي فلمونه';

  @override
  String get boxOffice => 'د بکس دفتر';

  @override
  String get popularMovies => 'مشهور فلمونه';

  @override
  String get popularShows => 'مشهورې نندارې';

  @override
  String get anticipatedMovies => 'اټکل شوي فلمونه';

  @override
  String get anticipatedShows => 'اټکل شوي نندارې';

  @override
  String get trendingShows => 'د رجحان نندارې';

  @override
  String get mostWatchedThisWeek => 'پدې اونۍ کې ډیری لیدل شوي';

  @override
  String get sortMostViewed => 'ډیری لیدل شوي';

  @override
  String get sortMostFollowed => 'ډیری تعقیب شوی';

  @override
  String get sortLatestUpdates => 'تازه تازه معلومات';

  @override
  String get translationStatusLabel => 'ژباړه';

  @override
  String get weeklySchedule => 'د اونۍ مهال ویش';

  @override
  String get mostFollowed => 'ډیری تعقیب شوي';

  @override
  String get latestUpdates => 'تازه خبرونه';

  @override
  String get trendingAnime => 'د انیمی رجحان';

  @override
  String get topRatedAnime => 'غوره درجه بندي انیم';

  @override
  String get mostFollowedAnime => 'ډیری تعقیب شوي انیمی';

  @override
  String get comickProfile => 'کامیک پروفایل';

  @override
  String get refreshFromComick => 'د کامیک څخه تازه کړئ';

  @override
  String get mangaBakaProfile => 'د MangaBaka پروفایل';

  @override
  String get refreshFromMangaBaka => 'له MangaBaka څخه تازه کړه';

  @override
  String get mangaUpdatesLoginTitle => 'MangaUpdates ته ننوتل';

  @override
  String get mangaUpdatesProfile => 'MangaUpdates پروفایل';

  @override
  String get mangaUpdatesAnimeStart => 'د انیمي موافقت پیل کیږي';

  @override
  String get mangaUpdatesAnimeEnd => 'د انیمي موافقت پای ته رسیږي';

  @override
  String get refreshFromMangaUpdates => 'له منګا اپډیټ څخه تازه کړئ';

  @override
  String get usernameOnly => 'کارن نوم';

  @override
  String get releases => 'خوشې کوي';

  @override
  String get artistsLabel => 'هنرمندان';

  @override
  String get authorsLabel => 'لیکوالان';

  @override
  String get publishersLabel => 'خپروونکي';

  @override
  String get licensedLabel => 'جواز لرونکی';

  @override
  String get contentRatingLabel => 'د منځپانګې درجه';

  @override
  String get yesLabel => 'هو';

  @override
  String get noLabel => 'نه';

  @override
  String get ratingSteps => 'د درجې ګامونه';

  @override
  String get hideNsfw => 'NSFW پټ کړه';

  @override
  String get hideNsfwSourcesDesc =>
      'د فیډونو او سرچینې غوره کونکي څخه 18+ نښه شوي سرچینې پټ کړئ. دوی نصب پاتې دي.';

  @override
  String get hideNsfwDesc =>
      'بالغ سرلیکونه له فیډونو او لټون څخه لرې وساته، او خپل بالغ ننوتنې د پټ میډیا لاندې وښیه.';

  @override
  String get kitsuAccountOptions => 'د Kitsu د حساب غوراوي';

  @override
  String get mangaBakaAccountOptions => 'د MangaBaka د حساب اختیارونه';

  @override
  String get comickClientId => 'د کامیک پیرودونکي ID';

  @override
  String get comickClientIdDesc =>
      'د ګمرک پیرودونکي ID په comick.dev کې ثبت شوی';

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
  String get couldNotUpdateKitsuSettings => 'ستا د Kitsu تنظیمات تازه نه شول';

  @override
  String get titleCanonical => 'کانونیکل';

  @override
  String get titleRomanized => 'رومانیزه شوی';

  @override
  String get titleLocalized => 'ځایي شوی';

  @override
  String get ratingSystem => 'د درجه‌بندۍ سیستم';

  @override
  String get ratingSimple => 'ساده (۳ مخونه)';

  @override
  String get ratingRegular => 'عادي (۵ ستوري)';

  @override
  String get ratingAdvanced => 'پرمخته (۱۰ نمرې)';

  @override
  String get contentFilter => 'د منځپانګې فلټر';

  @override
  String get contentSfw => 'یوازې د کار لپاره خوندي';

  @override
  String get contentSometimes => 'په لټونونو کې بالغ منځپانګه';

  @override
  String get contentEverywhere => 'هر ځای بالغ منځپانګه';

  @override
  String get shareToGlobal => 'نړیوال فیډ ته شریک کړه';

  @override
  String get shareToGlobalDesc =>
      'پرېږده چې ستا فعالیت د Kitsu په نړیوال فیډ کې ښکاره شي.';

  @override
  String get memberSince => 'غړی له';

  @override
  String get location => 'ځای';

  @override
  String get accountType => 'د حساب ډول';

  @override
  String get accountSupporter => 'ملاتړی';

  @override
  String get accountFree => 'وړیا';

  @override
  String get accountDetails => 'د حساب جزیات';

  @override
  String get refreshFromKitsu => 'له Kitsu څخه تازه کړه';

  @override
  String get simklReadOnly => 'Simkl یوازې د لوستلو لاسرسی ورکړ';

  @override
  String get incognitoEditsBlocked => 'پټ حالت: د لیست سمونې بندې دي';

  @override
  String serviceError(String service, String error) {
    return '$service: $error';
  }

  @override
  String get incognitoProgressNotSaved => 'پټ حالت: پرمختګ خوندي نه شو';

  @override
  String progressSet(int progress) {
    return 'پرمختګ $progress ته وټاکل شو';
  }

  @override
  String removedFromList(String title) {
    return '$title ستا له لیست څخه لرې شو';
  }

  @override
  String get following => 'تعقیبوې';

  @override
  String get followsMutual => 'متقابل';

  @override
  String get followsNotMutual => 'متقابل نه';

  @override
  String get homeSections => 'د کور برخې';

  @override
  String get homeSectionsHint =>
      'د ترتیب بدلولو لپاره یې راکش کړه. پټې برخې هیڅکله نه راځي.';

  @override
  String get customListDeleteFailed => 'دودیز لیست ړنګول ناکام شول';

  @override
  String get customListsSaveFailed => 'دودیز لیستونه خوندي کول ناکام شول';

  @override
  String get customListsSaved => 'دودیز لیستونه خوندي شول';

  @override
  String get listName => 'د لیست نوم';

  @override
  String get addList => 'لیست اضافه کړه';

  @override
  String get voiceActors => 'غږ لوبغاړي';

  @override
  String voiceActorsIn(String name) {
    return 'غږیز لوبغاړي · $name';
  }

  @override
  String get animeAppearances => 'په انیمې کې ښکاره کېدنه';

  @override
  String get mangaAppearances => 'په مانګا کې ښکاره کېدنه';

  @override
  String get voicedCharacters => 'غږ ورکړل شوي کرکټرونه';

  @override
  String get animeCredits => 'د انیمې کریډیټونه';

  @override
  String get mangaCredits => 'د مانګا کریډیټونه';

  @override
  String get mainProductions => 'اصلي تولیدات';

  @override
  String get otherWorks => 'نور کارونه';

  @override
  String get prequel => 'پریکویل';

  @override
  String get sequel => 'پرله پسې';

  @override
  String get previousSeason => 'تېر فصل';

  @override
  String get thisSeason => 'دا فصل';

  @override
  String get nextSeason => 'بل فصل';

  @override
  String get voiceRoles => 'غږیز رولونه';

  @override
  String get staffPositions => 'د عملې پوستونه';

  @override
  String get mangaWorks => 'د مانګا کارونه';

  @override
  String get malProfile => 'د MyAnimeList پروفایل';

  @override
  String get refreshFromMal => 'له MyAnimeList څخه تازه کړه';

  @override
  String get repullProfileCounts => 'خپل پروفایل او شمېرې بیا راوله';

  @override
  String get refreshed => 'تازه شو';

  @override
  String get simklProfile => 'د Simkl پروفایل';

  @override
  String get traktProfile => 'د ټراکټ پروفایل';

  @override
  String get refreshFromSimkl => 'له Simkl څخه تازه کړه';

  @override
  String get refreshFromTrakt => 'له Trakt څخه تازه کړئ';

  @override
  String get repullProfileLibrary => 'خپل پروفایل او کتابتون بیا راوله';

  @override
  String get simklSignInToSearch => 'د لټون لپاره په Simkl کې ننوځه';

  @override
  String get dropRate => 'د پرېښودلو کچه';

  @override
  String get simklAttribution =>
      'معلومات او هنري کارونه د Simkl له خوا. په Simkl کې وګوره';

  @override
  String get traktAttribution =>
      'ډاټا او هنري کار د Trakt لخوا چمتو شوی. په Trakt کې وګورئ';

  @override
  String get listsLiked => 'خوښ شوی';

  @override
  String get listsYours => 'ستاسو';

  @override
  String get traktVip => 'VIP';

  @override
  String get traktVipMember => 'د ټراکټ VIP غړی';

  @override
  String get onHold => 'په انتظار کې';

  @override
  String get scoredBy => 'نمره یې ورکړې';

  @override
  String get planToWatch => 'د کتلو پلان';

  @override
  String get planToRead => 'د لوستلو پلان';

  @override
  String get timesRewatched => 'څو ځلې بیا کتل شوي';

  @override
  String get timesReread => 'څو ځلې بیا لوستل شوي';

  @override
  String get comments => 'نظرونه';

  @override
  String get moviesAndSeries => 'فلمونه او سریالونه';

  @override
  String get simklMoviesOnly => 'یوازې فلمونه او لړۍ';

  @override
  String get simklMoviesOnlyDesc =>
      'د انیم ټب ځای په ځای کوي: لومړی فلمونه ، بیا د څو anime قطارونو سره ښیې';

  @override
  String get trackingOnly => 'یوازې تعقیب';

  @override
  String get signedIn => 'ننوتی';

  @override
  String get searchLanguage => 'د لټون ژبه';

  @override
  String get savedToList => 'ستا په لیست کې خوندي شو';

  @override
  String get removedFromYourList => 'ستا له لیست څخه لرې شو';

  @override
  String get retry => 'بیا هڅه';

  @override
  String get synopsis => 'لنډیز';

  @override
  String get details => 'جزیات';

  @override
  String get addToList => 'لیست ته اضافه کړه';

  @override
  String get trailer => 'تریلر';

  @override
  String get trailerQuality => 'د ټریلر کیفیت';

  @override
  String get linkCopied => 'لینک کاپي شو';

  @override
  String get detailStale =>
      'اینی لیست ته رسیدلی نه شو. دا معلومات خوندي شوي او کیدای شي زاړه وي.';

  @override
  String get copyLink => 'لینک کاپي کړه';

  @override
  String get openInBrowser => 'په براوزر کې پرانیزه';

  @override
  String viewOnSource(String source) {
    return 'په $source کې وګوره';
  }

  @override
  String episodeAirsIn(int ep, String time) {
    return 'برخه $ep په $time کې خپرېږي';
  }

  @override
  String nextEpisodeIn(String time) {
    return 'بله برخه په $time کې';
  }

  @override
  String chapterExpectedIn(int chapter, String time) {
    return '$chapter څپرکی شاوخوا $time کې راځي';
  }

  @override
  String get logPathCopied => 'د لاګ فایل لار کلیپ‌بورډ ته کاپي شوه';

  @override
  String get animeSource => 'د انیمې سرچینه';

  @override
  String get mangaSource => 'د مانګا سرچینه';

  @override
  String get popular => 'مشهور';

  @override
  String get allCustomLists => 'ټول دودیز لیست';

  @override
  String get simklTitleLanguage => 'د انیم سرلیک ژبه';

  @override
  String get titleLanguageEnglish => 'انګلیسي';

  @override
  String get titleLanguageRomaji => 'روماجي';

  @override
  String get simklListsTrending => 'رجحان';

  @override
  String get simklListsMostLiked => 'ډیر خوښ شوی';

  @override
  String get simklListsMostFollowed => 'ډیری تعقیب شوی';

  @override
  String get simklListsOfficial => 'رسمي';

  @override
  String simklListTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سرلیکونه',
      one: '1 عنوان',
    );
    return '$_temp0';
  }

  @override
  String get people => 'خلک';

  @override
  String get mostComments => 'ډیری تبصرې';

  @override
  String get alphabetical => 'د الفبا مطابق';

  @override
  String get latest => 'وروستی';

  @override
  String get saved => 'خوندي';

  @override
  String get nothingMatched => 'هېڅ نه برابر شو';

  @override
  String get nothingSavedFromSource =>
      'تر اوسه له دې سرچینې څخه هېڅ خوندي نه دي';

  @override
  String get sourceReturnedNothing => 'دې سرچینې هېڅ نه راستون کړل';

  @override
  String get checkConnectionOrSource =>
      'خپله اړیکه وګوره یا بله سرچینه هڅه کړه.';

  @override
  String get tryDifferentSearch => 'بل د لټون کلمه هڅه کړه.';

  @override
  String get savedTitlesAppearHere =>
      'هغه سرلیکونه چې ته یې لیست ته اضافه کوې دلته ښکاري.';

  @override
  String get tryOtherFeed => 'بل فیډ هڅه کړه یا لټون وکړه.';

  @override
  String searchSource(String source) {
    return 'په $source کې لټون';
  }

  @override
  String get animeExtensions => 'د انیمې اکستنشنونه';

  @override
  String get mangaExtensions => 'د مانګا اکستنشنونه';

  @override
  String get nothingHereYet => 'تر اوسه دلته هېڅ نشته';

  @override
  String get savedOnDeviceUntilLogin =>
      'لاندې هر څه پدې وسیله کې خوندي دي تر څو چې ته یې نه کړې.';

  @override
  String get yourProfile => 'ستا پروفایل';

  @override
  String get activity => 'فعالیت';

  @override
  String get extensions => 'اکستنشنونه';

  @override
  String get logOut => 'وتل';

  @override
  String get logIn => 'ننوتل';

  @override
  String get logOutConfirm => 'ایا ډاډه یې چې وځې؟';

  @override
  String get incognitoMode => 'پټ حالت';

  @override
  String get alsoBlockListEdits => 'د لیست سمونې هم بندې کړه';

  @override
  String get offlineMode => 'آفلاین حالت';

  @override
  String get switchService => 'خدمت بدل کړه';

  @override
  String logOutOf(String name) {
    return 'له $name څخه وځه';
  }

  @override
  String get loggedIn => 'ننوتی';

  @override
  String get notifications => 'خبرتیاوې';

  @override
  String get nothingNew => 'هېڅ نوی نشته';

  @override
  String get thisWeek => 'دا اونۍ';

  @override
  String get listOnly => 'یوازې لیست';

  @override
  String get notInList => 'په لیست کې نشته';

  @override
  String get filter => 'فلټر';

  @override
  String get searchResults => 'د لټون پایلې';

  @override
  String get recentSearches => 'وروستي لټونونه';

  @override
  String get searchOrSetFilter => 'لټون وکړه یا فلټر وټاکه';

  @override
  String get filters => 'فلټرونه';

  @override
  String get showLess => 'لږ وښیه';

  @override
  String get showAll => 'ټول وښیه';

  @override
  String get apply => 'پلي کړه';

  @override
  String get preview => 'مخکتنه';

  @override
  String get preset => 'پریسیټ';

  @override
  String get cardNormal => 'عادي';

  @override
  String get cardOnCard => 'پر کارت باندې';

  @override
  String get cardInCard => 'د کارت دننه';

  @override
  String get size => 'اندازه';

  @override
  String get cardWidth => 'د کارت پلنوالی';

  @override
  String get compact => 'فشرده';

  @override
  String get coverAndTitleOnly => 'یوازې پوښ او سرلیک';

  @override
  String get titleLines => 'د سرلیک کرښې';

  @override
  String get shape => 'بڼه';

  @override
  String get posterShape => 'د پوسټر بڼه';

  @override
  String get cornerRadius => 'د کونج ګردوالی';

  @override
  String get off => 'بند';

  @override
  String get topLeft => 'پورته کيڼ';

  @override
  String get topRight => 'پورته ښي';

  @override
  String get bottomLeft => 'ښکته کيڼ';

  @override
  String get bottomRight => 'ښکته ښي';

  @override
  String get overlays => 'پوښونه';

  @override
  String get progressCount => 'پرمختګ / شمېر';

  @override
  String get pill => 'ګولۍ';

  @override
  String get bar => 'پټۍ';

  @override
  String get outside => 'بهر';

  @override
  String get scoreBadge => 'د نمرې نښه';

  @override
  String get airingDot => 'د خپرېدو نقطه';

  @override
  String get updateAvailable => 'تازه معلومات شته';

  @override
  String get notInstalled => 'نصب شوی نه دی';

  @override
  String get done => 'ترسره شو';

  @override
  String get searchOrEnterUrl => 'لټون وکړه یا URL ولیکه';

  @override
  String get refresh => 'تازه کړه';

  @override
  String get animePlanetRank => 'رتبه';

  @override
  String get animePlanetMagazine => 'مجله';

  @override
  String get animePlanetRefreshLists => 'خپل لیستونه تازه کړئ';

  @override
  String get animePlanetRefreshListsDesc =>
      'خپل د انیم - سیارې لیستونه بیا ولولئ';

  @override
  String get animePlanetLocalNote =>
      'په خپل Anime-Planet حساب کې د بدلونونو خوندي کولو لپاره لاسلیک وکړئ. تر هغه وخته پورې دوی په دې وسیله پاتې کیږي';

  @override
  String get share => 'شریک کړه';

  @override
  String get characters => 'کرکټرونه';

  @override
  String get staff => 'عمله';

  @override
  String get readMore => 'نور ولوله';

  @override
  String get couldNotLoadList => 'لیست پورته نه شو';

  @override
  String get logInToFavourite => 'د خوښیو اضافه کولو لپاره ننوځه';

  @override
  String get alsoKnownAs => 'بل نوم';

  @override
  String get hideSpoilerNames => 'د سپوئلر نومونه پټ کړه';

  @override
  String get showSpoilerNames => 'د سپوئلر نومونه وښیه';

  @override
  String get favourited => 'خوښې ته اضافه شو';

  @override
  String get favourite => 'خوښ';

  @override
  String get couldNotOpenTitle => 'دا سرلیک ونه پرانیستل شو';

  @override
  String get nobodyHereYet => 'تر اوسه دلته هېڅوک نشته';

  @override
  String get noMatches => 'هېڅ برابري نشته';

  @override
  String get gridView => 'د جال لید';

  @override
  String get fullWidth => 'بشپړ پلنوالی';

  @override
  String get userNotFound => 'کارن ونه موندل شو';

  @override
  String get couldNotUpdateFollow => 'تعقیب تازه نه شو';

  @override
  String followedUser(String name) {
    return '$name دې تعقیب کړ';
  }

  @override
  String unfollowedUser(String name) {
    return '$name دې نور نه تعقیبوې';
  }

  @override
  String get messages => 'پیغامونه';

  @override
  String get logInToSeeMessages => 'د خپلو پیغامونو لیدلو لپاره ننوځه';

  @override
  String get editActivity => 'فعالیت سم کړه';

  @override
  String get newActivity => 'نوی فعالیت';

  @override
  String get editMessage => 'پیغام سم کړه';

  @override
  String get writeMessage => 'یو پیغام ولیکه';

  @override
  String get editReply => 'ځواب سم کړه';

  @override
  String get posted => 'پوسټ شو';

  @override
  String get couldNotPost => 'پوسټ نه شو';

  @override
  String get nothingToPreview => 'د مخکتنې لپاره هېڅ نشته';

  @override
  String get writeSomethingHint => 'څه ولیکه… دلته د AniList مارک‌ډاون کار کوي';

  @override
  String get privateMessage => 'شخصي پیغام';

  @override
  String get post => 'پوسټ';

  @override
  String get nothingHere => 'دلته هېڅ نشته';

  @override
  String get noAnimeProgress => 'د انیمې پرمختګ نشته';

  @override
  String get noMangaProgress => 'د مانګا پرمختګ نشته';

  @override
  String get noMessages => 'پیغام نشته';

  @override
  String get writeMessageHint => 'یو پیغام ولیکه…';

  @override
  String get shareSomethingHint => 'یو څه شریک کړه…';

  @override
  String get all => 'ټول';

  @override
  String get anime => 'انیمې';

  @override
  String get manga => 'مانګا';

  @override
  String get count => 'شمېر';

  @override
  String get hoursWatched => 'کتل شوي ساعتونه';

  @override
  String get chaptersRead => 'لوستل شوي فصلونه';

  @override
  String get meanScore => 'منځنۍ نمره';

  @override
  String get noStatsYet => 'تر اوسه احصایې نشته';

  @override
  String get totalEntries => 'ټولې ننوتنې';

  @override
  String get episodesWatched => 'کتل شوې برخې';

  @override
  String get daysWatched => 'د کتلو ورځې';

  @override
  String get volumesRead => 'لوستل شوې ټوکرونه';

  @override
  String get standardDeviation => 'معیاري انحراف';

  @override
  String get showMore => 'نور وښیه';

  @override
  String get followsYou => 'تا تعقیبوي';

  @override
  String get nobodyYet => 'تر اوسه هېڅوک نشته';

  @override
  String get logInToLike => 'د خوښولو لپاره ننوځه';

  @override
  String get failedToLikeActivity => 'فعالیت خوښ نه شو';

  @override
  String get deleteActivityConfirm => 'فعالیت ړنګ کړې؟';

  @override
  String get deletedActivity => 'فعالیت ړنګ شو';

  @override
  String get failedToDeleteActivity => 'فعالیت ړنګ نه شو';

  @override
  String get subscribed => 'ګډون شو';

  @override
  String get unsubscribed => 'ګډون لغوه شو';

  @override
  String get failedToUpdateSubscription => 'ګډون تازه نه شو';

  @override
  String get edit => 'سمول';

  @override
  String get delete => 'ړنګول';

  @override
  String get likedBy => 'خوښ کړی دی';

  @override
  String get follow => 'تعقیب کړه';

  @override
  String get nameCopied => 'نوم کاپي شو';

  @override
  String get followsEachOther => 'یو بل تعقیبوئ';

  @override
  String get unfollow => 'تعقیب مه کوه';

  @override
  String get userIdCopied => 'د کارن ID کاپي شو';

  @override
  String get shareProfile => 'پروفایل شریک کړه';

  @override
  String get copyUserId => 'د کارن ID کاپي کړه';

  @override
  String get failedToDelete => 'ړنګول ناکام شو';

  @override
  String get failedToLike => 'خوښول ناکام شو';

  @override
  String get replies => 'ځوابونه';

  @override
  String get reply => 'ځواب ورکړه';

  @override
  String get noRepliesYet => 'تر اوسه ځوابونه نشته';

  @override
  String get favouriteAnime => 'خوښ انیمې';

  @override
  String get favouriteManga => 'خوښه مانګا';

  @override
  String get favouriteCharacters => 'خوښ کرکټرونه';

  @override
  String get favouriteStaff => 'خوښه عمله';

  @override
  String get favouriteStudios => 'خوښ سټوډیوګانې';

  @override
  String get noFavouritesYet => 'تر اوسه خوښې نشته';

  @override
  String get yourStory => 'ستا کیسه';

  @override
  String get copiedToClipboard => 'کلیپ‌بورډ ته کاپي شو';

  @override
  String get justNow => 'همدا اوس';

  @override
  String get openImage => 'انځور پرانیزه';

  @override
  String get hideSpoiler => 'سپوئلر پټ کړه';

  @override
  String get showSpoiler => 'سپوئلر وښیه';

  @override
  String get status => 'حالت';

  @override
  String get score => 'نمره';

  @override
  String get started => 'پیل شوی';

  @override
  String get completed => 'بشپړ شوی';

  @override
  String get private => 'شخصي';

  @override
  String get hideFromStatusLists => 'له حالت لیستونو څخه یې پټ کړه';

  @override
  String get totalRepeats => 'ټول تکرارونه';

  @override
  String get other => 'نور';

  @override
  String get customLists => 'دودیز لیستونه';

  @override
  String get activeDays => 'فعالې ورځې';

  @override
  String get longestStreak => 'تر ټولو اوږد لړۍ';

  @override
  String get currentStreak => 'اوسنۍ لړۍ';

  @override
  String get tapOrHoverDay => 'یوه ورځ ټچ کړه یا پرې ماوس وساته';

  @override
  String get less => 'لږ';

  @override
  String get more => 'ډیر';

  @override
  String epIn(int ep, String time) {
    return 'برخه $ep په $time کې';
  }

  @override
  String get sectionLoading => 'پورته کېږي';

  @override
  String get querySize => 'د پوښتنې اندازه';

  @override
  String get querySizeDesc =>
      'یوه لویه پوښتنه ټولې کرښې (او بشپړ پروفایل) په یوه غوښتنه کې راوړي. ویشل شوې پوښتنې د هرې کرښې یا د پروفایل د برخې لپاره کوچنۍ غوښتنه لیږي: هره یوه چټکه ده او برخې د رسېدو سره سم ښکاري.';

  @override
  String get oneBig => 'یوه لویه';

  @override
  String get split => 'ویشل شوې';

  @override
  String get sectionSocial => 'ټولنیز';

  @override
  String get systemNotifications => 'د سیستم خبرتیاوې';

  @override
  String get feedLayout => 'د فیډ ترتیب';

  @override
  String sectionsShown(int shown, int total) {
    return 'له $total څخه $shown ښودل شوي — د ټاکلو او ترتیب بدلولو لپاره ټچ کړه';
  }

  @override
  String labelSections(String label) {
    return '$label برخې';
  }

  @override
  String get accountOptions => 'د حساب غوراوي';

  @override
  String get anilistAccountOptions => 'د AniList د حساب غوراوي';

  @override
  String get sectionPrivacy => 'محرمیت';

  @override
  String get hidePrivateEntries => 'شخصي ننوتنې پټ کړه';

  @override
  String get hidePrivateEntriesDesc =>
      'هغه ننوتنې چې په AniList کې شخصي نښه شوې له فیډ څخه لرې وساته';

  @override
  String get anilistExcludeList => 'خپل لیست مه ښيه';

  @override
  String get anilistExcludeListDesc =>
      'هغه سرلیکونه چې مخکې ستا په AniList کې دي د انیمې او مانګا له پاڼو لرې کړه';

  @override
  String get anilistProfile => 'د AniList پروفایل';

  @override
  String get refreshFromAnilist => 'له AniList څخه تازه کړه';

  @override
  String get couldNotUpdateAnilistSettings => 'د AniList تنظیمات تازه نه شول';

  @override
  String get sectionNames => 'نومونه';

  @override
  String get titleLanguage => 'د سرلیک ژبه';

  @override
  String get titleLanguageDesc =>
      'سرلیکونه په هر ځای کې څنګه لیکل کېږي، لکه Attack on Titan / Shingeki no Kyojin / 進撃の巨人.';

  @override
  String get staffCharacterNames => 'د عملې او کرکټرونو نومونه';

  @override
  String get sectionLists => 'لیستونه';

  @override
  String get scoreFormat => 'د نمرې بڼه';

  @override
  String get sortListsBy => 'لیستونه د دې له مخې ترتیب کړه';

  @override
  String labelCustomLists(String label) {
    return 'دودیز $label لیستونه';
  }

  @override
  String customListsCount(int count) {
    return '$count لیستونه — د اضافه کولو یا لرې کولو لپاره ټچ کړه';
  }

  @override
  String get mergeActivities => 'فعالیتونه یو ځای کړه';

  @override
  String minutesCount(int count) {
    return '$count دقیقې';
  }

  @override
  String get timezone => 'د وخت سیمه';

  @override
  String get notSet => 'نه دی ټاکل شوی';

  @override
  String get airingNotifications => 'د خپرېدو خبرتیاوې';

  @override
  String get airingNotificationsDesc =>
      'کله چې د تعقیب شوي شو یوه برخه خپره شي خبر شه';

  @override
  String get displayAdultContent => 'بالغ منځپانګه وښیه';

  @override
  String get displayAdultContentDesc =>
      'په لټون، کتنه او فیډونو کې ۱۸+ سرلیکونه شامل کړه';

  @override
  String get restrictMessages => 'پیغامونه یوازې تعقیب شوو ته محدود کړه';

  @override
  String get restrictMessagesDesc =>
      'یوازې هغه خلک چې ته یې تعقیبوې کولای شي پیغام درکړي';

  @override
  String get sectionServices => 'خدمتونه';

  @override
  String get novel => 'ناول';

  @override
  String labelService(String label) {
    return 'د $label خدمت';
  }

  @override
  String nameSettings(String name) {
    return 'د $name تنظیمات';
  }

  @override
  String extensionBridgeOptions(String name) {
    return 'د $name د اکستنشن پل غوراوي';
  }

  @override
  String extensionServiceFailed(String name, String error) {
    return '$name پیل نه شو: $error';
  }

  @override
  String get importLists => 'لیستونه واردول';

  @override
  String get importListsDesc =>
      'د Aniyomi، Mihon / Tachiyomi یا Kotatsu له بیک‌اپونو څخه';

  @override
  String get exportLists => 'لیستونه صادرول';

  @override
  String get exportListsDesc => 'د Aniyomi، Mihon یا Kotatsu بیک‌اپ ته';

  @override
  String get sectionBrowse => 'کتنه';

  @override
  String get readingTab => 'د لوستلو ټب';

  @override
  String get readingTabDesc => 'دریم ټب کوم اکستنشنونه ښیي';

  @override
  String get firstTab => 'لومړی ټب';

  @override
  String get firstTabDesc =>
      'کوم توسیع چې لومړی ټب ښیې. دلته منګا غوره کړئ او د لوستلو په ټب کې ناول د بار څخه انیمونو پریښودو لپاره';

  @override
  String get novelExtensions => 'د ناول توسیع';

  @override
  String get defaultFeed => 'ډیفالټ فیډ';

  @override
  String get defaultFeedDesc => 'یوه سرچینه له کوم لیست سره پرانیستل کېږي';

  @override
  String noServiceSupports(String type) {
    return 'هېڅ خدمت $type نه ملاتړ کوي';
  }

  @override
  String sourcesLoading(String name, int loaded, int installed) {
    return '$name · له $installed څخه $loaded سرچینې پورته کېږي';
  }

  @override
  String noExtensionServiceSupportsHere(String type) {
    return 'دلته هېڅ د اکستنشن خدمت $type نه ملاتړ کوي.';
  }

  @override
  String get loadDataFrom => 'معلومات له دې څخه پورته کړه';

  @override
  String noInstalledSourcesYet(String type) {
    return 'تر اوسه نصب شوې $type سرچینې نشته.';
  }

  @override
  String extensionNotInstalled(String name) {
    return 'د $name اکستنشن نصب شوی نه دی';
  }

  @override
  String get thisSource => 'دا سرچینه';

  @override
  String failedToAddRepository(String error) {
    return 'ذخیره اضافه کول ناکام شول: $error';
  }

  @override
  String installedType(String type) {
    return 'نصب شوي $type';
  }

  @override
  String availableType(String type) {
    return 'شته $type';
  }

  @override
  String noInstalledExtensions(String type) {
    return 'نصب شوي $type اکستنشنونه نشته';
  }

  @override
  String noAvailableExtensions(String type) {
    return 'شته $type اکستنشنونه نشته';
  }

  @override
  String get nothingToShowYet => 'تر اوسه د ښودلو لپاره هېڅ نشته';

  @override
  String get addTitlesHint =>
      'خپل لیست ته څو سرلیکونه اضافه کړه او دلته به ښکاره شي.';

  @override
  String get couldntLoad => 'پورته نه شو';

  @override
  String get progressStyleHint =>
      'ګولۍ او پټۍ پر پوسټر ایښودل کېږي؛ بهر ورته شمېره په ساده متن کې ښیي — یو وټاکه.';

  @override
  String get nixManagedUpdate =>
      'دا جوړونه د Nix له خوا اداره کېږي — د دلته تازه کولو پر ځای په خپل flake کې \"nix flake update\" چلوه او بیا جوړ کړه';

  @override
  String autoUpdateFailed(String error) {
    return 'اتوماتیک تازه کول ناکام شول ($error) — د ډاونلوډ پاڼه پرانیستل کېږي';
  }

  @override
  String get unknownPreference => 'نامعلوم غوراوی';

  @override
  String unsupportedPreferenceType(String type) {
    return 'ملاتړ ناشوی د غوراوي ډول $type';
  }

  @override
  String get notYetReleased => 'لا نه دی خپور شوی';

  @override
  String get notStarted => 'لا نه دی پیل شوی';

  @override
  String get country => 'هیواد';

  @override
  String get sort => 'ترتیب';

  @override
  String get chooseBackupDialog => 'د Aniyomi، Mihon یا Kotatsu بیک‌اپ وټاکه';

  @override
  String get importListsHint =>
      'له Aniyomi، Mihon / Tachiyomi یا Kotatsu څخه کتابتون راوله. سرلیکونه، پوښونه، پرمختګ او کټګورۍ پاتې کېږي.';

  @override
  String get chooseBackupFile => 'د بیک‌اپ فایل وټاکه';

  @override
  String importAnimeCount(int count) {
    return '$count انیمې واردې کړه';
  }

  @override
  String importMangaCount(int count) {
    return '$count مانګا واردې کړه';
  }

  @override
  String get mergeWithExisting => 'له موجودو لیستونو سره یو ځای کړه';

  @override
  String get mergeWithExistingDesc =>
      'هغه څه چې لرې ساتي؛ بند یې برابر سرلیکونه بدلوي';

  @override
  String get chooseAnother => 'بل وټاکه';

  @override
  String get import => 'واردول';

  @override
  String animeCount(int count) {
    return '$count انیمې';
  }

  @override
  String mangaCount(int count) {
    return '$count مانګا';
  }

  @override
  String savedPath(String path) {
    return '$path خوندي شو';
  }

  @override
  String exportFailed(String error) {
    return 'صادرول ناکام شول: $error';
  }

  @override
  String get nothingInLocalLists => 'ستا په ځایي لیستونو کې تر اوسه هېڅ نشته.';

  @override
  String exportsSummary(int anime, int manga) {
    return 'ستا له ځایي لیستونو $anime انیمې او $manga مانګا صادروي. Kotatsu یوازې مانګا ملاتړ کوي.';
  }

  @override
  String get saveToFolder => 'په پوښۍ کې خوندي کړه';

  @override
  String get formatAnimeManga => 'انیمې او مانګا · .tachibk';

  @override
  String get formatMangaTachibk => 'یوازې مانګا · .tachibk';

  @override
  String get formatMangaZip => 'یوازې مانګا · .zip';

  @override
  String get genres => 'ژانرونه';

  @override
  String get relations => 'اړیکې';

  @override
  String get recommendations => 'وړاندیزونه';

  @override
  String get openings => 'پرانیستنې';

  @override
  String get endings => 'پای‌ټکي';

  @override
  String get background => 'شاليد';

  @override
  String get links => 'لینکونه';

  @override
  String get rank => 'رتبه';

  @override
  String get members => 'غړي';

  @override
  String get favorites => 'خوښې';

  @override
  String get episodes => 'برخې';

  @override
  String get chapters => 'فصلونه';

  @override
  String get volumes => 'ټوکرونه';

  @override
  String get format => 'بڼه';

  @override
  String get source => 'سرچینه';

  @override
  String get duration => 'موده';

  @override
  String minutesPerEpisode(int minutes) {
    return 'په هره برخه $minutes دقیقې';
  }

  @override
  String get rating => 'درجه';

  @override
  String get studio => 'سټوډیو';

  @override
  String get serialization => 'لړۍ کېدنه';

  @override
  String get season => 'فصل';

  @override
  String get year => 'کال';

  @override
  String get filterAny => 'کوم';

  @override
  String get broadcast => 'خپرونه';

  @override
  String get aired => 'خپور شوی';

  @override
  String get published => 'چاپ شوی';

  @override
  String get popularity => 'شهرت';

  @override
  String get community => 'ټولنه';

  @override
  String get watching => 'ګوري';

  @override
  String get reading => 'لولي';

  @override
  String get dropped => 'پرېښودل شوي';

  @override
  String get unfinished => 'ناببره';

  @override
  String get planned => 'پلان شوي';

  @override
  String get trailers => 'تریلرونه';

  @override
  String get ratings => 'درجې';

  @override
  String get originalTitle => 'اصلي';

  @override
  String get titleLabel => 'سرلیک';

  @override
  String get votes => 'رایې';

  @override
  String get watchedStat => 'کتل شوي';

  @override
  String get runtime => 'اوږدوالی';

  @override
  String get director => 'رهبر';

  @override
  String get network => 'شبکه';

  @override
  String get certification => 'تصدیق';

  @override
  String get airs => 'خپرېږي';

  @override
  String get budget => 'بودجه';

  @override
  String get revenue => 'عاید';

  @override
  String get released => 'خپور شو';

  @override
  String get tags => 'ټګونه';

  @override
  String get author => 'لیکوال';

  @override
  String get born => 'زېږېدنه';

  @override
  String get died => 'مړ شو';

  @override
  String get birthplace => 'د زیږون ځای';

  @override
  String get department => 'څانګه';

  @override
  String get website => 'ویب‌پاڼه';

  @override
  String get established => 'بنسټ';

  @override
  String get manhwa => 'مینه وال';

  @override
  String get manhua => 'مینه';

  @override
  String get novels => 'ناولونه';

  @override
  String get thisMonth => 'دا میاشت';

  @override
  String get movies => 'فلمونه';

  @override
  String get shows => 'شوګانې';

  @override
  String get moviesWatched => 'فلمونه کتل';

  @override
  String get showsWatched => 'نندارې ته کتل شوي';

  @override
  String get moviesCollected => 'راټول شوي فلمونه';

  @override
  String get showsCollected => 'راټول شوي نندارې';

  @override
  String get rewatching => 'بیا ګوري';

  @override
  String get rereading => 'بیا لولي';

  @override
  String get watchedStatus => 'کتل شوي';

  @override
  String get planning => 'پلان شوي';

  @override
  String get paused => 'ځنډول شوي';

  @override
  String get watch => 'وګوره';

  @override
  String get read => 'ولوله';

  @override
  String get finished => 'پای ته رسېدلي';

  @override
  String get releasing => 'خپرېږي';

  @override
  String get cancelled => 'لغوه شوي';

  @override
  String get hiatus => 'وقفه';

  @override
  String get remove => 'لرې کړه';

  @override
  String syncToService(String service) {
    return 'له $service سره همغږی کړه';
  }

  @override
  String syncedToService(String service) {
    return 'له $service سره همغږی شو';
  }

  @override
  String get latestReleases => 'وروستۍ خپرونې';

  @override
  String get topRated => 'تر ټولو لوړ درجه شوي';

  @override
  String localSection(String title) {
    return '$title · ځایي';
  }

  @override
  String get localEntryNote =>
      'دا سرلیک یوازې ستا په ځایي لیست کې دی. دلته سمونه بنده ده ځکه چې ستا له حساب لیست سره ټکر کولای شي؛ بیا هم یې لرې کولای شې.';

  @override
  String get cardPresetPoster => 'پوسټر';

  @override
  String get cardPresetCard => 'کارت';

  @override
  String get cardPresetCozy => 'آرامه';

  @override
  String get sortTopRated => 'تر ټولو لوړ درجه شوي';

  @override
  String get sortMostPopular => 'تر ټولو مشهور';

  @override
  String get sortTrending => 'په ټرینډ کې';

  @override
  String get sortNewest => 'تر ټولو نوي';

  @override
  String get sortAz => 'A–Z';

  @override
  String get sortMostFavourited => 'تر ټولو خوښ شوي';

  @override
  String get anyCountry => 'هر هیواد';

  @override
  String get orderScore => 'نمره';

  @override
  String get orderTitle => 'سرلیک';

  @override
  String get orderLastUpdated => 'وروستی تازه';

  @override
  String get orderLastAdded => 'وروستی اضافه شوی';

  @override
  String get never => 'هېڅکله';

  @override
  String get always => 'تل';

  @override
  String get scorePoint100 => '۱۰۰ نمرې';

  @override
  String get scorePoint10Decimal => '۱۰ نمرې اعشاري';

  @override
  String get scorePoint10 => '۱۰ نمرې';

  @override
  String get scorePoint5 => '۵ ستوري';

  @override
  String get scorePoint3 => '۳ نمرې مسکا';

  @override
  String hoursCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعته',
      one: '۱ ساعت',
    );
    return '$_temp0';
  }

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ورځې',
      one: '۱ ورځ',
    );
    return '$_temp0';
  }

  @override
  String weeksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اونۍ',
      one: '۱ اونۍ',
    );
    return '$_temp0';
  }

  @override
  String get resumeTitle => 'بیا پیل';

  @override
  String get resumeSourceMissing =>
      'د بیا پیلولو لپاره د دې سرلیک سرچینه نصب کړه';

  @override
  String get resumeRemove => 'له بیا پیل څخه لرې کړه';

  @override
  String resumeAt(String time) {
    return '$time پاتې';
  }

  @override
  String resumePage(int page, int total) {
    return '$total څخه $page پاڼه';
  }

  @override
  String get continueWatching => 'کتل دوام ورکړه';

  @override
  String splitSection(String section, String kind) {
    return '$section · $kind';
  }

  @override
  String get continueReading => 'لوستل دوام ورکړه';

  @override
  String get favouriteAnimeSection => 'خوښ انیمې';

  @override
  String get favouriteMangaSection => 'خوښه مانګا';

  @override
  String get plannedAnime => 'پلان شوې انیمې';

  @override
  String get plannedManga => 'پلان شوې مانګا';

  @override
  String get completedAnime => 'بشپړې انیمې';

  @override
  String get completedManga => 'بشپړه مانګا';

  @override
  String get hiddenMedia => 'پټ میډیا';

  @override
  String get recentUpdates => 'وروستي تازه معلومات';

  @override
  String get trendingNow => 'اوس په ټرینډ کې';

  @override
  String get popularThisSeason => 'پدې فصل کې مشهور';

  @override
  String get trendingMovies => 'په ټرینډ کې فلمونه';

  @override
  String get topRatedSeries => 'تر ټولو لوړ درجه شوي سریالونه';

  @override
  String get mostFavouriteSeries => 'تر ټولو خوښ شوي سریالونه';

  @override
  String get popularAnime => 'مشهوره انیمې';

  @override
  String get trendingManhwa => 'په ټرینډ کې Manhwa';

  @override
  String get trendingNovels => 'په ټرینډ کې ناولونه';

  @override
  String get topRatedManga => 'تر ټولو لوړ درجه شوې مانګا';

  @override
  String get mostFavouriteManga => 'تر ټولو خوښه مانګا';

  @override
  String get popularManga => 'مشهوره مانګا';

  @override
  String get topMovies => 'غوره فلمونه';

  @override
  String get topOna => 'غوره ONA';

  @override
  String get topOva => 'غوره OVA';

  @override
  String get mostPopular => 'تر ټولو مشهور';

  @override
  String get mostFavourite => 'تر ټولو خوښ';

  @override
  String get upcoming => 'راتلونکي';

  @override
  String get topManga => 'غوره مانګا';

  @override
  String get topManhwa => 'غوره Manhwa';

  @override
  String get topManhua => 'غوره Manhua';

  @override
  String get topNovels => 'غوره ناولونه';

  @override
  String get topOneShots => 'غوره یو‌ځلي (one-shot)';

  @override
  String get trendingMoviesToday => 'نن په ټرینډ کې فلمونه';

  @override
  String get trendingShowsToday => 'نن په ټرینډ کې شوګانې';

  @override
  String get trendingMoviesWeek => 'پدې اونۍ کې په ټرینډ کې فلمونه';

  @override
  String get trendingShowsWeek => 'پدې اونۍ کې په ټرینډ کې شوګانې';

  @override
  String get mostWatchedMoviesMonth =>
      'پدې میاشت کې تر ټولو ډیر کتل شوي فلمونه';

  @override
  String get mostWatchedShowsMonth => 'پدې میاشت کې تر ټولو ډیر کتل شوې شوګانې';

  @override
  String get trendingThisWeek => 'پدې اونۍ کې په ټرینډ کې';

  @override
  String get mostWatchedThisMonth => 'پدې میاشت کې تر ټولو ډیر کتل شوي';

  @override
  String get repoLinksAdded => 'د ذخیرې لینکونه په بریالیتوب اضافه شول!';

  @override
  String repoLinkConfirm(String url) {
    return 'دا ذخیره اضافه کړئ؟\n\n$url\n\nیوازې د هغو سرچینو څخه ذخیره اضافه کړئ چې تاسو یې باور لرئ.';
  }

  @override
  String get errorGettingAnilistData =>
      'له AniList څخه د معلوماتو په اخیستلو کې تېروتنه.';

  @override
  String get navInfo => 'معلومات';

  @override
  String get navComments => 'نظرونه';

  @override
  String get playerNotAvailable => 'پلیر لا شته نه دی';

  @override
  String deepLinkInitialError(String error) {
    return 'د لومړني ژور لینک په اخیستلو کې تېروتنه: $error';
  }

  @override
  String deepLinkOpenError(String error) {
    return 'د لینک په پرانیستلو کې تېروتنه: $error';
  }

  @override
  String linkCantBeOpened(String link) {
    return 'دا لینک نه پرانیستل کېږي: $link';
  }

  @override
  String linkOpenError(String error) {
    return 'د لینک په پرانیستلو کې تېروتنه: $error';
  }

  @override
  String get progress => 'پرمختګ';

  @override
  String get notes => 'یادښتونه';

  @override
  String serviceNotFound(String id) {
    return 'خدمت \"$id\" ونه موندل شو';
  }

  @override
  String get glassEffectEnabled => 'د شیشې اغېز چالان شو';

  @override
  String get glassEffectDisabled => 'د شیشې اغېز بند شو';

  @override
  String get materialYouEnabled => 'Material You چالان شو';

  @override
  String get materialYouDisabled => 'Material You بند شو';

  @override
  String get darkModeEnabled => 'تیاره حالت چالان شو';

  @override
  String get darkModeDisabled => 'تیاره حالت بند شو';

  @override
  String get animeList => 'د انیمې لیست';

  @override
  String get mangaList => 'د مانګا لیست';

  @override
  String ownerAnimeList(String owner) {
    return 'د $owner د انیمې لیست';
  }

  @override
  String ownerMangaList(String owner) {
    return 'د $owner د مانګا لیست';
  }

  @override
  String get loadingList => 'لیست پورته کېږي';

  @override
  String get earlier => 'پخوا';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ورځې مخکې',
      one: '۱ ورځ مخکې',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعته مخکې',
      one: '۱ ساعت مخکې',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقیقې مخکې',
      one: '۱ دقیقه مخکې',
    );
    return '$_temp0';
  }

  @override
  String minutesAgoShort(int count) {
    return '$count دقیقې مخکې';
  }

  @override
  String hoursAgoShort(int count) {
    return '$count ساعته مخکې';
  }

  @override
  String daysAgoShort(int count) {
    return '$count ورځې مخکې';
  }

  @override
  String weeksAgoShort(int count) {
    return '$count اونۍ مخکې';
  }

  @override
  String get couldntLoadSource => 'دا سرچینه پورته نه شوه';

  @override
  String get followers => 'تعقیبوونکي';

  @override
  String couldntLoadTitle(String title) {
    return '$title پورته نه شو';
  }

  @override
  String userTitle(String name, String title) {
    return '$name · $title';
  }

  @override
  String get couldntLoadProfile => 'دا پروفایل پورته نه شو';

  @override
  String get profile => 'پروفایل';

  @override
  String get feed => 'فیډ';

  @override
  String get stats => 'احصایې';

  @override
  String get received => 'ترلاسه شوي';

  @override
  String get sent => 'لیږل شوي';

  @override
  String get global => 'نړیوال';

  @override
  String get couldntLoadPage => 'دا پاڼه پورته نه شوه';

  @override
  String get couldntLoadAllDetails => 'ټول جزیات پورته نه شول';

  @override
  String get series => 'سریالونه';

  @override
  String get studios => 'سټوډیوګانې';

  @override
  String get users => 'کاروونکي';

  @override
  String repositoriesTitle(String type) {
    return '$type ذخیرې';
  }

  @override
  String get repositoryUrl => 'د ذخیرې URL';

  @override
  String get downloadingRepository => 'ذخیره ډاونلوډ کېږي…';

  @override
  String get noRepositories => 'هېڅ ذخیره نه ده اضافه شوې';

  @override
  String repoExtensionsCount(String count) {
    return '$count اکستنشنونه';
  }

  @override
  String get searchExtensions => 'اکستنشنونه ولټوه...';

  @override
  String deletePluginTitle(String name) {
    return '$name ړنګ کړې؟';
  }

  @override
  String get deletePluginMessage => 'ایا ډاډه یې چې دا پلګین ړنګ کړې؟';

  @override
  String pluginDeleted(String name) {
    return '$name ړنګ شو';
  }

  @override
  String pluginNotInRepo(String name) {
    return '$name په ټاکل شوې ذخیره کې شته نه دی';
  }

  @override
  String get pluginFetchFailed => 'د پلګین معلومات ونه اخیستل شول';

  @override
  String installPluginTitle(String name) {
    return '$name نصب کړه';
  }

  @override
  String get installedState => 'نصب شوی';

  @override
  String updatePluginTitle(String name) {
    return 'تازه کول $name';
  }

  @override
  String get errorLabel => 'تېروتنه:';

  @override
  String get stackTraceDetails => 'جزیات (Stack Trace)';

  @override
  String get shareLogFile => 'د لاګ فایل شریک کړه';

  @override
  String get copyLogs => 'لاګونه کاپي کړه';

  @override
  String noListToEdit(String service) {
    return '$service د سمولو لپاره لیست نلري';
  }

  @override
  String get couldNotReadFile => 'دا فایل ونه لوستل شو';

  @override
  String importedSummary(int anime, int manga) {
    return '$anime انیمې او $manga مانګا وارد شول';
  }

  @override
  String alreadyThere(int count) {
    return ' · $count مخکې شته';
  }

  @override
  String get airingNow => 'اوس خپرېږي';

  @override
  String get topRatedMovies => 'تر ټولو لوړ درجه شوي فلمونه';

  @override
  String get koreanDramas => 'کوریایي ډرامې';

  @override
  String get chineseDramas => 'چینايي ډرامې';

  @override
  String get japaneseDramas => 'جاپاني ډرامې';

  @override
  String get thaiDramas => 'تایلنډي ډرامې';

  @override
  String get turkishDramas => 'ترکي ډرامې';

  @override
  String get miniSeries => 'لنډ سریالونه';

  @override
  String get topRatedShows => 'تر ټولو لوړ درجه شوې شوګانې';

  @override
  String get recommendedSection => 'وړاندیز شوي';

  @override
  String get syncRow => 'لیستونه همغږی کړه';

  @override
  String get syncRowDesc => 'د یو خدمت لیست ستا نورو حسابونو ته نقل کړه';

  @override
  String get syncTitle => 'همغږی کول';

  @override
  String get syncMainService => 'اصلي خدمت';

  @override
  String get syncMainServiceDesc =>
      'د هغه لیست اصل دی؛ هر بل ننوتی خدمت د هغه سره برابرېږي';

  @override
  String get syncAuto => 'اتوماتیک همغږی';

  @override
  String get syncAutoDesc =>
      'کله چې اپ پرانیستل کېږي او هر ۳۰ دقیقې وروسته په شاليد کې راوله او همغږی کړه';

  @override
  String get syncAddMissing => 'ورک ننوتنې اضافه کړه';

  @override
  String get syncAddMissingDesc => 'هغه ننوتنې هم اضافه کړه چې بل خدمت لا نلري';

  @override
  String get syncDelete => 'هغه څه حذف کړئ چې اصلي خدمت نلري';

  @override
  String get syncDeleteDesc =>
      'د نورو خدماتو څخه ننوتنې لرې کړئ چې په اصلي لیست کې ندي. یوازې هغه ننوتل چې د سرلیک سره سمون لري لرې شوي، نو د سمکل فلمونو او لړۍ په څیر شیان پاتې دي';

  @override
  String get syncDeleteTitle => 'ننوتل حذف کړئ؟';

  @override
  String syncDeleteConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ننوتل',
      one: '1 ننوتل',
    );
    return '$_temp0 کوم چې ستاسو په اصلي لیست کې ندي د نورو خدماتو څخه به حذف شي. دا نشي رد کیدی.';
  }

  @override
  String get syncDeleteAction => 'ړنګول';

  @override
  String get syncToDelete => 'د حذف کولو لپاره';

  @override
  String get syncDeletedNote => 'ړنګ به شي';

  @override
  String get syncOnlyForward => 'نور پرمختګ وساته';

  @override
  String get syncOnlyForwardDesc => 'د هغه خدمت پرمختګ مه کموه چې مخکې دی';

  @override
  String get animePlanetWontWatch => 'نه ګوري';

  @override
  String get animePlanetWontRead => 'نه لوستل کیږي';

  @override
  String get animePlanetNewList => 'د نوي لیست نوم';

  @override
  String get syncPrivate => 'شخصي ننوتل';

  @override
  String get syncPrivateDesc =>
      'د ننوتلو سره څه وکړئ چې تاسو شخصي وساتئ. د شخصي اختیار سره یو خدمت دوی شخصي کوي؛ نور به یې په عامه توګه ښکاره کړي';

  @override
  String get syncPrivateModeAsk => 'پوښتنه وکړئ';

  @override
  String get syncPrivateModeSync => 'دوی همغږي کړئ';

  @override
  String get syncPrivateModeSkip => 'دوی پریږدئ';

  @override
  String get syncPrivateTitle => 'شخصي ننوتل';

  @override
  String syncPrivateAsk(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ننوتل شخصي دي',
      one: '1 داخله شخصي ده',
    );
    return '$_temp0. د شخصي اختیار سره خدمتونه (AniList, Kitsu, MangaBaka) به دوی د شخصي په توګه ترلاسه کړي؛ نور خدمتونه هیڅ شخصي اختیار نلري او په عامه توګه به یې وښیې. دوی همغږي کړئ؟ ستاسو ځواب په یاد دی؛ دا د Sync اختیارونو لاندې بدل کړئ.';
  }

  @override
  String get syncPrivateInclude => 'دوی همغږي کړئ';

  @override
  String get syncPrivateSkip => 'دوی پریږدئ';

  @override
  String get syncFetch => 'راوله';

  @override
  String get syncFetchAgain => 'بیا راوله';

  @override
  String get syncAll => 'ټول همغږی کړه';

  @override
  String get syncStop => 'ودروه';

  @override
  String get syncResume => 'بیا پیل';

  @override
  String get syncNothingToSync => 'دا خدمت د دې ډول لپاره نه شي همغږی کېدای';

  @override
  String get syncNoTargets => 'د همغږی کولو لپاره په بل خدمت کې ننوځه';

  @override
  String get syncLoadingMap => 'د ID نقشه پورته کېږي';

  @override
  String get syncComparing => 'لیستونه پرتله کېږي';

  @override
  String get syncIntro =>
      'یو اصلي خدمت وټاکه او راوله ټک کړه. هر خدمت یو ځل ستا د لیست لپاره پوښتل کېږي، بیا له اصلي سره پرتله کېږي.';

  @override
  String get syncStateSynced => 'همغږی شو';

  @override
  String get syncStateOutdated => 'همغږی نه دی';

  @override
  String get syncStateMissing => 'په لیست کې نشته';

  @override
  String get syncStateUnmapped => 'برابري نشته';

  @override
  String syncPaused(String time) {
    return 'د سرعت حد ته انتظار، په $time کې بیا پیلېږي';
  }

  @override
  String syncOnlyIn(int count, String name) {
    return '$count یوازې په $name کې، لاس نه لګول شوی';
  }

  @override
  String syncProgressOf(int done, int total) {
    return 'له $total څخه $done';
  }

  @override
  String get syncNothingHere => 'د ښودلو لپاره هېڅ نشته';

  @override
  String syncLimits(int used, int max, String window) {
    return 'پدې $window کې له $max څخه $used غوښتنې کارول شوې';
  }

  @override
  String get syncMinute => 'دقیقه';

  @override
  String get syncDay => 'ورځ';

  @override
  String get syncNotInList => 'لا په لیست کې نشته';

  @override
  String get syncCleared => 'پلان پاک شو';

  @override
  String get syncClear => 'پاک کړه';

  @override
  String get syncOptions => 'غوراوي';

  @override
  String get syncShared => 'خپله ننوتنه له بل توکي سره شریکوي';

  @override
  String syncNotFound(String service) {
    return 'په $service کې ونه موندل شو';
  }

  @override
  String syncService(String service, int count) {
    return '$service همغږی کړه ($count)';
  }

  @override
  String get syncOnEdit => 'بدلونونه سمدلاسه همغږی کړه';

  @override
  String get syncOnEditDesc =>
      'هر پرمختګ تازه معلومات او د لیست سمونه سمدلاسه ستا نورو ننوتو خدمتونو ته ولیږه';

  @override
  String syncRemoved(String services) {
    return 'له $services څخه لرې شوی';
  }

  @override
  String syncPushed(String services) {
    return 'له $services سره همغږی شو';
  }

  @override
  String syncPushFailed(String service, String error) {
    return '$service: $error';
  }

  @override
  String get syncRateLimited => 'سرعت محدود شو، یو څه وروسته بیا هڅه وکړه';

  @override
  String get syncAhead => 'هر یو چې مخکې وي';

  @override
  String get syncAheadDesc =>
      'دوه‌اړخیز: د هر سرلیک لپاره هغه ننوتنه ګټي چې تر ټولو مخکې وي او ستا نورو ټولو خدمتونو ته کاپي کېږي';

  @override
  String syncAheadFrom(String service) {
    return 'له $service څخه';
  }

  @override
  String get syncConfirm => 'مخکې له همغږي کولو وګوره';

  @override
  String get syncConfirmDesc =>
      'وښیه چې ټول همغږی کړه به څه بدل کړي او څو غوښتنو ته اړتیا ده';

  @override
  String get syncPreviewTitle => 'د همغږي کولو لپاره چمتو';

  @override
  String syncPreviewLine(int updates, int adds) {
    return '$updates تازه کېدنې، $adds د اضافه کولو لپاره';
  }

  @override
  String syncPreviewRequests(int count) {
    return 'شاوخوا $count غوښتنې';
  }

  @override
  String syncPreviewLookups(int count) {
    return '$count ID لومړی لټون ته اړتیا لري';
  }

  @override
  String get syncPreviewNothing => 'د بدلولو لپاره هېڅ نشته';

  @override
  String get syncStart => 'پیل';

  @override
  String get syncRetry => 'بیا هڅه';

  @override
  String get syncSkip => 'دا توکی پرېږده';

  @override
  String get syncInclude => 'دا توکی بیا شامل کړه';

  @override
  String get syncSkippedLabel => 'پرېښودل شو';

  @override
  String get syncChanges => 'توپیرونه';

  @override
  String get syncChangeStatus => 'حالت';

  @override
  String get syncChangeProgress => 'پرمختګ';

  @override
  String get syncChangeScore => 'نمره';

  @override
  String get syncChangeDates => 'نېټې';

  @override
  String get syncChangeRepeat => 'د بیا کتلو شمېر';

  @override
  String get syncFailedReason => 'ولې ناکام شو';

  @override
  String get syncSkippedHint =>
      'پرېښودل شوي توکي لاس نه لګول کېږي، حتی بیا راوړلو وروسته';

  @override
  String get commentsRules => 'د نظر ورکولو قوانین';

  @override
  String get commentsRulesBody =>
      'هر قانون ماتول = ته ووتې\n\n1. نژاد پرستي، تبعیض یا د کرکې خبرې نه\n2. سپام یا ځان‌ستاینه نه\n3. په بشپړه توګه د NSFW منځپانګه نه\n4. یوازې انګلیسي، هېڅ استثنا نشته\n5. د بل چا نقلول، ځورول یا سپکاوی نه\n6. غیرقانوني منځپانګه یا د کوم فین‌ډم پر وړاندې سخت بې‌احترامي نه\n7. ذخیرې یا اکستنشنونه مه غواړه او مه یې شریکوه\n8. سپوئلر یوازې د سپوئلر ټګ او خبرداري سره\n9. د ماشومانو کرکټرونو په اړه جنسي یا ناوړه نظرونه نه\n10. که غلط وي، نه یې پوسټ کوه!';

  @override
  String get commentsRulesAccept => 'پوه شوم';

  @override
  String get commentsSortNewest => 'تر ټولو نوي';

  @override
  String get commentsSortOldest => 'تر ټولو زاړه';

  @override
  String get commentsSortHighest => 'تر ټولو لوړ درجه شوي';

  @override
  String get commentsSortLowest => 'تر ټولو ټیټ درجه شوي';

  @override
  String commentsEpisodeShort(int number) {
    return 'برخه $number';
  }

  @override
  String commentsChapterShort(int number) {
    return 'فصل $number';
  }

  @override
  String get commentsFilterEpisodeTitle => 'د برخې له مخې فلټر';

  @override
  String get commentsFilterChapterTitle => 'د فصل له مخې فلټر';

  @override
  String get commentsFilterTagTitle => 'د برخې یا فصل شمېره ولیکه';

  @override
  String get commentsFilterHint => 'شمېره';

  @override
  String get commentsFilterApply => 'فلټر';

  @override
  String get commentsFilterClear => 'ټول وښیه';

  @override
  String get commentsPlaceholder => 'یو نظر اضافه کړه…';

  @override
  String commentsReplyingTo(String name) {
    return '$name ته ځواب ورکول کېږي';
  }

  @override
  String get commentsSend => 'ولیږه';

  @override
  String get commentsTagButton => 'ټګ';

  @override
  String commentsTagTitle(String label) {
    return 'ټګ $label (اختیاري)';
  }

  @override
  String get commentsTagEpisode => 'برخه';

  @override
  String get commentsTagChapter => 'فصل';

  @override
  String commentsTagRange(int total) {
    return '1-$total';
  }

  @override
  String commentsTagNumber(String label) {
    return 'د $label شمېره';
  }

  @override
  String commentsTagTooHigh(int total) {
    return 'ټګ نشي کولای له ټولټال ($total) څخه واوړي';
  }

  @override
  String get commentsNoTag => 'ټګ نشته';

  @override
  String get commentsSpoiler => 'سپوئلر';

  @override
  String get commentsGif => 'GIF';

  @override
  String get commentsGifSearch => 'GIF ولټوه';

  @override
  String get commentsGifEmpty => 'هېڅ GIF ونه موندل شو';

  @override
  String get commentsEmptyText => 'نظر نشي کېدای خالي وي';

  @override
  String get commentsBannedYou => 'تا ته د نظر ورکولو بندیز دی';

  @override
  String get commentsEdited => 'نظر سم شو';

  @override
  String get commentsDeleted => 'نظر ړنګ شو';

  @override
  String get commentsDeletedPlaceholder => '[ړنګ شوی]';

  @override
  String get commentsReported => 'نظر راپور شو';

  @override
  String get commentsUserBanned => 'کارن بند شو';

  @override
  String get commentsReport => 'راپور';

  @override
  String get commentsReportAsk => 'دا نظر مدیرانو ته راپور کړې؟';

  @override
  String get commentsDelete => 'ړنګول';

  @override
  String get commentsDeleteAsk => 'دا نظر به د ټولو لپاره لرې شي.';

  @override
  String get commentsBan => 'بندیز';

  @override
  String get commentsBanAsk => 'دې کارن ته د نظر ورکولو بندیز ولګوې؟';

  @override
  String get commentsCopy => 'کاپي';

  @override
  String get commentsViewReply => '۱ ځواب وګوره';

  @override
  String commentsViewReplies(int count) {
    return '$count ځوابونه وګوره';
  }

  @override
  String get commentsHideReplies => 'ځوابونه پټ کړه';

  @override
  String get commentsLoadMore => 'نور نظرونه پورته کړه';

  @override
  String get commentsEmpty => 'تر اوسه نظر نشته. لومړی ته اوسه!';

  @override
  String get commentsEmptyFiltered => 'د دې فلټر لپاره نظر نشته';

  @override
  String get commentsSignIn =>
      'د نظرونو د لوستلو او لیکلو لپاره په AniList کې ننوځه';

  @override
  String get commentsSignInMessage =>
      'نظرونه د ټولو خدمتونو ترمنځ شریک دي او ستا د AniList حساب کاروي.';

  @override
  String get commentsUnavailable => 'د دې سرلیک لپاره نظرونه نشته';

  @override
  String get commentsUnavailableMessage =>
      'دا د AniList له یوې ننوتنې سره برابر نه شو.';

  @override
  String get commentsDisabled => 'نظرونه بند دي';

  @override
  String get commentsDisabledMessage =>
      'بیا یې کولای شې په تنظیماتو › عمومي کې چالان کړې.';

  @override
  String get commentsOffline => 'نظرونه پورته نه شول';

  @override
  String get commentsSingleTitle => 'یو نظر ښودل کېږي';

  @override
  String get commentsShowAll => 'ټول نظرونه وښیه';

  @override
  String get commentsSettingsHeader => 'نظرونه';

  @override
  String get commentsSettingEnabled => 'نظرونه';

  @override
  String get commentsSettingEnabledDesc =>
      'په سرلیکونو کې د نظرونو ټب وښیه او د AniList حساب سره د نظرونو سرور ته ننوځه';

  @override
  String get commentsSettingAlerts => 'د ځواب خبرتیاوې';

  @override
  String get commentsSettingAlertsDesc =>
      'کله چې څوک زما نظرونو ته ځواب ورکړي خبر مې کړه';

  @override
  String get commentsNoticeReplyTitle => 'نوی د نظر ځواب';

  @override
  String commentsNoticeReply(String name) {
    return '$name ستا نظر ته ځواب ورکړ';
  }

  @override
  String get commentsNoticeWarningTitle => 'تا خبرداری ترلاسه کړ';

  @override
  String get commentsNoticeWarning => 'په خپلو نظرونو کې ډیر محتاط اوسه';

  @override
  String get commentsNoticeUpdateTitle => 'د Dantotsu تازه معلومات';

  @override
  String get barcodeTitle => 'بارکوډ سکین کړه';

  @override
  String get barcodeTooltip => 'د بارکوډ له مخې مانګا یا ناول ومومه';

  @override
  String get barcodeIntro =>
      'کیمره د ټوکر شاته بارکوډ ته ونیسه، یا ISBN یې ولیکه.';

  @override
  String get barcodeIntroManual =>
      'هغه ISBN ولیکه چې د ټوکر شاته د بارکوډ پر سر چاپ شوی.';

  @override
  String get barcodeIsbnHint => 'ISBN';

  @override
  String get barcodeInvalid => 'دا سم ISBN نه دی';

  @override
  String barcodeNotFound(String isbn) {
    return 'د $isbn لپاره هېڅ کتاب ونه موندل شو';
  }

  @override
  String get barcodeCameraDenied =>
      'کیمره شته نه ده. د کیمرې لاسرسی ته اجازه ورکړه یا ISBN ولیکه.';

  @override
  String get themesTitle => 'پرانیستنې او پای‌ټکي';

  @override
  String get themesPlayVideo => 'ویډیو غږوه';

  @override
  String get themesPlayAudio => 'یوازې غږ غږوه';

  @override
  String get themesOpenSite => 'په AnimeThemes کې پرانیزه';

  @override
  String get themesCredit => 'د AnimeThemes تمونه';

  @override
  String get themesVersions => 'نسخې';

  @override
  String get sauceTitle => 'سرچینه ومومه';

  @override
  String get sauceIntro =>
      'د مانګا پاڼه یا هنري اثر پورته کړه، یا لینک یې پیسټ کړه، چې ومومې له کوم ځای دی.';

  @override
  String get sauceKeyTitle => 'د SauceNAO API کیلي';

  @override
  String get sauceKeyHint => 'اختیاري، ورځنی د لټون حد لوړوي';

  @override
  String get sauceKeyDesc => 'وړیا کیلي له saucenao.com/user.php ترلاسه کړه';

  @override
  String get sauceOpen => 'سرچینه پرانیزه';

  @override
  String get sauceCredit => 'د انځور لټون د SauceNAO له خوا';

  @override
  String get sauceEmpty => 'هېڅ برابري ونه موندل شوه';

  @override
  String get sauceTooltip => 'د مانګا پاڼې یا هنري اثر سرچینه ومومه';

  @override
  String get trendzTitle => 'د انیمې چارټونه';

  @override
  String get trendzAnime => 'انیمې';

  @override
  String get trendzFemale => 'ښځینه کرکټرونه';

  @override
  String get trendzMale => 'نارینه کرکټرونه';

  @override
  String get trendzCouple => 'جوړې';

  @override
  String get trendzOpening => 'Opening themes';

  @override
  String get trendzEnding => 'Ending themes';

  @override
  String get trendzCredit => 'د AniTrendz اوونیز چارټونه';

  @override
  String get trendzNew => 'نوی';

  @override
  String get trendzEmpty => 'چارټ خالي دی';

  @override
  String get shareCard => 'کارت شریک کړه';

  @override
  String get shareCardList => 'د لیست کارت شریک کړه';

  @override
  String get shareCardSaved => 'کارت خوندي شو';

  @override
  String get shareCardFailed => 'کارت جوړ نه شو';

  @override
  String get shareCardListEmpty =>
      'ستا په لیست کې تر اوسه د شریکولو لپاره هېڅ نشته';

  @override
  String get shareCardTop => 'زما غوره انتخابونه';

  @override
  String themesEpisodes(String eps) {
    return 'برخې $eps';
  }

  @override
  String sauceSimilarity(String percent) {
    return '$percent% برابري';
  }

  @override
  String trendzWeek(String week, String season) {
    return 'اونۍ $week · $season';
  }

  @override
  String trendzVotes(String count) {
    return '$count رایې';
  }

  @override
  String trendzPeak(String rank) {
    return 'اوج #$rank';
  }

  @override
  String trendzWeeks(String count) {
    return 'په لسو غوره کې $count اونۍ';
  }

  @override
  String get imageSearchTitle => 'د انځور له مخې لټون';

  @override
  String get imageSearchTooltip => 'د سکرین‌شاټ له مخې انیمې ومومه';

  @override
  String get imageSearchIntro =>
      'یو سکرین‌شاټ وټاکه یا د انځور لینک پیسټ کړه او trace.moe به برخه او هغه شېبه ومومي چې له کوم ځای ده.';

  @override
  String get imageSearchPick => 'انځور وټاکه';

  @override
  String get imageSearchLinkHint => 'د انځور لینک پیسټ کړه';

  @override
  String get imageSearchGo => 'لټون';

  @override
  String get imageSearchEmpty => 'هېڅ برابري ونه موندل شوه';

  @override
  String get imageSearchAdult => '18+';

  @override
  String imageSearchEpisode(String number) {
    return 'برخه $number';
  }

  @override
  String imageSearchAt(String time) {
    return 'په $time کې';
  }

  @override
  String get imageSearchPreview => 'د کلیپ مخکتنه';

  @override
  String imageSearchSimilarity(int percent) {
    return '$percent% برابري';
  }

  @override
  String get imageSearchCredit => 'د trace.moe له خوا';

  @override
  String get imageSearchOpenFailed => 'دا سرلیک ونه پرانیستل شو';

  @override
  String get groups => 'ډلې';

  @override
  String get groupsYours => 'ستاسې ډلې';

  @override
  String get groupsPopular => 'مشهور';

  @override
  String get groupsNew => 'نوی';

  @override
  String get groupsFeatured => 'ځانګړی';

  @override
  String get groupsSearch => 'ډلې ولټوه';

  @override
  String get groupsAll => 'ټول';

  @override
  String get groupsEmpty => 'هېڅ ډله ونه موندل شوه';

  @override
  String get groupsEmptyYours => 'ته لا په هېڅ ډله کې نه یې ګډون کړی';

  @override
  String get groupsSignIn => 'د هغو ډلو د لیدلو لپاره چې ګډون دې پکې کړی ننوځه';

  @override
  String groupsMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غړي',
      one: '۱ غړی',
    );
    return '$_temp0';
  }

  @override
  String get groupsJoin => 'ګډون وکړه';

  @override
  String get groupsJoined => 'ګډون شوی';

  @override
  String get groupsLeave => 'ډله پرېږده';

  @override
  String get groupsLeaveAsk =>
      'ته به نور د دې ډلې پوسټونه په خپل فیډ کې و نه وینې.';

  @override
  String get groupsJoinFailed => 'پدې ډله کې ګډون نه شو، ښايي یوازې په بلنې وي';

  @override
  String get groupsLeaveFailed => 'دا ډله پرېښودل نه شوه';

  @override
  String get groupsPosts => 'پوسټونه';

  @override
  String get groupsMembersTab => 'غړي';

  @override
  String get groupsAbout => 'په اړه';

  @override
  String get groupsRules => 'قوانین';

  @override
  String get groupsPrivacyOpen => 'پرانیستې';

  @override
  String get groupsPrivacyRestricted => 'محدودې';

  @override
  String get groupsPrivacyClosed => 'تړلې';

  @override
  String get groupsAdult => '18+';

  @override
  String get groupsRoleAdmin => 'مدیر';

  @override
  String get groupsRoleMod => 'مډ';

  @override
  String get groupsCouldntLoad => 'دا ډله پورته نه شوه';

  @override
  String get groupsNewPost => 'په ډله کې پوسټ کړه';

  @override
  String get groupsPostHint => 'له ډلې سره یو څه شریک کړه';

  @override
  String get groupsOpenInBrowser => 'په براوزر کې پرانیزه';

  @override
  String get groupsCategory => 'کټګوري';

  @override
  String get groupsLanguage => 'ژبه';

  @override
  String get groupsCreated => 'جوړ شو';

  @override
  String groupsLeaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشران',
      one: '۱ مشر',
    );
    return '$_temp0';
  }

  @override
  String get groupsPrivacy => 'محرمیت';

  @override
  String get notificationsAll => 'ټول';

  @override
  String get notificationsAiring => 'خپرېدنه';

  @override
  String get notificationsMedia => 'نوي سرلیکونه';

  @override
  String get notificationsReplies => 'ځوابونه';

  @override
  String get notificationsMentions => 'یادونې';

  @override
  String get notificationsMessages => 'پیغامونه';

  @override
  String get notificationsLikes => 'خوښې';

  @override
  String get notificationsFollows => 'تعقیبوونکي';

  @override
  String get notificationsNoServices => 'هېڅ ننوتی خدمت خبرتیاوې نلري';

  @override
  String get notificationsNoServicesMessage =>
      'په هغه خدمت کې ننوځه چې خبرتیاوې لیږي او دلته به ښکاره شي.';

  @override
  String get notificationsEmptyKind => 'پدې کټګورۍ کې تر اوسه هېڅ نشته';

  @override
  String get notificationsCommentsEmpty => 'د نظرونو خبرتیاوې نشته';

  @override
  String get notificationsCommentsEmptyMessage =>
      'ستاسې نظرونو ته ځوابونه او د Dantotsu اعلانونه دلته ښکاري.';

  @override
  String get notificationsSettings => 'د خبرتیا تنظیمات';

  @override
  String get notificationsPollTitle => 'نوې خبرتیاوې وګوره';

  @override
  String notificationsPollDesc(int minutes) {
    return 'کله چې اپ پرانیستی وي هر $minutes دقیقې وروسته';
  }

  @override
  String get notificationsNotifyAbout => 'ما ته د دې په اړه خبر راکړه';

  @override
  String get notificationsCommentsHeader => 'د نظرونو خبرتیاوې';

  @override
  String systemNotificationsDescFor(String service) {
    return 'کله چې اپ روان وي د هرې نالوستې $service خبرتیا لپاره د سیستم خبرتیا وښیه.';
  }

  @override
  String get notificationsTestSent => 'ازمایښتي خبرتیا ولېږل شوه';

  @override
  String get notificationsTestDenied =>
      'د Dartotsu لپاره خبرتیاوې اجازه شوې نه دي. د سیستم په تنظیماتو کې یې چالان کړه.';

  @override
  String get notificationsTestHint =>
      'د ازمایښتي خبرتیا د لیږلو لپاره اوږد وساته';

  @override
  String get notificationsTestSample => 'دا یوه ازمایښتي خبرتیا ده';

  @override
  String commentsNoticeReplyIn(String name, String media) {
    return '$name په $media کې ستا نظر ته ځواب ورکړ';
  }

  @override
  String get imageSearchNotLink => 'دا لینک ته نه ورته کېږي';

  @override
  String get imageSearchQuota => 'د لټون کوټه تېره شوه';

  @override
  String get imageSearchBusy => 'ډیرې غوښتنې، یو څه وروسته بیا هڅه وکړه';

  @override
  String imageSearchFailed(int code) {
    return 'لټون ناکام شو ($code)';
  }

  @override
  String notificationsNewCount(int count) {
    return '$count نوې خبرتیاوې';
  }

  @override
  String get reactionsTitle => 'غبرګونونه';

  @override
  String get reactionsNeedEntry =>
      'مخکې له غبرګون څخه دا سرلیک خپل لیست ته اضافه کړه';

  @override
  String get reactionsAdd => 'یو غبرګون اضافه کړه';

  @override
  String get reactionsHint => 'ته څه فکر کوې؟ (لنډ او پرته له سپوئلر)';

  @override
  String get reactionsPost => 'پوسټ';

  @override
  String get reactionsFailed => 'غبرګون تازه نه شو';

  @override
  String get settingsWatch => 'وګوره او ولوله';

  @override
  String get settingsWatchDesc =>
      'د برخو لیستونه، د سرچینې برابرول او د برخو جزیات';

  @override
  String get watchSettingsLayout => 'د برخو لیست';

  @override
  String get watchSettingsSources => 'سرچینې';

  @override
  String get watchSettingsMetadata => 'د برخې جزیات';

  @override
  String get watchLayout => 'ترتیب';

  @override
  String get watchListView => 'لیست';

  @override
  String get watchGridView => 'جال';

  @override
  String get watchCompactView => 'فشرده';

  @override
  String get watchDefaultLayoutDesc =>
      'برخې او فصلونه څنګه ترتیب کېږي تر هغې چې د یو سرلیک لپاره یې بدل کړې';

  @override
  String get watchChunkSize => 'د سلسلې اندازه';

  @override
  String get watchChunkSizeDesc => 'هر د سلسلې ټب څو برخې یا فصلونه لري';

  @override
  String get watchShowDescription => 'توضیحات وښیه';

  @override
  String get watchShowDescriptionDesc =>
      'د لیست په ترتیب کې د هر سرلیک لاندې د برخې لنډیز وښیه';

  @override
  String get watchShowFiller => 'د filler برخې وښیه';

  @override
  String get watchShowFillerDesc =>
      'هغه برخې پټولو لپاره چې filler نښه شوې یې بند کړه';

  @override
  String get watchBlurUnwatched => 'د سپوئلر کوچني انځورونه پټ کړه';

  @override
  String get watchBlurUnwatchedDesc =>
      'د هغو برخو کوچنی انځور تیاره کړه چې لا دې نه دي لیدلې';

  @override
  String get watchResumeShelf => 'د بیا پیل شیلف';

  @override
  String get watchResumeShelfDesc => 'په کور کې د بیا پیل قطار وښیه';

  @override
  String get watchMarkOnLongPress => 'اوږد ټچ پرمختګ نښه کوي';

  @override
  String get watchMarkOnLongPressDesc =>
      'یوه برخه یا فصل ته اوږد ټچ ورکړه چې کتل شوی یا نه کتل شوی نښه شي';

  @override
  String get watchMatching => 'د سرچینې برابرول';

  @override
  String get watchMatchingDesc =>
      'نږدې غوره د لټون پایله اخلي. یوازې دقیقه برابري یوازې نږدې ورته سرلیک مني او پاتې ستا د ټاکلو لپاره پرېږدي.';

  @override
  String get watchMatchClosest => 'نږدې برابري';

  @override
  String get watchMatchExact => 'یوازې دقیقه برابري';

  @override
  String get watchMetadataDesc =>
      'د برخو سرلیکونه، لنډیزونه، کوچني انځورونه، د خپرېدو نېټې او filler نښې له کومه راځي. د لومړیتوب ټاکلو لپاره یې راکش کړه؛ لومړۍ سرچینه چې ارزښت لري ګټي.';

  @override
  String get watchMetaAniZipDesc =>
      'د برخو سرلیکونه، لنډیزونه، سټیلونه او د خپرېدو نېټې';

  @override
  String get watchMetaKitsuDesc => 'د برخو سرلیکونه، توضیحات او کوچني انځورونه';

  @override
  String get watchMetaSimklDesc =>
      'د برخو سرلیکونه، توضیحات، سټیلونه او د خپرېدو نېټې';

  @override
  String get watchMetaAniListDesc =>
      'د سټرېمینګ د برخو سرلیکونه، کوچني انځورونه او د خپرېدو مهال ویش';

  @override
  String get watchMetaTenraiDesc =>
      'د MyAnimeList د برخو سرلیکونه، د خپرېدو نېټې، filler او recap نښې د Tenrai له لارې';

  @override
  String get watchClearMetadata => 'د برخې جزیات تازه کړه';

  @override
  String get watchClearMetadataDesc =>
      'ساتل شوي د برخې جزیات هېر کړه چې بیا راوړل شي';

  @override
  String get watchMetadataCleared => 'د برخې جزیات به بیا راوړل شي';

  @override
  String watchEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count برخې',
      one: '۱ برخه',
    );
    return '$_temp0';
  }

  @override
  String watchChapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فصلونه',
      one: '۱ فصل',
    );
    return '$_temp0';
  }

  @override
  String watchEpisodeNumber(String number) {
    return 'برخه $number';
  }

  @override
  String watchChapterNumber(String number) {
    return 'فصل $number';
  }

  @override
  String get watchSearching => 'لټول کېږي…';

  @override
  String watchSearchingFor(String term) {
    return 'لټول کېږي: $term';
  }

  @override
  String watchSelected(String title) {
    return 'ټاکل شوی: $title';
  }

  @override
  String watchFound(String title) {
    return 'موندل شوی: $title';
  }

  @override
  String get watchNothingFound => 'پدې سرچینه کې هېڅ ونه موندل شو';

  @override
  String get watchSearchFailed => 'د سرچینې لټون ناکام شو';

  @override
  String get watchLoadFailed => 'لیست پورته نه شو';

  @override
  String get watchSignInToTrack => 'د خپل پرمختګ د تعقیب لپاره ننوځه';

  @override
  String watchInstallSource(String action) {
    return 'د $action د پیل لپاره یو اکستنشن نصب کړه';
  }

  @override
  String get watchSourceMissing => 'دا سرچینه نصب شوې نه ده';

  @override
  String get watchWrongTitle => 'ناسم سرلیک؟';

  @override
  String get watchSearchAgain => 'بیا ولټوه';

  @override
  String watchSearchSource(String source) {
    return 'په $source کې لټون';
  }

  @override
  String get watchSource => 'سرچینه';

  @override
  String get sourceTags => 'ټګونه';

  @override
  String get sourceTagsHint =>
      'په نښه کړئ چې دا سرچینه د څه لپاره ده. یو سرلیک هغه سرچینې لیست کوي چې لومړی یې د دې لپاره ټګ شوي، بیا غیر نښه شوي. 18+ سرچینې یوازې د بالغ سرلیکونو لپاره ښیې.';

  @override
  String get sourceTagAnime => 'انیم';

  @override
  String get sourceTagMovies => 'فلمونه او لړۍ';

  @override
  String get sourceTagAdult => '18+';

  @override
  String get sourceHiddenByTags => 'د ټګونو په واسطه پټ شوی';

  @override
  String get watchOptions => 'غوراوي';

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
  String get watchReverse => 'ترتیب بدل کړه';

  @override
  String get watchScanlators => 'ډلې';

  @override
  String get watchResetOptions => 'دا غوراوي بیا تنظیم کړه';

  @override
  String get watchContinue => 'دوام ورکړه';

  @override
  String get watchStart => 'پیل';

  @override
  String get watchPlay => 'غږوه';

  @override
  String get watchRead => 'ولوله';

  @override
  String get watchMarkWatched => 'کتل شوی نښه کړه';

  @override
  String get watchMarkUnwatched => 'نه کتل شوی نښه کړه';

  @override
  String get watchMarkRead => 'لوستل شوی نښه کړه';

  @override
  String get watchMarkUnread => 'نه لوستل شوی نښه کړه';

  @override
  String get watchFiller => 'ډکونکی';

  @override
  String get watchRecap => 'Recap';

  @override
  String get watchNoEpisodes => 'هېڅ برخه ونه موندل شوه';

  @override
  String get watchNoChapters => 'هېڅ فصل ونه موندل شو';

  @override
  String get watchSourceTools => 'د سرچینې توکي';

  @override
  String get watchSourceSettings => 'د سرچینې تنظیمات';

  @override
  String get watchOpenWebView => 'په ویب لید کې پرانیزه';

  @override
  String get watchOpenWebViewDesc =>
      'د Cloudflare چک حل کړه یا ننوځه؛ کوکیز د سرچینې له غوښتنو سره شریک دي';

  @override
  String watchCookieCount(int count, String host) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'د $host لپاره $count کوکیز خوندي دي',
      one: 'د $host لپاره ۱ کوکي خوندي دی',
      zero: 'د $host لپاره هېڅ کوکیز خوندي نه دي',
    );
    return '$_temp0';
  }

  @override
  String watchClearanceActive(String time) {
    return 'د Cloudflare اجازه فعاله ده، $time';
  }

  @override
  String get watchClearanceMissing => 'د Cloudflare د اجازې کوکی نشته';

  @override
  String get watchClearanceSession => 'تر هغې پورې دوام کوي چې اپ بند شي';

  @override
  String get watchAgentShared =>
      'غوښتنې د ویب لید user agent کاروي، چې Cloudflare یې ګوري';

  @override
  String get watchAgentCustom =>
      'یو دودیز user agent ټاکل شوی، نو د ویب لید څخه د Cloudflare اجازه ښايي رد شي';

  @override
  String get watchTestConnection => 'اړیکه وازمایه';

  @override
  String get watchSolveChallenge => 'حل یې کړه';

  @override
  String watchProbeOk(int code) {
    return 'لاسرسی کېږي (HTTP $code)';
  }

  @override
  String get watchProbeChallenge => 'Cloudflare لا هم چک غواړي';

  @override
  String watchProbeBlocked(int code) {
    return 'د سایټ له خوا بند شوی (HTTP $code)';
  }

  @override
  String get watchProbeFailed => 'سایټ ته لاسرسی نه شو';

  @override
  String get watchClearCookies => 'د دې سایټ کوکیز پاک کړه';

  @override
  String get watchCookiesCleared => 'کوکیز پاک شول';

  @override
  String get watchFailTimeout => 'چک په خپل وخت پای ته نه دی رسیدلی';

  @override
  String get watchFailBlocked =>
      'سایټ دا وسیله بنده کړې (لاسرسی رد شوی). یو چک به مرسته ونکړي';

  @override
  String get watchFailTurnstile =>
      'دا چک یو نل ته اړتیا لري چې د شالید حل کوونکی نشي کولی';

  @override
  String get watchFailLoad => 'پاڼه پورته نه شوه. پیوستون او د سایټ پته وګورئ';

  @override
  String get watchFailRejected =>
      'سایټ هغه تایید رد کړ چې دا یې ورکړی. بیا هڅه وکړئ یا کوکیز پاک کړئ';

  @override
  String get watchFailDismissed => 'چک د پای ته رسیدو دمخه تړل شوی و';

  @override
  String get watchFailCooldown =>
      'تاسو یوه شیبه دمخه چک بند کړ. د بیا هڅه کولو لپاره یې حل کړئ فشار ورکړئ';

  @override
  String get watchFailQuiet => 'چک تاسو ته اړتیا لري، او ایپ پخپله کار کوي';

  @override
  String get watchFailWebView => 'د پس منظر ویب لید پیل نشو';

  @override
  String get watchFailUnavailable => 'د چیک د ښودلو لپاره هیڅ سکرین شتون نلري';

  @override
  String get watchStatusReady => 'چمتو';

  @override
  String get watchStatusChallenge => 'Cloudflare چیک ته اړتیا ده';

  @override
  String get watchStatusBlocked => 'د سایټ لخوا بند شوی';

  @override
  String get watchStatusOffline => 'سایټ ته نشي رسیدلی';

  @override
  String get watchStatusUntested => 'تر اوسه ازمویل شوی نه دی';

  @override
  String get watchStatusTesting => 'د پیوستون ازموینه…';

  @override
  String get watchStatusSolving => 'د Cloudflare چک پاس کول ...';

  @override
  String watchSolvedBackground(int seconds) {
    return 'Cloudflare چک په شاليد کې تېر شو ($seconds s)';
  }

  @override
  String get watchSolvedByUser => 'Cloudflare چک تېر شو';

  @override
  String watchClearanceIssued(String time) {
    return 'ګټلی $time';
  }

  @override
  String get watchClearanceStale =>
      'تصفیه د بل کارونکي اجنټ سره ترلاسه شوې ، نو دا نه لیږل کیږي. د نوي ترلاسه کولو لپاره پیوستون ازموئ';

  @override
  String get watchSectionSession => 'غونډه';

  @override
  String get watchSectionTools => 'وسیلې';

  @override
  String get watchMetaSource => 'د برخې جزیات له';

  @override
  String get watchMetaAuto => 'اتوماتیک';

  @override
  String get watchMetaOff => 'بند';

  @override
  String get playerSettingsTitle => 'د پلیر تنظیمات';

  @override
  String get playerSectionPlayback => 'غږول';

  @override
  String get playerSectionSkip => 'پرېښودل';

  @override
  String get playerSectionGestures => 'کنټرولونه';

  @override
  String get playerSectionSubtitles => 'فرعي سرلیکونه';

  @override
  String get playerSectionShaders => 'شیډرونه';

  @override
  String get playerSectionEngine => 'انجن';

  @override
  String get playerSectionMpv => 'mpv';

  @override
  String get playerSpeed => 'د غږولو چټکتیا';

  @override
  String get localSource => 'محلي فایلونه';

  @override
  String get localMissing => 'دا فایل یا فولډر نور ستاسو په محلي فولډر کې نشته';

  @override
  String get playerStickyStage => 'چپچپا ویډیو';

  @override
  String get playerStickyStageDesc =>
      'ویډیو په سر کې ثابت وساتئ پداسې حال کې چې تاسو لاندې قسطونه او تبصرې سکرول کوئ';

  @override
  String get playerCursedSpeed => 'اضافي چټکتیاوې';

  @override
  String get playerCursedSpeedDesc => 'لیست ته تر 10x پورې چټکتیاوې اضافه کړه';

  @override
  String get playerResize => 'د اندازې بدلولو حالت';

  @override
  String get playerFitFit => 'برابر';

  @override
  String get playerFitCover => 'پوښ';

  @override
  String get playerFitStretch => 'راکش';

  @override
  String get playerSkipDuration => 'د پرېښودلو تڼۍ اوږدوالی';

  @override
  String get playerSkipDurationDesc =>
      'هغه ثانیې چې د پرېښودلو تڼۍ له پرانیستنو او پای‌ټکو بهر ټوپ وهي';

  @override
  String get playerSeekDuration => 'دوه‌ځلی ټچ ټوپ';

  @override
  String get playerSeekDurationDesc =>
      'په دوه‌ځلي ټچ یا د غشي کیلي کې د ټوپ لپاره ثانیې';

  @override
  String get playerAutoPlay => 'بل په اتوماتیک ډول غږوه';

  @override
  String get playerAutoPlayDesc => 'کله چې دا برخه پای ته ورسیږي بله پیل کړه';

  @override
  String get playerResume => 'له هغه ځایه دوام ورکړه چې پرې ایښی دی';

  @override
  String get playerResumeDesc => 'یوه برخه د وروستي ځای څخه دوام ورکړه';

  @override
  String get playerAutoRotate => 'Rotate to fullscreen';

  @override
  String get playerAutoRotateDesc =>
      'Turning the phone sideways opens the fullscreen player. Off keeps the player page upright';

  @override
  String get playerOrientation => 'سمت';

  @override
  String get playerOrientationAuto => 'د وسیلې تعقیب';

  @override
  String get playerOrientationLandscape => 'افقي';

  @override
  String get playerOrientationPortrait => 'عمودي';

  @override
  String get playerAutoSkipOpening => 'پرانیستنې پرېږده';

  @override
  String get playerAutoSkipEnding => 'پای‌ټکي پرېږده';

  @override
  String get playerAutoSkipRecap => 'recap پرېږده';

  @override
  String get playerAutoSkipDesc =>
      'کله چې پیل شي سمدلاسه ورباندې ټوپ کړه، د AniSkip او سټرېم د وخت نښو په کارولو سره';

  @override
  String get playerDisableSkips => 'سکپس غیر فعال کړئ';

  @override
  String get playerDisableSkipsDesc =>
      'په پلیر کې هیڅ AniSkip یا سټریم ټایم سټیمپونه ، د څپرکي نښه یا سپارنې پریښودل نشته';

  @override
  String get playerSkipOnce => 'یوازې یو ځل پرېږده';

  @override
  String get playerSkipOnceDesc => 'که بیرته ورشې همدا برخه بیا مه پرېږده';

  @override
  String get playerAdjustBrightness => 'د روښنایی اشاره';

  @override
  String get playerAdjustBrightnessDesc =>
      'د سکرین پر ښي نیمایي پورته او ښکته سوایپ کړه';

  @override
  String get playerAdjustVolume => 'د غږ اشاره';

  @override
  String get playerAdjustVolumeDesc =>
      'د سکرین پر کيڼ نیمایي پورته او ښکته سوایپ کړه';

  @override
  String get playerHoldToSpeed => 'د چټکوالي لپاره وساته';

  @override
  String get playerHoldToSpeedDesc =>
      'ویډیو ته اوږد ټچ ورکړه چې چټک غږ شي، د چټکتیا د بدلولو لپاره څنګ ته راکش کړه';

  @override
  String get playerThumbless => 'ضخیمه د لټون پټۍ';

  @override
  String get playerThumblessDesc => 'ضخیمه پټۍ پرته له دستګیرې';

  @override
  String get playerShowSubtitles => 'فرعي سرلیکونه وښیه';

  @override
  String get playerShowSubtitlesDesc =>
      'د ټولو فرعي سرلیک ټراکونو د پټولو لپاره یې بند کړه';

  @override
  String get playerSubtitleLanguage => 'د فرعي سرلیک خوښه شوې ژبه';

  @override
  String get playerSubtitleSize => 'د فرعي سرلیک اندازه';

  @override
  String get playerSubtitleWeight => 'د فرعي سرلیک ضخامت';

  @override
  String get playerSubtitleBottom => 'د فرعي سرلیک ښکتنی ځای';

  @override
  String get playerSubtitleFont => 'د فرعي سرلیک فونټ';

  @override
  String get playerSubtitleColor => 'د فرعي سرلیک رنګ';

  @override
  String get playerSubtitleBackground => 'د فرعي سرلیک شاليد';

  @override
  String get playerSubtitleOutline => 'د فرعي سرلیک کرښه';

  @override
  String get playerSubtitleOutlineWidth => 'د فرعي سرلیک چوکاټ پراخوالی';

  @override
  String get playerSubtitlePreview => 'د فرعي سرلیک مخکتنه';

  @override
  String get playerSubtitlePreviewText => 'د فرعي سرلیک مخکتنه متن';

  @override
  String get playerLibass => 'libass وکاروه';

  @override
  String get playerLibassDesc =>
      'سټایل شوي .ass فرعي سرلیکونه رندر کړه. پورته اندازه، رنګ او فونټ بیا نه پلي کېږي';

  @override
  String get playerShaders => 'شیډرونه';

  @override
  String get playerShadersEnable => 'شیډرونه چالان کړه';

  @override
  String get playerShadersEnableDesc =>
      'انځور د GLSL شیډرونو لکه Anime4K سره لوړ کړه او پاک کړه';

  @override
  String get playerShadersOff => 'شیډرونه بند';

  @override
  String get playerShadersMissing => 'Anime4K نصب شوی نه دی';

  @override
  String get playerShadersMissingDesc =>
      'د جوړو شوو حالتونو د کارولو لپاره د Anime4K شیډر بسته (شاوخوا 0.8 MB) ډاونلوډ کړه.';

  @override
  String get playerShadersDownload => 'Anime4K ډاونلوډ کړه';

  @override
  String get playerPictureSave => 'دا چوکاټ خوندي کړئ';

  @override
  String get playerPictureOriginal => 'اصلي';

  @override
  String get playerPictureOriginalDesc =>
      'چوکاټ لکه څنګه چې ویډیو لري، پرته له سیوري یا رنګونو';

  @override
  String get playerPictureProcessed => 'د سیوري او رنګونو سره';

  @override
  String get playerPictureProcessedDesc => 'چوکاټ لکه څنګه چې تاسو یې اوس ګورئ';

  @override
  String get playerPictureSaved => 'چوکاټ خوندي شو';

  @override
  String get playerPictureSaveFailed => 'چوکاټ خوندي نه شو';

  @override
  String get playerShadersPreview => 'پدې چوکاټ مخکتنه';

  @override
  String get playerShadersUse => 'دا وکاروه';

  @override
  String get playerPicture => 'انځور';

  @override
  String get playerColors => 'رنګونه';

  @override
  String get playerColorDefault => 'ډیفالټ';

  @override
  String get playerColorVivid => 'ژوندی';

  @override
  String get playerColorPop => 'انیمې پاپ';

  @override
  String get playerColorSoft => 'نرم';

  @override
  String get playerColorCinematic => 'سینمایي';

  @override
  String get playerColorBright => 'روښانه';

  @override
  String get playerColorNight => 'شپه';

  @override
  String get playerColorMono => 'مونو';

  @override
  String get playerColorCustom => 'دودیز';

  @override
  String get playerColorBrightness => 'روښنایی';

  @override
  String get playerColorContrast => 'تضاد';

  @override
  String get playerColorSaturation => 'سنتړیشن';

  @override
  String get playerColorGamma => 'ګاما';

  @override
  String get playerColorHue => 'رنګ‌اړخ';

  @override
  String get playerColorReset => 'بیا تنظیم';

  @override
  String get playerColorAdjust => 'سمون';

  @override
  String get playerShadersOriginal => 'اصلي';

  @override
  String get playerShadersPreviewFailed => 'د مخکتنې لپاره چوکاټ ونه نیول شو';

  @override
  String get playerShadersSoftware =>
      'شیډرز هارډویر رینډرینګ ته اړتیا لري، او لوبغاړی د سافټویر رینډینګ کاروي. د پلیر تنظیماتو کې د سافټویر رینډرینګ بند کړئ.';

  @override
  String get playerSoftwareRender => 'د سافټویر وړاندې کول';

  @override
  String get playerSoftwareRenderDesc =>
      'یوازې د تور ویډیو لپاره. شیډرونه ورسره کار نه کوي. بل ځل پلي کیږي کله چې لوبغاړی خلاصیږي';

  @override
  String get playerShadersCustomFiles => 'ستا شیډرونه';

  @override
  String get playerShadersCustom => 'دودیز شیډرونه';

  @override
  String get playerShadersImport => '.glsl وارد کړه';

  @override
  String get playerShadersNone =>
      'خپل .glsl یا .hook فایلونه وارد کړه او ټیک یې کړه چې ځنځیر شي';

  @override
  String get playerShadersBadFile => 'یو .glsl یا .hook شیډر فایل وټاکه';

  @override
  String get playerDecoder => 'ډیکوډر';

  @override
  String get playerDecoderAuto => 'اتومات';

  @override
  String get playerDecoderAutoSafe => 'اتومات (خوندي)';

  @override
  String get playerDecoderSoftware => 'سافټویر';

  @override
  String get playerDecoderHardware => 'هارډویر';

  @override
  String get playerDecoderHardwarePlus => 'هارډویر+';

  @override
  String get playerVideoOutput => 'د ویډیو محصول';

  @override
  String get playerAudioChannels => 'د غږ چینلونه';

  @override
  String get playerBuffer => 'د بفر اندازه (MB)';

  @override
  String get playerBufferDesc =>
      'هغه حافظه چې پلیر یې د سټرېم د بفر لپاره کارولای شي';

  @override
  String get playerUseMpvConf => 'mpv.conf وکاروه';

  @override
  String get playerUseMpvConfDesc =>
      'کله چې غږول پیل شي ستا په mpv.conf کې غوراوي پلي کړه';

  @override
  String get playerMpvConf => 'mpv.conf';

  @override
  String get playerMpvConfEdit => 'د mpv تنظیمات سم کړه';

  @override
  String get playerMpvConfDesc =>
      'په هره کرښه یو غوراوی، لکه په عادي mpv.conf کې --hwdec=auto. د [قوسونو] پروفایلونه له پامه غورځول کېږي.';

  @override
  String get playerMpvConfSaved => 'mpv.conf خوندي شو';

  @override
  String get playerUseScripts => 'د mpv سکریپټونه وکاروه';

  @override
  String get playerUseScriptsDesc =>
      'پلګینونه د سکریپټونو له پوښۍ پورته کړه. د Lua یا JavaScript ملاتړ سره د libmpv جوړونې ته اړتیا لري';

  @override
  String get playerScripts => 'د mpv سکریپټونه';

  @override
  String get playerScriptsManage => 'پلګینونه اضافه کړه، لرې کړه او بدل کړه';

  @override
  String get playerScriptsAdd => 'سکریپټ اضافه کړه';

  @override
  String get playerScriptsDesc =>
      'دلته ایښودل شوي Lua، JavaScript او اصلي پلګینونه د غږولو د پیل په وخت پورته کېږي.';

  @override
  String get playerScriptsNone => 'تر اوسه سکریپټونه نشته';

  @override
  String get playerScriptsBadFile => 'یو .lua، .js یا اصلي پلګین فایل وټاکه';

  @override
  String get playerTuning => 'پرمختللی ویډیو ټیونینګ';

  @override
  String get playerTuningDesc =>
      'همغږي، کېش، اندازه‌بدلون او tone mapping لغوه کړه. ناسم ارزښتونه کولای شي غږول خراب کړي';

  @override
  String get playerVideoSync => 'ویډیو همغږي';

  @override
  String get playerInterpolation => 'د چوکاټ انټرپولیشن';

  @override
  String get playerInterpolationDesc =>
      'نرم حرکت، د display-resample همغږي ته اړتیا لري';

  @override
  String get playerPitch => 'د غږ د ټیټ‌والي سمون';

  @override
  String get playerPitchDesc => 'په نورو چټکتیاوو کې غږونه طبیعي وساته';

  @override
  String get playerCacheSeconds => 'کېش (ثانیې)';

  @override
  String get playerReadahead => 'مخکې لوستل (ثانیې)';

  @override
  String get playerThreads => 'د ډیکوډر تارونه';

  @override
  String get playerDeband => 'دیبند';

  @override
  String get playerDebandDesc => 'په ګرادیانټونو کې د رنګ بانډینګ کم کړه';

  @override
  String get playerDebandIterations => 'د Deband تکرارونه';

  @override
  String get playerDebandThreshold => 'د Deband حد';

  @override
  String get playerCorrectDownscaling => 'سم کوچنی کول';

  @override
  String get playerSigmoid => 'سیګموید لوړول';

  @override
  String get playerScale => 'لوړوونکی';

  @override
  String get playerCscale => 'کروما لوړوونکی';

  @override
  String get playerDscale => 'ټیټوونکی';

  @override
  String get playerToneMapping => 'د ټون نقشه کول';

  @override
  String get playerTargetPeak => 'هدفي اوج';

  @override
  String get playerOpenFiles => 'ویډیو فایلونه پرانیزه';

  @override
  String get playerOpenFilesDesc => 'له دې وسیلې فایلونه غږوه';

  @override
  String get playerOpenFolder => 'یوه پوښۍ پرانیزه';

  @override
  String get playerOpenFolderDesc =>
      'په پوښۍ کې ټولې ویډیوګانې د پلی‌لیست په توګه غږوه';

  @override
  String get playerNetworkStream => 'د شبکې سټرېم';

  @override
  String get playerNetworkStreamDesc => 'مستقیم ویډیو یا HLS لینک پرانیزه';

  @override
  String get playerStreamUrl => 'د سټرېم URL';

  @override
  String get playerStreamReferer => 'Referer (اختیاري)';

  @override
  String get playerTorrent => 'تورینټ';

  @override
  String get playerTorrentDesc => 'مګنیټ لینک یا .torrent فایل سټرېم کړه';

  @override
  String get playerMagnetLink => 'مګنیټ لینک یا د تورینټ URL';

  @override
  String get playerPickTorrent => 'یو .torrent فایل وټاکه';

  @override
  String get playerTorrentMissing =>
      'لومړی د تنظیماتو > اضافي توکو څخه د تورینټ اضافه نصب کړه';

  @override
  String get playerNoVideos => 'د غږولو وړ ویډیوګانې ونه موندل شوې';

  @override
  String get playerReset => 'د پلیر تنظیمات بیا تنظیم کړه';

  @override
  String get playerResetDesc => 'د پلیر هر غوراوی ډیفالټ ته ورګرځوه';

  @override
  String get playerResetConfirm => 'د پلیر ټول تنظیمات بیا تنظیم کړې؟';

  @override
  String get playerResetDone => 'د پلیر تنظیمات بیا تنظیم شول';

  @override
  String get playerQuality => 'کیفیت';

  @override
  String get streamGroupSub => 'فرعي';

  @override
  String get streamGroupHardSub => 'سخت فرعي';

  @override
  String get streamGroupSoftSub => 'نرم فرعي';

  @override
  String get streamGroupDub => 'ډوب';

  @override
  String get streamGroupRaw => 'خام';

  @override
  String get streamGroupOther => 'نور';

  @override
  String streamsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جریانونه',
      one: '1 جریان',
    );
    return '$_temp0';
  }

  @override
  String get playerStreams => 'سټرېمونه';

  @override
  String get playerStreamFailedNext => 'دا جریان به لوبې نه کوي، بل هڅه کوي';

  @override
  String get playerAutoSelect => 'سټرېم په اتوماتیک ډول وټاکه';

  @override
  String get playerAutoSelectDesc =>
      'هغه سټرېم وټاکه چې د دې سرلیک لپاره ستا له وروستۍ ټاکنې سره نږدې وي';

  @override
  String get playerLoadingStreams => 'سټرېمونه لټول کېږي…';

  @override
  String get playerNoStreams => 'دا برخه سټرېمونه نلري';

  @override
  String get playerNoStreamsTitle => 'هېڅ سټرېم ونه موندل شو';

  @override
  String get playerFailed => 'غږول ناکام شو';

  @override
  String get playerTorrentNeeded => 'دا سټرېم یو تورینټ دی';

  @override
  String get playerTorrentNeededDesc =>
      'د مګنیټ لینکونو او .torrent فایلونو د غږولو لپاره د تورینټ اضافه نصب کړه';

  @override
  String get playerOpenAddons => 'اضافي توکي پرانیزه';

  @override
  String get playerTryAnotherStream => 'بل سټرېم هڅه کړه';

  @override
  String get playerEpisodes => 'برخې';

  @override
  String get playerLock => 'کنټرولونه قفل کړه';

  @override
  String get playerFullscreen => 'بشپړ سکرین';

  @override
  String get readerChapters => 'فصلونه';

  @override
  String get readerSettingsTitle => 'د لوستونکي تنظیمات';

  @override
  String get readerPreviousChapter => 'تېر فصل';

  @override
  String get readerNextChapter => 'بل فصل';

  @override
  String get readerFirstChapter => 'دا لومړی فصل دی';

  @override
  String get readerLastChapter => 'ته بشپړ تازه یې';

  @override
  String get readerFailed => 'دا فصل ونه پرانیستل شو';

  @override
  String get readerOpenBook => 'یو کتاب خلاص کړئ';

  @override
  String get readerOpenBookDesc =>
      'د خپلو فایلونو څخه ایپب (ناول ریډر) یا پی ډی ایف (منګا ریډر) ولولئ';

  @override
  String get readerNoText => 'دا فصل متن نلري';

  @override
  String get readerPerTitle => 'یوازې د دې سرلیک لپاره';

  @override
  String get readerPerTitleDesc =>
      'دا د لوستونکي تنظیمات یوازې د دې سرلیک لپاره وساته';

  @override
  String get readerSectionReading => 'لوستل';

  @override
  String get readerSectionControls => 'کنټرولونه';

  @override
  String get readerSectionDisplay => 'ښودنه';

  @override
  String get readerSectionNovel => 'ناول';

  @override
  String get readerMode => 'د لوستلو حالت';

  @override
  String get readerModeAuto => 'اتومات (د لړۍ ډول سره)';

  @override
  String get readerModeRtl => 'له ښي څخه کيڼ ته';

  @override
  String get readerModeLtr => 'له کيڼ څخه ښي ته';

  @override
  String get readerModeVertical => 'عمودي پاڼې';

  @override
  String get readerModeWebtoon => 'ویب‌تون';

  @override
  String get readerModeContinuous => 'دوامداره سکرول';

  @override
  String get readerScale => 'د انځور اندازه';

  @override
  String get readerScaleFit => 'په سکرین کې برابر';

  @override
  String get readerScaleWidth => 'په پلنوالي کې برابر';

  @override
  String get readerScaleHeight => 'په اوچتوالي کې برابر';

  @override
  String get readerScaleOriginal => 'اصلي اندازه';

  @override
  String get readerScaleSmart => 'هوښیار برابرول';

  @override
  String get readerDoublePage => 'دوه‌ګونې پاڼې';

  @override
  String get readerDoublePageDesc => 'په افقي حالت کې دوه پاڼې څنګ په څنګ وښیه';

  @override
  String get readerDoubleTapZoom => 'د زوم لپاره دوه‌ځلی ټچ';

  @override
  String get readerDoubleTapZoomDesc =>
      'په دوه‌ځلي ټچ سره پاڼه زوم ان او آوټ کړه';

  @override
  String get readerAnimate => 'د پاڼې انیمېشن';

  @override
  String get readerAnimateDesc => 'د پاڼو اړول انیمېټ کړه';

  @override
  String get readerSidePadding => 'اړخیز ځای';

  @override
  String get readerSidePaddingDesc => 'د پاڼو څنګ ځای په سلنه';

  @override
  String get readerPageGap => 'د پاڼو تشه';

  @override
  String get readerPageGapDesc => 'د پاڼو ترمنځ ځای';

  @override
  String get readerAutoNext => 'بل فصل ته دوام ورکړه';

  @override
  String get readerAutoNextDesc => 'کله چې د دې فصل پای لولې بل فصل پورته کړه';

  @override
  String get readerPreload => 'پاڼې مخکې پورته کړه';

  @override
  String get readerPreloadDesc => 'څو پاڼې مخکې ډاونلوډ شي';

  @override
  String get readerTapZones => 'د ټچ سیمې';

  @override
  String get readerTapDefault => 'ډیفالټ';

  @override
  String get readerTapLShaped => 'L بڼه';

  @override
  String get readerTapKindle => 'د Kindle په څېر';

  @override
  String get readerTapEdge => 'یوازې څنډې';

  @override
  String get readerTapOff => 'بند';

  @override
  String get readerInvertTaps => 'د ټچ سیمې بدلې کړه';

  @override
  String get readerInvertTapsDesc => 'تېرې او بلې سیمې سره بدلې کړه';

  @override
  String get readerBackground => 'شاليد';

  @override
  String get readerBackgroundBlack => 'تور';

  @override
  String get readerBackgroundGray => 'خړ';

  @override
  String get readerBackgroundWhite => 'سپین';

  @override
  String get readerBackgroundTheme => 'د اپ تم';

  @override
  String get readerFilter => 'د رنګ فلټر';

  @override
  String get readerFilterNone => 'هېڅ';

  @override
  String get readerFilterGrayscale => 'خړ‌مقیاس';

  @override
  String get readerFilterInvert => 'معکوس';

  @override
  String get readerFilterSepia => 'سیپیا';

  @override
  String get readerFilterQuality => 'د عکس فلټر کیفیت';

  @override
  String get readerFilterQualityNone => 'هیڅ نه (نږدې ګاونډی)';

  @override
  String get readerFilterQualityLow => 'ټیټ (بیلینی)';

  @override
  String get readerFilterQualityMedium => 'متوسط (ټری لائنر)';

  @override
  String get readerFilterQualityHigh => 'لوړ (بیکوبیک)';

  @override
  String get readerFilterQualityLanczos => 'Lanczos (د لوړ کیفیت زنګ)';

  @override
  String get readerDim => 'تیاره';

  @override
  String get readerDimDesc => 'پاڼې تیارې کړه';

  @override
  String get readerPageNumber => 'د پاڼې شمېره';

  @override
  String get readerPageNumberDesc => 'د لوستلو پر مهال د پاڼې شمېره وښیه';

  @override
  String get readerFullscreen => 'بشپړ سکرین';

  @override
  String get readerFullscreenDesc => 'د سیستم پټۍ پټې کړه';

  @override
  String get readerCropBorders => 'څنډې پرې کړه';

  @override
  String get readerCropBordersDesc =>
      'له پاڼو څخه خالي سپین یا تور حاشیې پرې کړه';

  @override
  String get readerLongPressSave => 'د خوندي کولو لپاره یوه پاڼه ونیسئ';

  @override
  String get readerLongPressSaveDesc =>
      'د خوندي کولو، شریکولو او کاپي اختیارونو خلاصولو لپاره یوه پاڼه اوږد فشار ورکړئ';

  @override
  String get readerVolumeKeys => 'د غږ کیلي پاڼې اړوي';

  @override
  String get readerVolumeKeysDesc => 'غږ ښکته مخکې ځي، غږ پورته شاته ځي';

  @override
  String get readerBookmarks => 'نښه‌کتابونه';

  @override
  String get readerBookmarkAdd => 'نښه‌کتاب اضافه کړه';

  @override
  String get readerBookmarkRemove => 'نښه‌کتاب لرې کړه';

  @override
  String get readerBookmarksEmpty => 'تر اوسه نښه‌کتابونه نشته';

  @override
  String readerBookmarkPage(int page, int total) {
    return '$total څخه $page پاڼه';
  }

  @override
  String get readerAutoScroll => 'اتوماتیک سکرول';

  @override
  String get readerAutoScrollStop => 'اتوماتیک سکرول ودروه';

  @override
  String get readerAutoScrollSpeed => 'د اتوماتیک سکرول چټکتیا';

  @override
  String get readerAutoScrollSpeedDesc =>
      'پاڼې په خپله څومره چټک سکرول یا اړول کېږي';

  @override
  String get readerKeepOn => 'سکرین روښانه وساته';

  @override
  String get readerKeepOnDesc => 'د لوستلو پر مهال مه پرېږده چې سکرین ولوړي';

  @override
  String get readerOrientation => 'سمت';

  @override
  String get readerOrientationFree => 'آزاد';

  @override
  String get readerOrientationPortrait => 'عمودي';

  @override
  String get readerOrientationLandscape => 'افقي';

  @override
  String get readerSaveProgress => 'پرمختګ خوندي کړه';

  @override
  String get readerSaveProgressDesc =>
      'خپله پاڼه په یاد وساته او فصلونه لوستل شوي نښه کړه';

  @override
  String get readerReset => 'د لوستونکي تنظیمات بیا تنظیم کړه';

  @override
  String get readerResetDesc => 'ډیفالټ ته بیرته';

  @override
  String get readerResetConfirm =>
      'د هر لوستونکي ترتیب خپل ډیفالټ ته تنظیم کړئ؟';

  @override
  String get novelSize => 'د متن اندازه';

  @override
  String get novelFont => 'فونټ';

  @override
  String get novelLineHeight => 'د کرښې اوچتوالی';

  @override
  String get novelParagraph => 'د پراګراف تشه';

  @override
  String get novelMargin => 'حاشیې';

  @override
  String get novelTheme => 'د لوستونکي تم';

  @override
  String get novelThemeApp => 'د اپ تم';

  @override
  String get novelThemeLight => 'روښانه';

  @override
  String get novelThemeSepia => 'سیپیا';

  @override
  String get novelThemeDark => 'تیاره';

  @override
  String get novelThemeBlack => 'تور';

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
  String get novelJustify => 'متن برابر کړه';

  @override
  String get novelJustifyDesc => 'متن په دواړو څنډو برابر کړه';

  @override
  String get trackProgressTitle => 'پرمختګ خوندي کړې؟';

  @override
  String trackProgressAnime(String name) {
    return 'پداسې حال کې چې ګورې $name ستا په لیست کې تعقیب کړم؟ د ځایي ساتلو لپاره \"یوازې دا وسیله\" وټاکه، یا هېڅ د نه ساتلو لپاره نه.';
  }

  @override
  String trackProgressManga(String name) {
    return 'کله چې یو فصل پای ته ورسوې $name ستا په لیست کې تعقیب کړم؟ د ځایي ساتلو لپاره \"یوازې دا وسیله\" وټاکه، یا هېڅ د نه ساتلو لپاره نه.';
  }

  @override
  String trackProgressAnimeLocal(String name) {
    return 'په $name کې خپل پرمختګ په دې وسیله په خپل لیست کې خوندي کړئ لکه څنګه چې تاسو ګورئ؟';
  }

  @override
  String trackProgressMangaLocal(String name) {
    return 'کله چې تاسو یو څپرکی پای ته ورسوئ خپل پرمختګ په $name کې په دې وسیله خپل لیست کې وساتئ؟';
  }

  @override
  String get downloadClearQueue => 'صفا قطار';

  @override
  String downloadClearQueueConfirm(int count) {
    return 'په کتار کې ټول $count ډاونلوډونه لغوه کړئ؟ هغه څه چې دمخه ډاونلوډ شوي وو حذف شوي.';
  }

  @override
  String downloadSelectedCount(int count) {
    return '$count غوره شوی';
  }

  @override
  String get downloadSelectAll => 'ټول وټاکئ';

  @override
  String get downloadDeleteSelected => 'غوره شوی ړنګول';

  @override
  String downloadDeleteSelectedConfirm(int count) {
    return '$count ډاونلوډونه حذف کړئ؟ د دوی فایلونه د وسیله څخه لیرې شوي.';
  }

  @override
  String get castTitle => 'وسیله ته کاسټ کړئ';

  @override
  String get castSearching => 'ستاسو په شبکه کې د وسایلو په لټه کې...';

  @override
  String get castNoDevices =>
      'هیڅ وسایل ونه موندل شول. ډاډ ترلاسه کړئ چې تلویزیون یا کروم کاسټ په ورته وای فای کې دی، بیا بیا لټون وکړئ.';

  @override
  String get castRefresh => 'بیا لټون وکړئ';

  @override
  String get castFailed => 'کاسټ کول پیل نشو';

  @override
  String get castStop => 'کاسټ کول بند کړئ';

  @override
  String castNowCasting(String name) {
    return '$name ته کاسټ کول';
  }

  @override
  String get castProtocolChromecast => 'Chromecast';

  @override
  String get castProtocolDlna => 'DLNA / سمارټ تلویزیون';

  @override
  String get castProtocolRoku => 'روکو';

  @override
  String get castRokuNote => 'Roku نشي کولی راپور ورکړي یا موقعیت بدل کړي';

  @override
  String get castControls => 'کنټرولونه';

  @override
  String get castVolume => 'د تلویزیون حجم';

  @override
  String castSkipPart(String name) {
    return 'پریږدئ $name';
  }

  @override
  String get trackProgressRememberSeries => 'د دې لړۍ لپاره په یاد ولرئ';

  @override
  String get trackProgressYes => 'خوندي کړه';

  @override
  String get trackProgressReset =>
      'د دې ډول لپاره د پرمختګ د خوندي کولو پوښتنه بیا تنظیم شوه، بیا به وپوښتي';

  @override
  String get trackProgressNo => 'نه';

  @override
  String get trackProgressOff => 'بند';

  @override
  String get trackProgressLocal => 'یوازې دا وسیله';

  @override
  String get trackProgressSettingAnime => 'د انیمې پرمختګ تعقیب کړه';

  @override
  String get trackProgressSettingManga => 'د مانګا او ناول پرمختګ تعقیب کړه';

  @override
  String get trackProgressSettingDesc =>
      'کله چې یوه برخه پرانیزې یا یو فصل پای ته رسوې څه وکړم';

  @override
  String get trackProgressAsk => 'وپوښته';

  @override
  String get trackProgressAlways => 'تل';

  @override
  String get dantotsuImport => 'له Dantotsu څخه وارد کړه';

  @override
  String get dantotsuImportDesc =>
      'د Dantotsu د تنظیماتو بیک‌اپ ولوله (.ani، یا کوډ شوی .sani)';

  @override
  String get dantotsuPick => 'د Dantotsu بیک‌اپ وټاکه';

  @override
  String get dantotsuNothing => 'په دې فایل کې هېڅ داسې نشته چې وارد شي';

  @override
  String get dantotsuApply => 'ټاکل شوي وارد کړه';

  @override
  String dantotsuDone(int done, int total) {
    return 'له $total څخه $done وارد شول';
  }

  @override
  String get dantotsuGroupAccounts => 'حسابونه';

  @override
  String get dantotsuGroupAppearance => 'ښکارېدنه';

  @override
  String get dantotsuGroupExtensions => 'اکستنشنونه';

  @override
  String get dantotsuGroupApp => 'اپ';

  @override
  String get dantotsuGroupPlayer => 'پلیر';

  @override
  String get dantotsuAnilist => 'د AniList ننوتل';

  @override
  String get dantotsuMal => 'د MyAnimeList ننوتل';

  @override
  String get dantotsuDiscord => 'د Discord Rich Presence ټوکن';

  @override
  String get dantotsuTheme => 'تم';

  @override
  String get themePickerTitle => 'موضوع';

  @override
  String get dantotsuReposAnime => 'د انیمې د اکستنشن ذخیرې';

  @override
  String get dantotsuReposManga => 'د مانګا د اکستنشن ذخیرې';

  @override
  String get dantotsuReposNovel => 'د ناول د اکستنشن ذخیرې';

  @override
  String get dantotsuUpdates => 'د تازه معلوماتو ازموینه';

  @override
  String get dantotsuComments => 'نظرونه';

  @override
  String get dantotsuActivity => 'د AniList د خبرتیاوو پولینګ';

  @override
  String get dantotsuDns => 'د DNS چمتو کوونکی';

  @override
  String get dantotsuPlayer => 'د پلیر چټکتیا او د فرعي سرلیک رنګونه';

  @override
  String get dantotsuWarning => 'دا فایل د ننوتلو ټوکنونه لري. خوندي یې وساته.';

  @override
  String get novelIndent => 'پراګرافونه دننه کړه';

  @override
  String get novelIndentDesc => 'هر پراګراف د لومړۍ کرښې دننه کېدو سره پیل کړه';

  @override
  String get novelLetterSpacing => 'د توریو تشه';

  @override
  String get novelSectionTranslate => 'ژباړه';

  @override
  String get sectionExperimental => 'تجربوي';

  @override
  String get kitsuGraphqlDetail => 'چټکې جزیاتو پاڼې (GraphQL)';

  @override
  String get kitsuGraphqlDetailDesc =>
      'یو سرلیک د خپلو کرکټرونو، عملې او ستا ننوتنې سره په یوه غوښتنه کې پورته کړه';

  @override
  String get togetherTitle => 'یو ځای وګوره';

  @override
  String get togetherIntro =>
      'هغه د خونې لینک پیسټ کړه چې ملګري دې درلیږلی. ته سمدلاسه ګډون کوې او کله چې هغوی کتل پیل کړي پلیر پرانیستل کېږي.';

  @override
  String togetherLinkConfirm(String room) {
    return 'د کوټې سره یوځای شئ $room؟ کوربه هغه څه غوره کوي چې لوبې کوي او لوبغاړی پخپله خلاصیږي کله چې دوی لیدل پیل کړي.';
  }

  @override
  String get togetherJoin => 'ګډون وکړئ';

  @override
  String get togetherName => 'ستا نوم';

  @override
  String get togetherConnecting => 'وصلیږي…';

  @override
  String get togetherLeave => 'خونه پرېږده';

  @override
  String get togetherYou => 'ته';

  @override
  String get togetherNoChat => 'تر اوسه پیغامونه نشته';

  @override
  String get togetherChatHint => 'پیغام';

  @override
  String get togetherCopyInvite => 'بلنه کاپي کړه';

  @override
  String get togetherShareInvite => 'بلنه شریک کړئ';

  @override
  String togetherShareText(String link) {
    return 'زما سره په ډارټوسو کې وګورئ: $link';
  }

  @override
  String get togetherInviteCopied => 'سرور او خونه کاپي شوه';

  @override
  String get togetherConnectionLost => 'اړیکه پرې شوه';

  @override
  String togetherConnectedTo(String room) {
    return 'له $room سره وصل شو';
  }

  @override
  String togetherFailed(String error) {
    return 'وصل نه شو: $error';
  }

  @override
  String togetherJoined(String name) {
    return '$name ګډون وکړ';
  }

  @override
  String togetherLeft(String name) {
    return '$name ووت';
  }

  @override
  String togetherPaused(String name) {
    return '$name ودرول';
  }

  @override
  String togetherResumed(String name) {
    return '$name بیا پیل کړ';
  }

  @override
  String togetherSeeked(String name, String time) {
    return '$name $time ته ټوپ کړ';
  }

  @override
  String get togetherFollowFailed =>
      'د کوربه برخه ونه پرانیستل شوه. پخپله یې پرانیزه.';

  @override
  String get togetherJoinRole => 'په یوې خونې کې ګډون وکړه';

  @override
  String get togetherOpenHost => 'د کوربه برخه پرانیزه';

  @override
  String get togetherShowChat => 'ژوندی چټ وښیه';

  @override
  String get togetherWaitingHost => 'د کوربه د برخې د پیل لپاره انتظار';

  @override
  String get togetherRoomLink => 'د خونې لینک';

  @override
  String get togetherBadLink => 'دا د خونې لینک نه دی';

  @override
  String get togetherHostClosed => 'کوربه خونه وتړله';

  @override
  String get togetherNowPlaying => 'اوس غږیږي';

  @override
  String togetherWatchingCount(int count) {
    return '$count ګوري';
  }

  @override
  String togetherWantsPause(String user) {
    return '$user غواړي ودروي';
  }

  @override
  String togetherWantsResume(String user) {
    return '$user غواړي بیا پیل کړي';
  }

  @override
  String get togetherChip => 'یو ځای';

  @override
  String get togetherSettingsDesc => 'د ملګري خونې ته په لینک ګډون وکړه';

  @override
  String get novelBilingual => 'اصلي او ژباړه وښیه';

  @override
  String get novelBilingualDesc => 'هر پراګراف اصلي متن د ژباړې سره لاندې ښیي';

  @override
  String get novelTranslateTo => 'ته ژباړه';

  @override
  String get novelTranslateOff => 'بند';

  @override
  String get novelSectionSpeech => 'متن څخه غږ';

  @override
  String get novelSpeechRate => 'د خبرو چټکتیا';

  @override
  String get novelSpeechPitch => 'د خبرو ټیټوالی';

  @override
  String get novelSpeak => 'په لوړ غږ ولوله';

  @override
  String get novelSpeakStop => 'په لوړ غږ لوستل ودروه';

  @override
  String get novelTranslate => 'فصل وژباړه';

  @override
  String get novelTranslateShowOriginal => 'اصلي وښیه';

  @override
  String novelTranslateFailed(String error) {
    return 'ژباړه ناکامه شوه: $error';
  }

  @override
  String get novelSpeechUnavailable => 'متن څخه غږ پدې وسیله کې شته نه دی';

  @override
  String get novelSpeechVoice => 'غږ';

  @override
  String get novelSpeechVoiceDefault => 'د سیستم ډیفالټ';

  @override
  String get novelSpeakPrevious => 'تېره کرښه';

  @override
  String get novelSpeakNext => 'بله کرښه';

  @override
  String get novelTapPaging => 'د پاڼې د اړولو لپاره څنډې ټچ کړه';

  @override
  String get novelTapPagingDesc =>
      'د پاڼې د سکرول لپاره کيڼ یا ښي اړخ ټچ کړه، منځ کنټرولونه ښیي';

  @override
  String get novelPaged => 'پاڼه بدلول';

  @override
  String get novelPagedDesc =>
      'څپرکی په پاڼو ویشئ او د سکرول کولو پرځای یې د بدلولو لپاره سوائپ یا ټایپ کړئ';

  @override
  String novelPageOf(int current, int total) {
    return 'پاڼه $current د $total';
  }

  @override
  String get novelPaginating => 'د پاڼو ایښودل';

  @override
  String get novelTools => 'منځپانګې، لټون او څرګندونه';

  @override
  String get novelContents => 'منځپانګې';

  @override
  String get novelContentsEmpty => 'دا فصل هیڅ سرلیک نلري';

  @override
  String get novelSearch => 'لټون';

  @override
  String get novelSearchHint => 'په دې فصل کې لټون وکړئ';

  @override
  String get novelSearchNone => 'هیڅ لوبه نشته';

  @override
  String novelSearchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لوبه',
      one: '1 لوبه',
    );
    return '$_temp0';
  }

  @override
  String get novelHighlights => 'لوړوالی';

  @override
  String get novelHighlightsEmpty =>
      'یو څه متن وټاکئ او دلته یې د ساتلو لپاره په نښه کړئ';

  @override
  String get novelHighlight => 'روښانه کول';

  @override
  String get novelHighlightNote => 'نوټ';

  @override
  String get novelHighlightNoteHint => 'یو یادښت اضافه کړئ';

  @override
  String get novelHighlightRemove => 'روښانه کول لرې کړئ';

  @override
  String get novelHighlightFailed => 'دا انتخاب له متن سره سمون نه خوري';

  @override
  String novelMinutesLeft(int count) {
    return '$count دقیقې پاتې';
  }

  @override
  String get novelBold => 'پروت متن';

  @override
  String get novelBoldDesc => 'درنه وزن وکاروه';

  @override
  String readerFinishedChapter(String chapter) {
    return '$chapter پای ته ورسید';
  }

  @override
  String readerNextUp(String chapter) {
    return 'بل: $chapter';
  }

  @override
  String readerPreviousUp(String chapter) {
    return 'تېر: $chapter';
  }

  @override
  String get readerNoPages => 'دا فصل پاڼې نلري';

  @override
  String get readerLoadingPages => 'پاڼې پورته کېږي…';

  @override
  String get readerSlowPage => 'دا پاڼه لا هم پورته کېږي…';

  @override
  String get readerPageFailed => 'دا پاڼه پورته نه شوه';

  @override
  String get playerShowComments => 'نظرونه وښیه';

  @override
  String get playerHideComments => 'نظرونه پټ کړه';

  @override
  String get playerSubtitles => 'فرعي سرلیکونه';

  @override
  String get playerSubtitlesOff => 'فرعي سرلیکونه بند';

  @override
  String get playerAudio => 'غږ';

  @override
  String get playerAddSubtitle => 'د فرعي سرلیک فایل اضافه کړه';

  @override
  String get playerAddAudio => 'د غږ فایل اضافه کړه';

  @override
  String get playerChapters => 'فصلونه';

  @override
  String get playerSkipSubmit => 'د پریښودلو وختونه وسپارئ';

  @override
  String get playerSkipSubmitDesc =>
      'په دې قسط کې چیرته چې پرانیستل، پای یا بیاکتنه پیل او پای ته رسیږي په نښه کړئ او د AniSkip سره یې شریک کړئ، نو هرڅوک د سکیپ تڼۍ ترلاسه کوي.';

  @override
  String get playerSkipStart => 'پیل';

  @override
  String get playerSkipEnd => 'پای';

  @override
  String get playerSkipUseNow => 'اوسنی موقعیت وکاروئ';

  @override
  String get playerSkipSend => 'AniSkip ته وسپارئ';

  @override
  String get playerSkipSent => 'AniSkip ته سپارل شوي وختونه پریږدئ، مننه';

  @override
  String playerSkipFailed(String error) {
    return 'AniSkip د سکایپ وختونه رد کړل: $error';
  }

  @override
  String get playerUnsupported =>
      'ویډیو پلیر په دې وسیله نشي چلولی (د دې د Android نسخه د بنډل پلیر کتابتون لپاره خورا زوړ دی). د توضیحاتو کاپي کولو لپاره ټایپ کړئ.';

  @override
  String get playerSkipNoMal =>
      'دا سرلیک د MyAnimeList ID نلري، AniSkip نشي کولی دا واخلي';

  @override
  String get playerNoChapters => 'فصلونه نشته';

  @override
  String get playerTimestamp => 'د وخت نښه';

  @override
  String get playerAutoPlayDelay => 'د بلې برخې شمېره';

  @override
  String get playerWatchedAt => 'د کتل شوي په توګه حساب کړه په';

  @override
  String playerNextIn(int seconds) {
    return 'بله برخه په ${seconds}s کې';
  }

  @override
  String get playerPlayNow => 'اوس غږوه';

  @override
  String playerAutoSkipOn(String name) {
    return '$name: دا سرلیک به په اتوماتیک ډول پرېښودل شي';
  }

  @override
  String playerAutoSkipOff(String name) {
    return '$name: دا سرلیک به په اتوماتیک ډول نه پرېښودل شي';
  }

  @override
  String get playerAudioLanguage => 'د غږ خوښه شوې ژبه';

  @override
  String get playerLanguageOrderHint =>
      'ژبې په کومې سره بېلې کړه. لومړۍ چې ومومل شي کارول کېږي.';

  @override
  String get playerPip => 'انځور په انځور کې';

  @override
  String get playerAutoPip => 'د وتلو پر مهال انځور په انځور کې';

  @override
  String get playerAutoPipDesc =>
      'کله چې اپ پرېږدې په کوچني کړکۍ کې غږول ادامه ورکړه';

  @override
  String get playerPipPlay => 'لوبه وکړئ';

  @override
  String get playerPipPause => 'وقفه';

  @override
  String get playerPipBack => 'بیرته راګرځول';

  @override
  String get playerPipForward => 'مخکی';

  @override
  String get playerPipRestore => 'بېرته لوبغاړي ته';

  @override
  String get playerPipActive => 'په کوچنۍ کړکۍ کې لوبې کول';

  @override
  String get listDateAdded => 'په لیست کې اضافه شوی';

  @override
  String get listDateLastWatched => 'وروستی ځل کتل';

  @override
  String playerAutoPlaying(String title) {
    return 'بل $title غږول کېږي…';
  }

  @override
  String playerShadersFailed(String error) {
    return 'شیډرونه نصب نه شول: $error';
  }

  @override
  String playerChapter(int number) {
    return 'فصل $number';
  }

  @override
  String get playerPerTitle => 'یوازې د دې سرلیک لپاره';

  @override
  String get playerPerTitleDesc =>
      'دا غوراوي د دې سرلیک لپاره وساته او خپل ډیفالټ پرېږده';

  @override
  String get playerSwapGestures => 'د سوایپ اړخونه بدل کړه';

  @override
  String get playerSwapGesturesDesc => 'روښانتیا چپ لور ته او غږ ښي لور ته';

  @override
  String get playerOpenBig => 'په لوی انځور کې پرانیستل';

  @override
  String get playerOpenBigDesc =>
      'پلیر د قسمونو لیست پر ځای بشپړ سکرین پیل کړه';

  @override
  String get playerPauseOnBlur => 'کله چې فوکس نه وي ودرېږه';

  @override
  String get playerPauseOnBlurDesc =>
      'کله چې اپ پټ شي، لکه د خبرتیاوو پینل، ودرېږي او بیرته راتلو سره دوام کوي';

  @override
  String get playerAudioOutput => 'د غږ محصول';

  @override
  String get fontAppDefault => 'د اپ فونټ';

  @override
  String get fontImport => 'فونټ وارد کړه';

  @override
  String get fontSample => 'ګړندی نسواري ګیدړ په سست سپي باندې ټوپ کوي';

  @override
  String get playerSubtitleDelay => 'د فرعي سرلیک ځنډ';

  @override
  String get playerAudioDelay => 'د غږ ځنډ';

  @override
  String get playerDelayReset => 'بیا تنظیم';

  @override
  String get playerOnlineSubtitles => 'آنلاین فرعي سرلیکونه';

  @override
  String get playerOnlineSearchHint => 'سرلیک او برخه';

  @override
  String get playerOnlineNone => 'فرعي سرلیکونه ونه موندل شول';

  @override
  String playerOnlineFailed(String error) {
    return 'د فرعي سرلیک لټون ناکام شو: $error';
  }

  @override
  String playerOnlineDownloadFailed(String error) {
    return 'دا فرعي سرلیک ډاونلوډ نه شو: $error';
  }

  @override
  String get playerOnlineMatch => 'له دې فایل سره برابر دی';

  @override
  String get playerOnlineEpisode => 'د برخې برابري';

  @override
  String playerOnlineDownloads(int count) {
    return '$count ډاونلوډونه';
  }

  @override
  String get playerSeekPreview => 'د لټون مخکتنه';

  @override
  String get playerSeekPreviewDesc =>
      'د سکرب کولو پر مهال د لټون پټۍ پورته یو کوچنی چوکاټ ښیه. دویم ټیټ ریزولیشن ډیکوډر پرانیزي، نو په سټرېمونو کې اضافي ډیټا کاروي.';

  @override
  String get playerSettingsChip => 'تنظیمات';

  @override
  String get playerAudioDevice => 'د غږ وسیله';

  @override
  String get settingsDownloads => 'ډاونلوډونه';

  @override
  String get settingsDownloadsDesc => 'آفلاین برخې، قطار او آفلاین حالت';

  @override
  String get downloadsTitle => 'ډاونلوډونه';

  @override
  String get widgetContinue => 'ادامه ورکړئ';

  @override
  String get widgetReleases => 'ژر به خوشې شي';

  @override
  String get widgetMore => 'هم د پرمختګ په حال کې';

  @override
  String get widgetNothing => 'د دوام لپاره هیڅ شی نشته';

  @override
  String get downloadStorageTitle => 'ذخیره کول';

  @override
  String downloadStorageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ډاونلوډونه',
      one: '1 ډاونلوډ کړئ',
    );
    return '$_temp0 · $size';
  }

  @override
  String downloadStorageWatched(String size) {
    return '$size لا دمخه لیدل شوي یا لوستل شوي';
  }

  @override
  String get downloadFreeUp => 'ځای خالي کړئ';

  @override
  String downloadFreeUpConfirm(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لیدل شوي ډاونلوډونه',
      one: '1 کتل شوی ډاونلوډ',
    );
    return 'ړنګول $_temp0 او وړیا $size؟';
  }

  @override
  String downloadFreed(String size) {
    return 'ازاد شوی $size';
  }

  @override
  String get downloadDeleteWatched => 'کتل شوي ړنګول';

  @override
  String get downloadDeleteAll => 'ټول ړنګ کړئ';

  @override
  String downloadDeleteAllConfirm(String title) {
    return 'د $title هر ډاونلوډ حذف کړئ؟';
  }

  @override
  String get downloadNothingWatched =>
      'هغه څه چې تاسو یې بشپړ کړي ندي ډاونلوډ شوي';

  @override
  String get downloadStorageEmpty => 'هیڅ ډاونلوډونه ځای نه کاروي';

  @override
  String get downloadsOpenDesc =>
      'قطار او هر څه چې پدې وسیله کې خوندي دي وګوره';

  @override
  String get downloadTitle => 'ډاونلوډ';

  @override
  String get downloadMetaOnly => 'یوازې میټاډاټا';

  @override
  String get downloadMetaFailed => 'د سرلیک فولډر جوړ نه شو';

  @override
  String downloadMetaSaved(String path) {
    return 'خوندي شوی. خپل فایلونه په $path کې وساتئ';
  }

  @override
  String get downloadAlready => 'مخکې ډاونلوډ شوی یا په قطار کې دی';

  @override
  String get downloadPickStream => 'کوم سټرېم ډاونلوډ کړو؟';

  @override
  String get downloadPickSubtitle => 'کوم فرعي سرلیک ډاونلوډ کړو؟';

  @override
  String get downloadPickAudio => 'کوم غږیز ټراک ډاونلوډ کړو؟';

  @override
  String get downloadAudio => 'غږ';

  @override
  String get downloadHlsNeedsFfmpeg =>
      'دا سټرېم د HLS پلی‌لیست دی. د ډاونلوډ لپاره یې د FFmpeg اضافه ته اړتیا ده.';

  @override
  String get downloadSourceMissing => 'د دې برخې سرچینه نصب شوې نه ده';

  @override
  String get downloadDashDrm => 'دا جریان د DRM خوندي دی';

  @override
  String get downloadDashNoVideo => 'د DASH منشور هیڅ ویډیو نلري';

  @override
  String get downloadWaitingConnection => 'د اړیکې لپاره انتظار';

  @override
  String get downloadSubtitles => 'فرعي سرلیکونه';

  @override
  String get downloadDownloaded => 'ډاونلوډ شو';

  @override
  String get downloadOffline => 'آفلاین';

  @override
  String get downloadDelete => 'ډاونلوډ ړنګ کړه';

  @override
  String get downloadCancel => 'لغوه';

  @override
  String get downloadPause => 'ودروه';

  @override
  String get downloadPaused => 'ودرول شو';

  @override
  String get downloadResume => 'بیا پیل';

  @override
  String get downloadPauseAll => 'ټول ودروه';

  @override
  String get downloadResumeAll => 'ټول بیا پیل کړه';

  @override
  String get downloadQueuedState => 'په قطار کې انتظار';

  @override
  String get downloadResolving => 'سټرېم اخیستل کېږي…';

  @override
  String get downloadUsedFallback => 'برابر سټرېم نشته، لومړی وکارول شو';

  @override
  String get downloadTabQueue => 'قطار';

  @override
  String get downloadTabDone => 'ترسره شو';

  @override
  String get downloadTabFailed => 'ناکام شو';

  @override
  String get downloadEmptyQueue => 'هېڅ نه ډاونلوډېږي';

  @override
  String get downloadEmptyDone => 'تر اوسه هېڅ ډاونلوډ شوی نه دی';

  @override
  String get downloadEmptyFailed => 'ناکام ډاونلوډونه نشته';

  @override
  String get downloadNext => 'بله برخه';

  @override
  String downloadNextN(int count) {
    return 'بلې $count برخې';
  }

  @override
  String get downloadCustom => 'Custom amount…';

  @override
  String downloadCustomPrompt(int max) {
    return 'How many from here? (1–$max)';
  }

  @override
  String downloadUnwatched(int count) {
    return 'ټولې نه‌کتل شوې ($count)';
  }

  @override
  String downloadRange(int count) {
    return 'دا سلسله ($count)';
  }

  @override
  String downloadAll(int count) {
    return 'ټولې برخې ($count)';
  }

  @override
  String downloadQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count برخې په قطار کې',
      one: '۱ برخه په قطار کې',
    );
    return '$_temp0';
  }

  @override
  String downloadFinished(String name) {
    return '$name ډاونلوډ شو';
  }

  @override
  String downloadFailedBody(String name) {
    return '$name ډاونلوډ نه شو';
  }

  @override
  String downloadStorage(String size) {
    return '$size د ډاونلوډونو له خوا کارول شوي';
  }

  @override
  String get downloadQueueHeader => 'قطار';

  @override
  String get downloadParallel => 'یو ځای ډاونلوډونه';

  @override
  String get downloadParallelDesc => 'یو یو ډاونلوډ چلوه یا څو یو ځای';

  @override
  String get downloadOneByOne => 'یو په یو';

  @override
  String get downloadNotifications => 'د ډاونلوډ خبرتیاوې';

  @override
  String get downloadNotificationsDesc =>
      'ژوندی پرمختګ چېرته چې سیستم ملاتړ کوي، که نه نو کله چې ډاونلوډ پای ته ورسیږي یادښت';

  @override
  String get downloadNotifyLive => 'ژوندی';

  @override
  String get downloadNotifyDone => 'کله چې ترسره شي';

  @override
  String get downloadNotifyOff => 'بند';

  @override
  String get downloadInfoFile => 'د هر ډاونلوډ تر څنګ د معلوماتو فایل ولیکه';

  @override
  String get downloadInfoFileDesc =>
      'سټرېم، کیفیت، فرعي سرلیک او د پرېښودلو وختونه د کوچني .json فایل په توګه خوندي کوي';

  @override
  String get offlineHeader => 'آفلاین';

  @override
  String get offlineModeDesc =>
      'اتومات یوازې هغه وخت آفلاین ځي چې اپ پرته له اړیکې پیل شي. تل آفلاین پاتې کېږي تر څو چې ته یې بدل کړې.';

  @override
  String get offlineModeOff => 'بند';

  @override
  String get offlineModeAlways => 'تل';

  @override
  String get offlineModeOn =>
      'آفلاین حالت چالان دی. بدلونونه دلته خوندي کېږي او کله چې بیرته آنلاین شې لیږل کېږي.';

  @override
  String get offlineSaved =>
      'پدې وسیله کې خوندي شو، کله چې آنلاین شې همغږی کېږي';

  @override
  String offlineSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بدلونونه همغږی شول',
      one: '۱ بدلون همغږی شو',
    );
    return '$_temp0';
  }

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بدلونونه د همغږي کولو په انتظار کې',
      one: '۱ بدلون د همغږي کولو په انتظار کې',
    );
    return '$_temp0';
  }

  @override
  String get offlinePendingTitle => 'بدلونونه د همغږي کولو په انتظار کې';

  @override
  String get offlinePendingNone => 'هېڅ په انتظار کې نشته';

  @override
  String get offlineSyncNow => 'همدا اوس همغږی کړه';

  @override
  String get offlineDiscard => 'لرې یې کړه';

  @override
  String get downloadNotOffline =>
      'دا برخه ډاونلوډ شوې نه ده، نو آفلاین شته نه ده';

  @override
  String get offlineModeChip => 'آفلاین';

  @override
  String get downloadNextChapter => 'بل فصل';

  @override
  String downloadNextChapters(int count) {
    return 'بلې $count فصلونه';
  }

  @override
  String downloadUnread(int count) {
    return 'ټول نه‌لوستل شوي ($count)';
  }

  @override
  String downloadAllChapters(int count) {
    return 'ټول فصلونه ($count)';
  }

  @override
  String downloadPagesProgress(int done, int total) {
    return '$done / $total پاڼې';
  }

  @override
  String downloadPagesCount(int count) {
    return '$count پاڼې';
  }

  @override
  String get downloadFfmpegTitle => 'د FFmpeg اضافه ته اړتیا ده';

  @override
  String get downloadFfmpegBody =>
      'دا سټرېم د HLS پلی‌لیست دی. د FFmpeg اضافه یې ټوټې په یوه mp4 فایل کې سره نښلوي. له دې پرته ټوټې د برخې په پوښۍ کې پاتې کېږي او له هغه ځایه غږول کېږي.';

  @override
  String get downloadFfmpegInstall => 'نصب کړه';

  @override
  String get downloadFfmpegInstalling =>
      'FFmpeg نصبېږي، دا ښايي یو څه وخت ونیسي…';

  @override
  String get downloadFinishing => 'ټوټې په یوه فایل کې سره نښلول کېږي…';

  @override
  String downloadSegmentsProgress(int done, int total) {
    return '$done / $total برخې';
  }

  @override
  String get downloadTorrentNoFile => 'تورینټ د ډاونلوډ لپاره ویډیو فایل نلري';

  @override
  String downloadServiceText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count توکي ډاونلوډېږي',
      one: '۱ توکی ډاونلوډېږي',
    );
    return '$_temp0';
  }

  @override
  String get downloadAutoDelete => 'کتل شوي ډاونلوډونه ړنګ کړه';

  @override
  String get downloadAutoDeleteDesc =>
      'کله چې ستا پرمختګ هغې برخې یا فصل ته ورسیږي ډاونلوډ لرې کوي';

  @override
  String get downloadConnections => 'په هر ډاونلوډ اړیکې';

  @override
  String get downloadConnectionsDesc =>
      'لوی فایل په هغو ټوټو ویشي چې په یو وخت کې راوړل کېږي. ځینې سرورونه دا محدودوي.';

  @override
  String get downloadPlayChoice => 'له دې غږوه';

  @override
  String get downloadPlayLocalDesc => 'هغه فایل چې پدې وسیله کې خوندي دی';

  @override
  String get downloadPlayStream => 'آنلاین سټرېم کړه';

  @override
  String get downloadPlayStreamDesc => 'برخه له سرچینې پورته کړه';

  @override
  String get offlineFeedTitle => 'پدې وسیله کې ډاونلوډ شو';

  @override
  String get offlineFeedEmpty =>
      'کله چې آنلاین یې یو څه ډاونلوډ کړه او دلته به ښکاره شي';

  @override
  String get offlineEnabled => 'آفلاین حالت چالان دی';

  @override
  String get offlineDisabled => 'آفلاین حالت بند دی';

  @override
  String get downloadReadChoice => 'له دې ولوله';

  @override
  String get downloadReadLocalDesc => 'هغه پاڼې چې پدې وسیله کې خوندي دي';

  @override
  String get downloadReadOnline => 'آنلاین ولوله';

  @override
  String get downloadReadOnlineDesc => 'فصل له سرچینې پورته کړه';

  @override
  String downloadDeleteConfirm(String name) {
    return '$name له دې وسیلې ړنګ کړې؟';
  }

  @override
  String downloadCancelConfirm(String name) {
    return 'د $name ډاونلوډ لغوه کړې؟ هغه څه چې مخکې ډاونلوډ شوي ړنګېږي.';
  }

  @override
  String get downloadFfmpegFolder => 'د پوښۍ په توګه وساته';

  @override
  String offlineDiscardConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'هغه $count بدلونونه وغورځوې چې هېڅکله نه دي لیږل شوي؟ دا نه شي بیرته کېدای.',
      one: 'هغه بدلون وغورځوې چې هېڅکله نه دی لیږل شوی؟ دا نه شي بیرته کېدای.',
    );
    return '$_temp0';
  }

  @override
  String get downloadWaitingWifi => 'د Wi-Fi لپاره انتظار';

  @override
  String get downloadWaitingMetered => 'په محدود اړیکه کې ودرول شو';

  @override
  String get downloadWifiOnly => 'یوازې Wi-Fi';

  @override
  String get downloadWifiOnlyDesc =>
      'کله چې په موبایل ډیټا یې ډاونلوډونه انتظار کوي';

  @override
  String get downloadMetered => 'په محدودو اړیکو کې ودروه';

  @override
  String get downloadMeteredDesc =>
      'په هغه Wi-Fi هم انتظار کوي چې ستا وسیله یې محدود نښه کوي';

  @override
  String get downloadSpeedLimit => 'د چټکتیا حد';

  @override
  String get downloadSpeedLimitDesc => 'ټول ډاونلوډ چټکتیا محدوده کوي';

  @override
  String get downloadUnlimited => 'بې حده';

  @override
  String get downloadMoveToTop => 'پورته ته یې کړه';

  @override
  String downloadSwarm(int seeds, int peers) {
    return '$seeds سیډونه · $peers پیرونه';
  }

  @override
  String get downloadTorrentFile => 'کوم فایل؟';

  @override
  String get downloadTorrentAuto => 'برخه په اتوماتیک ډول برابره کړه';

  @override
  String get downloadTorrentLoading => 'تورینټ لوستل کېږي…';

  @override
  String get watchAutoSource => 'بلې سرچینې ته په اتوماتیک ډول واوړه';

  @override
  String get watchAutoSourceDesc =>
      'که سرچینه سرلیک ونه مومي یا پورته نه شي، بله نصب شوې سرچینه هڅه کړه';

  @override
  String get extensionTest => 'اکستنشنونه وازمایه';

  @override
  String get extensionTestCopy => 'ناکامۍ او د هغو لاګونه کاپي کړه';

  @override
  String get extensionTestQuery => 'د لټون کلمه';

  @override
  String get extensionTestRun => 'چلوه';

  @override
  String get extensionTestStop => 'ودروه';

  @override
  String get extensionTestNone => 'د دې ډول نصب شوي اکستنشنونه نشته';

  @override
  String get extensionTestNotRun => 'لا نه دی ازمول شوی';

  @override
  String get extensionTestSearch => 'لټون';

  @override
  String get extensionTestDetail => 'جزیات';

  @override
  String get extensionTestUnits => 'برخې / فصلونه';

  @override
  String get extensionTestLinks => 'سټرېمونه / پاڼې';

  @override
  String extensionTestFailedAt(String step) {
    return 'په $step کې ناکام شو';
  }

  @override
  String extensionTestSummary(int done, int total, int passed, int failed) {
    return 'له $total څخه $done ازمول شوي · $passed بریالي · $failed ناکام';
  }

  @override
  String get extensionTestCopyLogs => 'ټول له بشپړو لاګونو سره کاپي کړه';

  @override
  String get onboardingFeaturesTitle => 'هر څه په یو ځای کې';

  @override
  String get onboardingFeaturesBody =>
      'هر هغه څه چې تعقیبوې یې، ګورې یې او لولې یې، پرته له دې چې اپونه بدل کړې.';

  @override
  String get onboardingFeatureTrack => 'هر څه تعقیب کړه';

  @override
  String get onboardingFeatureTrackDesc =>
      'په AniList، MyAnimeList، Simkl، Kitsu او MangaBaka کې لیستونه، پرمختګ او نمرې.';

  @override
  String get onboardingFeatureWatch => 'وګوره او ولوله';

  @override
  String get onboardingFeatureWatchDesc =>
      'اکستنشنونه نصب کړه او انیمې سټرېم کړه یا مانګا او ناولونه په اپ کې ولوله.';

  @override
  String get onboardingFeatureOffline => 'آفلاین یې کړه';

  @override
  String get onboardingFeatureOfflineDesc =>
      'برخې او فصلونه ډاونلوډ کړه، او پرته له اړیکې هم دوام ورکړه.';

  @override
  String get onboardingFeatureSync => 'لیستونه همغږي وساته';

  @override
  String get onboardingFeatureSyncDesc =>
      'خپل لیست د خدمتونو ترمنځ نقل کړه، یا پرېږده چې هغه چې مخکې وي وګټي.';

  @override
  String get onboardingServices => 'سره کار کوي';

  @override
  String sourceNotifyOn(String source) {
    return 'تاسو ته به ویل کیږي کله چې $source یو څه نوی ولري';
  }

  @override
  String get sourceNotifyOff => 'خبرتیاوې بندې کړئ';

  @override
  String get sourceNotifyNeedsSource => 'لومړی د میچ سره سرچینه غوره کړئ';

  @override
  String sourceNotifyAllOut(int count) {
    return 'هرڅه ($count) لا دمخه بهر دي، د انتظار کولو لپاره هیڅ شی نشته';
  }

  @override
  String get sourceNotifyTooltipOn => 'د خوشې کولو خبرتیاوې بندې کړئ';

  @override
  String get sourceNotifyTooltipOff => 'ما د نوي ریلیزونو په اړه خبر کړئ';

  @override
  String sourceFoundEpisode(String number, String source) {
    return 'قسط $number په $source کې خپریږي';
  }

  @override
  String sourceFoundEpisodes(String from, String to, String source) {
    return 'قسطونه $from–$to په $source کې بهر دي';
  }

  @override
  String sourceFoundChapter(String number, String source) {
    return 'څپرکی $number په $source کې دی';
  }

  @override
  String sourceFoundChapters(String from, String to, String source) {
    return 'فصلونه $from–$to په $source کې بهر دي';
  }

  @override
  String sourceFoundSummary(int count) {
    return '$count سرلیکونه یو څه نوي لري';
  }

  @override
  String get navSources => 'سرچینې';

  @override
  String sourceInactiveOpen(String manager) {
    return 'دا سرچینه د $manager پورې اړه لري، کوم چې د فعال توسیع خدمت نه دی';
  }

  @override
  String get sourceAlertsHeader => 'خبرتیاوې خپروي';

  @override
  String get sourceAlertsSwitch => 'ګډون شوي سرلیکونه چیک کړئ';

  @override
  String get sourceAlertsSwitchDesc =>
      'یوځل چې هر ځل اپلیکیشن خلاص شي ، د سرلیکونو لپاره تاسو زنګ وهلی';

  @override
  String get sourceSkipUnstarted =>
      'هغه سرلیکونه پریږدئ چې تاسو یې ندي پیل کړي';

  @override
  String get sourceSkipUnstartedDesc =>
      'تراوسه هیڅ نه لیدل کیږي یا لوستل شوي، مګر قسطونه لا دمخه شتون لري';

  @override
  String get sourceSkipUnseen =>
      'پریږدئ پداسې حال کې چې تاسو نه لیدل شوي قسطونه لرئ';

  @override
  String get sourceSkipUnseenDesc =>
      'تاسو لاهم د لیدو لپاره قسطونه خپاره کړي دي';

  @override
  String get sourceManage => 'ګډون';

  @override
  String sourceManageDesc(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سرلیکونه',
      one: '1 عنوان',
      zero: 'سرلیکونه نشته',
    );
    return '$_temp0';
  }

  @override
  String get sourceCheckNow => 'اوس وګورئ';

  @override
  String get sourceCheckNowDesc => 'مهالویش او د پریښودو قواعد له پامه غورځوي';

  @override
  String get sourceChecking => 'چک کول…';

  @override
  String sourceCheckResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سرلیکونه یو څه نوي لري',
      one: '1 سرلیک یو څه نوی لري',
      zero: 'هیڅ نوی نه دی',
    );
    return '$_temp0';
  }

  @override
  String get sourceEmpty => 'تراوسه هیڅ ګډون نه دی شوی';

  @override
  String get sourceEmptyMessage =>
      'د نوي سرلیکونو په اړه د ویلو لپاره د سرلیک د قسطونو پورته زنګ باندې کلیک وکړئ';

  @override
  String get sourceAll => 'ټول';

  @override
  String sourceInactive(String manager) {
    return 'غیر فعاله: $manager';
  }

  @override
  String sourceMissingDesc(String source) {
    return '$source په دې توسیع خدمت کې نصب شوی نه دی';
  }

  @override
  String get sourceUnreachable => 'سرچینه ځواب نه ورکوي';

  @override
  String get sourceFinished => 'ختم شو';

  @override
  String get sourceSkippedCompleted => 'پریښودل: بشپړ شو';

  @override
  String get sourceSkippedUnstarted => 'پریښودل: نه پیل شوی';

  @override
  String get sourceSkippedUnseen => 'پریښودل: نه لیدل شوي پیښې';

  @override
  String get sourceWaiting => 'د راتلونکي خپریدو په تمه';

  @override
  String sourceNextCheck(String when) {
    return 'بل چک $when';
  }

  @override
  String get sourceSoon => 'ژر';

  @override
  String sourceInHours(int count) {
    return 'په ${count}h کې';
  }

  @override
  String sourceInDays(int count) {
    return 'په ${count}d کې';
  }

  @override
  String sourceLatest(String number) {
    return 'وروستی: $number';
  }

  @override
  String get sourceMute => 'خاموش';

  @override
  String get sourceUnmute => 'غږول';

  @override
  String get sourceMuted => 'خاموش شوی';

  @override
  String get sourceUnsubscribe => 'ګډون نه کول';

  @override
  String get sourcePickAnother => 'بله سرچینه غوره کړئ';

  @override
  String get sourceOpenExtensions => 'توسیعونه خلاص کړئ';

  @override
  String get sourceNoticesEmpty => 'تراوسه د خوشې کولو خبرتیاوې نشته';

  @override
  String get sourceNoticesEmptyMessage =>
      'ستاسو د ګډون شوي سرلیکونو څخه نوي قسطونه او فصلونه دلته ښودل کیږي';

  @override
  String get sourceOpenTitle => 'سرلیک خلاص کړئ';

  @override
  String get extensionsLoading => 'تمدیدونه پورته کول…';

  @override
  String get updateWhatsNew => 'څه نوي دي';

  @override
  String get updateLater => 'وروسته';

  @override
  String get updateSkipVersion => 'دا نسخه پریږدئ';

  @override
  String get updatePreparing => 'چمتو کول…';

  @override
  String get updateDownloading => 'کښته کول';

  @override
  String get updateInstalling => 'نصب کول…';

  @override
  String updateSizeOf(String done, String total) {
    return '$done د $total';
  }

  @override
  String updateSpeed(String speed) {
    return '$speed/s';
  }

  @override
  String updateReleased(String date) {
    return 'خپور شوی $date';
  }

  @override
  String get updateNoAsset => 'دا خپرونه ستاسو د آلې لپاره هیڅ ډاونلوډ نلري';

  @override
  String get updateUpToDate => 'تاسو په وروستي نسخه کې یاست';

  @override
  String get updateIosHint =>
      'د iOS جوړونه په اپل سټور کې ندي. د خوشې پاڼې څخه .ipa واخلئ او د AltStore یا SideStore سره یې سایډلوډ کړئ';

  @override
  String get updateOpenedBrowser => 'خپل براوزر چیک کړئ';

  @override
  String get updateTryAgain => 'بیا هڅه وکړئ';

  @override
  String get settingsNotifications => 'خبرتیاوې';

  @override
  String get settingsNotificationsDesc =>
      'ستاسو د لیستونو، نوي قسطونو او فصلونو لپاره خبرتیاوې، او د تبصرو ځوابونه';

  @override
  String get settingsAboutUpdates => 'په اړه او تازه معلومات';

  @override
  String get settingsAboutUpdatesDesc =>
      'د اپلیکیشن تازه کول، نسخه، لاګونه، لینکونه او ملاتړ';

  @override
  String get settingsGroupAccount => 'ستاسو حساب';

  @override
  String get settingsGroupContent => 'منځپانګه';

  @override
  String get settingsGroupApp => 'اپلیکیشن';

  @override
  String get settingsAnimeDesc =>
      'پلیر ، فرعي سرلیکونه ، پریښودل ، د قسط لیست او د پیښې توضیحات';

  @override
  String get settingsMangaDesc =>
      'د لوستونکي حالت، کنټرولونه، ښودنه او د څپرکي تعقیب';

  @override
  String get settingsNovelDesc => 'متن، د پاڼې بدلول، ژباړه او په لوړ غږ لوستل';

  @override
  String get settingsLocalPlay => 'محلي لوبه';

  @override
  String get settingsLocalPlayDesc =>
      'فایلونه، فولډرونه، د شبکې جریان او تورینټ پلی کړئ، یا یو کتاب خلاص کړئ';

  @override
  String get settingsLocalPlayVideo => 'ویډیو';

  @override
  String get settingsLocalPlayBooks => 'کتابونه';

  @override
  String get settingsWatchSections => 'برخې';

  @override
  String get settingsSectionLists => 'د قسطونو او فصلونو لیست';

  @override
  String get settingsSectionProgress => 'د پرمختګ تعقیب';

  @override
  String get updateChannelDesc =>
      'باثباته ازمول شوی خوشې کول دي. پری ریلیز او الفا ډیر ژر نوي ب featuresې ترلاسه کوي مګر ممکن مات شي';

  @override
  String get checkNowDesc => 'سمدلاسه د نوي نسخې لپاره وګورئ';

  @override
  String get generalSectionBasics => 'ژبه او چلند';

  @override
  String get generalSectionSecurity => 'امنیت';

  @override
  String get generalSectionPrivacy => 'محرمیت';

  @override
  String get secPlayerPlayback =>
      'د ډیفالټ سرعت ، اتومات پلی کول ، ویډیو فټ ، سمت او په عکس کې عکس';

  @override
  String get secPlayerSkip => 'پرانیستې، پای او بیاکتنې په اوتومات ډول پریږدئ';

  @override
  String get secPlayerControls =>
      'اشارو ته سوائپ کړئ، ونیسئ او ټایپ کړئ او مخکتنه وغواړئ';

  @override
  String get secPlayerSubtitles => 'ژبې، بڼه او فرعي سرلیکونه وړاندې کول';

  @override
  String get secPlayerShaders => 'د انیمي لوړوالی او ستاسو خپل سیډر';

  @override
  String get secPlayerEngine =>
      'ډیکوډر، ویډیو او آډیو تولید، بفرینګ. یوازې دا بدل کړئ که چیرې پلے بیک ستونزې ولري';

  @override
  String get secPlayerMpv => 'mpv.conf، سکریپټ او پرمختللی ټونینګ';

  @override
  String get secAnimeList => 'ډکونکي قسطونه او نه لیدل شوي تمبیلونه';

  @override
  String get secProgress =>
      'کله چې ستاسو لید یا لوستل پرمختګ ستاسو لیست کې خوندي کیږي';

  @override
  String get secAnimeDetails =>
      'د قسط سرلیکونه، تمبیلونه او لنډیز له کوم ځای څخه راځي';

  @override
  String get secReaderReading =>
      'د لوستلو حالت، د پاڼې بدلول، زوم او راتلونکی فصل';

  @override
  String get secReaderControls => 'زونونه ، حجم کیلي او اتومات سکرول ټایپ کړئ';

  @override
  String get secReaderDisplay =>
      'پس منظر، روښانتیا، بشپړ سکرین او د پاڼې شمیره';

  @override
  String get secNovelText => 'فونټ، اندازه، فاصله، حاشیه او د مخ بدلول';

  @override
  String get secNovelTranslate => 'د لوستلو پرمهال فصلونه وژباړئ';

  @override
  String get secNovelSpeech => 'په لوړ غږ د لوستلو لپاره غږ، سرعت او پیچ';

  @override
  String get secNotifyAbout => 'غوره کړئ چې کوم ډول فعالیت خبرتیا لیږي';

  @override
  String get layoutTitle => 'ترتیب';

  @override
  String get layoutDesc => 'په بارونو کې تڼۍ غوره کړئ، حرکت وکړئ او پټ کړئ';

  @override
  String get layoutHint =>
      'د حرکت کولو لپاره تڼۍ کش کړئ (لومړی په ټچ سکرین کې ونیسئ). د پرې کولو، حرکت کولو یا پټولو لپاره یو ټایپ کړئ';

  @override
  String layoutDropInto(String zone) {
    return 'دننه کېږدئ: $zone';
  }

  @override
  String layoutCutting(String name) {
    return 'حرکت کول $name. د ځای په ځای کولو لپاره د پیسټ تڼۍ فشار ورکړئ';
  }

  @override
  String get layoutTitleFixed => 'عنوان';

  @override
  String get layoutZoneTopStart => 'پورته بار، د سرلیک څخه مخکې';

  @override
  String get layoutZoneTopEnd => 'پورته بار، د سرلیک وروسته';

  @override
  String get layoutZoneBottomStart => 'لاندې بار، کیڼ اړخ ته';

  @override
  String get layoutZoneBottomEnd => 'لاندې بار، ښي';

  @override
  String get layoutZoneSecondRow => 'پټ: په نورمال لید کې دوهم قطار';

  @override
  String get layoutZoneOverflow => 'پټ: په ډیر مینو کې';

  @override
  String get layoutEmptyZone => 'دلته تڼۍ وغورځوئ';

  @override
  String get layoutCut => 'کټ';

  @override
  String get layoutPaste => 'دلته پیسټ کړئ';

  @override
  String get layoutHide => 'پټول';

  @override
  String layoutMoveTo(String zone) {
    return '$zone ته لاړ شه';
  }

  @override
  String get layoutReset => 'ډیفالټ ته بیا تنظیم کړئ';

  @override
  String get layoutMore => 'نور';

  @override
  String get sourceWhyAction => 'ولې نه خبرتیا؟';

  @override
  String get sourceWhyStatus => 'حالت';

  @override
  String get sourceWhyLastCheck => 'وروستی چک شوی';

  @override
  String get sourceWhyNever => 'تر اوسه نه';

  @override
  String get sourceWhyNextCheck => 'بل چک';

  @override
  String get sourceWhyNewest => 'په سرچینه کې تازه';

  @override
  String get sourceWhyProgress => 'ستاسو پرمختګ';

  @override
  String get sourceWhyListStatus => 'د لیست حالت';

  @override
  String get sourceWhyFailures => 'په یوه قطار کې ناکامه چکونه';

  @override
  String get sourceWhyLastRelease => 'وروستی نوی خپور شو';

  @override
  String get sourceWhyVerdictNew =>
      'یو نوی ریلیز دلته څرګندیږي هرڅومره ژر چې سرچینه یې لیست کړي او راتلونکی چیک پرمخ ځي.';

  @override
  String get sourceWhyVerdictAhead =>
      'سرچینه لا دمخه ستاسو د پرمختګ څخه مخکې ده، نو تاسو ته یو ځل د هغې په اړه ویل شوي. د راتلونکي خبرتیا ترلاسه کولو لپاره یې ولولئ یا وګورئ.';

  @override
  String get sourceWhyVerdictSkipped =>
      'دا سرلیک د پورته مقرراتو لخوا پریښودل شوی. دوی د خبرتیا تنظیماتو کې بدل کړئ، یا په هر حال کې د چلولو لپاره اوس چیک وکاروئ.';

  @override
  String get sourceWhyVerdictBroken =>
      'سرچینې ته نشي رسیدلی یا لیرې شوی دی، نو هیڅ شی نه چک کیږي.';

  @override
  String get sourceWhyVerdictMuted => 'دا ګډون خاموش دی.';

  @override
  String get externalPlayerTitle => 'بل ځای خلاص جریان';

  @override
  String get externalCopyUrl => 'د جریان لینک کاپي کړئ';

  @override
  String get externalCopied => 'د جریان لینک کاپي شوی';

  @override
  String get externalChooser => 'په بل اپلیکیشن کې خلاص کړئ';

  @override
  String get externalVlc => 'په VLC کې خلاص کړئ';

  @override
  String get externalMpv => 'په mpv کې خلاص کړئ';

  @override
  String get externalWebVideoCast => 'د ویب ویډیو کاسټ';

  @override
  String get castViaAppHint => 'جریان د ویب ویډیو کاسټ ایپ ته واستوئ';

  @override
  String get externalFailed => 'جریان خلاص نشو. ایا لوبغاړی نصب شوی؟';

  @override
  String get addonInstalled => 'نصب شوی';

  @override
  String get loadFailedActivity => 'فعالیت نشي پورته کولی';

  @override
  String get loadFailedFavourites => 'د خوښې ډکول نشو کولی. بیا هڅه وکړئ';

  @override
  String get loadFailedStats => 'احصایې نشي پورته کولی';

  @override
  String get loadFailedReplies => 'ځوابونه نشي پورته کولی';

  @override
  String get cantBeUndone => 'دا نه شي ختمېدای.';

  @override
  String get searchTags => 'ټګونه وپلټئ';

  @override
  String get spoilerTapToView => 'سپوئلر، د لیدلو لپاره ټایپ کړئ';

  @override
  String get mediaVideo => 'ویډیو';

  @override
  String get notificationSomeone => 'یو څوک';

  @override
  String get notificationATitle => 'یو سرلیک';

  @override
  String get notificationAddedDetail => 'AniList ته اضافه شوی';

  @override
  String get updateNoReleases => 'هیڅ ریلیز ونه موندل شو';

  @override
  String get updateInvalidResponse => 'ناسم تازه ځواب';

  @override
  String anilistRateLimited(String seconds) {
    return 'AniList rate limit reached. Try again in $seconds seconds.';
  }

  @override
  String get commentsRateLimited => 'نرخ محدود دی';

  @override
  String get commentsConnectFailed => 'په نښلولو کې پاتې راغلی';

  @override
  String get dnsNoRecords => 'هیڅ A ریکارډ بیرته نه دی راغلی';

  @override
  String get importTokenRejected => 'ټوکن رد شو';

  @override
  String get developerRoleLead => 'مخکښ جوړونکی';

  @override
  String get developerRoleModerator => 'د ګډوډ منځګړیتوب';

  @override
  String extensionManagerTitle(String type) {
    return '$type مدیر';
  }

  @override
  String extensionsOfType(String type) {
    return '$type توسیع';
  }

  @override
  String extensionSettingsTitle(String name) {
    return '$name ترتیبات';
  }

  @override
  String extensionNoSettings(String name) {
    return '$name هیڅ ترتیبات نه وړاندې کوي.';
  }

  @override
  String notificationAired(String episode, String title) {
    return 'د $title برخه $episode خپره شوه';
  }

  @override
  String notificationAiredDetail(String episode) {
    return 'قسط $episode خپور شو';
  }

  @override
  String notificationAdded(String title) {
    return '$title AniList ته اضافه شو';
  }

  @override
  String updateNotFound(String message) {
    return 'د تازه کولو سرور دا خوشې نشي موندلی: $message';
  }

  @override
  String get installStepJre => 'جاوا چلولو وخت';

  @override
  String get installStepCore => 'د چلولو کور';

  @override
  String installStepsProgress(int current, int total) {
    return 'ګام $current د $total';
  }

  @override
  String get stepChecking => 'چک کول…';

  @override
  String get stepUpToDate => 'تر نیټې پورې';

  @override
  String stepUpToDateWith(String detail) {
    return 'تر نیټې · $detail';
  }

  @override
  String get stepWillInstall => 'نصب به شي';

  @override
  String get stepWillUpdate => 'تازه به شي';

  @override
  String stepWillUpdateTo(String version) {
    return '$version ته به تازه شي';
  }

  @override
  String get stepInstalled => 'نصب شوی';

  @override
  String get stepNotNeeded => 'دلته اړتیا نشته';

  @override
  String get stepFailed => 'ناکام شو';

  @override
  String stepFailedWith(String reason) {
    return 'ناکام شوی: $reason';
  }

  @override
  String get installNeedsRuntime =>
      'دا د جاوا رن ټایم او شریک شوي رن ټایم کور پرمخ ځي. دوی لومړی نصب شوي، او تازه شوي که دوی بدل شي.';

  @override
  String get installRuntimeNewer =>
      'د چلولو وخت چې دا مدیر پرمخ ځي یو تازه دی.';

  @override
  String get removeJvmTitle => 'د جاوا چلولو وخت لرې کړئ؟';

  @override
  String get removeJvmMessage =>
      'د ډیسټاپ توسیع مدیران تر هغه وخته پورې کار ودروي چې دا بیا نصب شي. دا بل ځل بیا ډاونلوډ کیږي کله چې تاسو یو نصب یا خلاص کړئ.';

  @override
  String get runtimePreparing => 'د چلولو وخت چمتو کول…';

  @override
  String get calendarAll => 'ټول';

  @override
  String get calendarAnime => 'انیم';

  @override
  String get calendarManga => 'منګا';

  @override
  String get readerCloudflare => 'په براوزر کې خلاص کړئ (Cloudflare چیک)';

  @override
  String get badgeBoardHint =>
      'د لومړي کارت په یوه کونج کې یو بیج کش کړئ، یا د هغې د حرکت کولو لپاره مخکې له مخکې یو بیج کش کړئ. بیجونه ځایونه بدلوي، نو هیڅ کله هم نه تیریږي. د دې د فعال یا بندولو لپاره لاندې بیج ټایپ کړئ.';

  @override
  String get unreadCounter => 'نه لوستل شوی کاونټر';

  @override
  String get settingsShortcuts => 'د کیبورډ شارټ کټونه';

  @override
  String get settingsShortcutsDesc => 'هر کلی وګورئ، بدل کړئ او بند کړئ';

  @override
  String get shortcutGroupApp => 'اپلیکیشن';

  @override
  String get shortcutGroupPlayer => 'ویډیو پلیر';

  @override
  String get shortcutGroupReader => 'لوستونکی';

  @override
  String get shortcutsEnableApp => 'د اپلیکیشن شارټ کټونه';

  @override
  String get shortcutsEnablePlayer => 'د لوبغاړو شارټ کټ';

  @override
  String get shortcutsEnableReader => 'د لوستونکي لنډیز';

  @override
  String get shortcutsEnableDesc => 'په دې ګروپ کې هر کلید فعال یا بند کړئ';

  @override
  String get shortcutNotSet => 'ټاکل شوی نه دی';

  @override
  String get shortcutAddKey => 'یو کیلي اضافه کړئ';

  @override
  String get shortcutResetOne => 'ډیفالټ ته بیا تنظیم کړئ';

  @override
  String get shortcutResetAll => 'ټول شارټ کټونه بیا تنظیم کړئ';

  @override
  String get shortcutResetAllDesc => 'هر کلی بیرته خپل ډیفالټ ته واچوئ';

  @override
  String get shortcutPress => 'هغه کیلي یا ترکیب فشار کړئ چې تاسو یې غواړئ';

  @override
  String get shortcutPressHint =>
      'هر ترکیب کولی شي یوازې په یوه عمل پورې اړه ولري ، نو د یو اخیستل دا حرکت کوي.';

  @override
  String get shortcutSeekPercent => 'د ویډیو یوې نقطې ته لاړ شئ';

  @override
  String get shortcutSeekPercentKeys => '0 - 9';

  @override
  String get shortcutAppBack => 'بیرته لاړ شه';

  @override
  String get shortcutAppFullscreen => 'بشپړ سکرین بدل کړئ';

  @override
  String get shortcutAppGlass => 'د شیشې حالت بدل کړئ';

  @override
  String get shortcutAppMaterialYou => 'د موادو ته بدلون ورکړئ';

  @override
  String get shortcutAppDark => 'تیاره حالت بدل کړئ';

  @override
  String get shortcutAppOled => 'OLED تور بدل کړئ';

  @override
  String get shortcutAppSearch => 'لټون خلاص کړئ';

  @override
  String get shortcutAppSettings => 'ترتیبات خلاص کړئ';

  @override
  String get shortcutAppDownloads => 'ډاونلوډونه خلاص کړئ';

  @override
  String get shortcutAppNotifications => 'خبرتیاوې خلاصې کړئ';

  @override
  String get shortcutAppIncognito => 'انکګنیټو ټګل کړئ';

  @override
  String get shortcutAppShortcuts => 'د کیبورډ شارټ کټونه وښایاست';

  @override
  String get shortcutPlayerPlayPause => 'لوبه وکړئ یا وقفه وکړئ';

  @override
  String get shortcutPlayerSeekForward => 'مخ په لټه';

  @override
  String get shortcutPlayerSeekBack => 'بیرته لټول';

  @override
  String get shortcutPlayerSeekForwardLong => 'د 30 ثانیو په لټه کې شئ';

  @override
  String get shortcutPlayerSeekBackLong => '30 ثانیې بیرته وغواړئ';

  @override
  String get shortcutPlayerFrameForward => 'بل چوکاټ';

  @override
  String get shortcutPlayerFrameBack => 'مخکینی چوکاټ';

  @override
  String get shortcutPlayerVolumeUp => 'حجم پورته کړئ';

  @override
  String get shortcutPlayerVolumeDown => 'حجم ښکته کړئ';

  @override
  String get shortcutPlayerMute => 'خاموش';

  @override
  String get shortcutPlayerFullscreen => 'بشپړ سکرین';

  @override
  String get shortcutPlayerNext => 'راتلونکی قسط';

  @override
  String get shortcutPlayerPrevious => 'مخکینۍ برخه';

  @override
  String get shortcutPlayerSkip => 'تعارف یا پای پریږدئ';

  @override
  String get shortcutPlayerPanel => 'د قسطونو لیست';

  @override
  String get shortcutPlayerSpeedUp => 'ګړندی پلی بیک';

  @override
  String get shortcutPlayerSpeedDown => 'ورو پلی بیک';

  @override
  String get shortcutPlayerSpeedReset => 'نورمال سرعت';

  @override
  String get shortcutPlayerSubtitleToggle => 'فرعي سرلیکونه آن یا بند';

  @override
  String get shortcutPlayerSubtitleCycle => 'بل فرعي سرلیک ټریک';

  @override
  String get shortcutPlayerAudioCycle => 'راتلونکی آډیو ټریک';

  @override
  String get shortcutPlayerStreamCycle => 'بل جریان';

  @override
  String get shortcutPlayerFit => 'د ویډیو فټ بدل کړئ';

  @override
  String get shortcutReaderRight => 'پاڼه ښي خوا ته';

  @override
  String get shortcutReaderLeft => 'پاڼه کیڼ اړخ ته';

  @override
  String get shortcutReaderNextPage => 'بل مخ';

  @override
  String get shortcutReaderPreviousPage => 'مخکینۍ پاڼه';

  @override
  String get shortcutReaderControls => 'کنټرولونه وښایاست یا پټ کړئ';

  @override
  String get shortcutReaderNextChapter => 'بل څپرکی';

  @override
  String get shortcutReaderPreviousChapter => 'مخکینی څپرکی';

  @override
  String shortcutTaken(String action) {
    return 'له $action څخه اخیستل شوی';
  }

  @override
  String get incognitoTurnedOn => 'پټ حالت فعال دی';

  @override
  String get incognitoTurnedOff => 'پټ حالت بند دی';

  @override
  String get onHoldAnime => 'د انیمی ساتل';

  @override
  String get onHoldManga => 'منګا ودروئ';

  @override
  String get droppedAnime => 'غورځول شوي anime';

  @override
  String get droppedManga => 'منګا غورځیدلی';

  @override
  String get generalSectionDesktop => 'ډیسټاپ';

  @override
  String get closeAction => 'کله چې کړکۍ وتړل شي';

  @override
  String get closeActionQuit => 'اپلیکیشن پریږدئ';

  @override
  String get closeActionWhenBusy =>
      'په ټری کې چلولو ته دوام ورکړئ پداسې حال کې چې یو څه روان وي';

  @override
  String get closeActionAlways => 'تل په ټری کې چلولو ته دوام ورکړئ';

  @override
  String get gamepadNav => 'د لوبې پیډ نیویګیشن';

  @override
  String get gamepadNavDesc =>
      'د اپلیکیشن شاوخوا حرکت وکړئ او لوبغاړی د لوبې کنټرولر سره کنټرول کړئ';

  @override
  String get trayShow => 'Dartotsu ښودل';

  @override
  String get trayQuit => 'پریږده';

  @override
  String get trayIdle => 'هیڅ نه چلیږي';

  @override
  String trayDownloading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'د $count توکي ډاونلوډ کول',
      one: 'ډاونلوډ کول $count توکي',
    );
    return '$_temp0';
  }

  @override
  String get traySyncing => 'ستاسو لیستونه همغږي کول';

  @override
  String get trayUpdating => 'د اپلیکیشن تازه کول';

  @override
  String get trayPlaying => 'په کوچنۍ کړکۍ کې لوبې کول';

  @override
  String get traySearch => 'لټون';

  @override
  String get trayPauseDownloads => 'ډاونلوډونه ودروي';

  @override
  String get trayResumeDownloads => 'ډاونلوډونه بیا پیل کړئ';

  @override
  String get playerDownloadTitle => 'د پلیر ډاونلوډ کول';

  @override
  String get playerDownloadBody =>
      'Dartotsu خپل ویډیو انجن یو ځل راوړي. پلی بیک ژر تر ژره پیل کیږي کله چې دا چمتو وي.';

  @override
  String get playerDownloadStarting => 'ډاونلوډ پیل کول…';

  @override
  String get playerDownloadFailedTitle => 'لوبغاړی نشي ترلاسه کولی';

  @override
  String get playerDownloadFailedBody =>
      'خپل پیوستون وګورئ او بیا هڅه وکړئ. ډاونلوډ په هغه ځای کې راپورته کیږي چیرې چې ودریږي.';

  @override
  String get playerDownloadRetry => 'بیا هڅه وکړئ';

  @override
  String get playerDownloadCopy => 'کاپي توضیحات';

  @override
  String get removePlayerTitle => 'لوبغاړی لرې کړئ؟';

  @override
  String get removePlayerMessage =>
      'ویډیو نشي پلی کولی تر هغه چې پلیر بیا ډاونلوډ شوی نه وي.';

  @override
  String get trailerFailed =>
      'دلته ټریلر نشي پلی کولی، په براوزر کې یې پرانیزئ';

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
