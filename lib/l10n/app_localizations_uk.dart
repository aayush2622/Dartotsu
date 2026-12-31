// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appName => 'Dartotsu';

  @override
  String get appTagline =>
      'НОВИЙ найкращий застосунок\nдля відстеження аніме й манги';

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
  String get loadMore => 'Завантажити ще';

  @override
  String get login => 'Увійти';

  @override
  String get continueAsGuest => 'Продовжити як гість';

  @override
  String get getStarted => 'Почати';

  @override
  String get loginWithToken => 'Увійти за токеном';

  @override
  String get pasteTokenHint => 'Встав свій токен доступу';

  @override
  String loginTo(String service) {
    return 'Вхід у $service';
  }

  @override
  String get settings => 'Налаштування';

  @override
  String get account => 'Акаунт';

  @override
  String get about => 'Про застосунок';

  @override
  String get language => 'Мова';

  @override
  String get animationSpeed => 'Анімації';

  @override
  String get animationSpeedDesc =>
      'Швидкість переходів та ефектів появи в застосунку';

  @override
  String get animationSpeedOff => 'Вимк.';

  @override
  String extension(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Розширення',
      one: 'Розширення',
    );
    return '$_temp0';
  }

  @override
  String get unknownSource => 'Невідоме джерело';

  @override
  String get install => 'Встановити';

  @override
  String get update => 'Оновити';

  @override
  String get uninstall => 'Видалити';

  @override
  String get updateInstallCancelled =>
      'Встановлення скасовано. Якщо Android написав, що застосунок конфліктує з встановленим, то підпис відрізняється: спершу видали поточну версію, потім встанови оновлення';

  @override
  String updateInstallFailed(String error) {
    return 'Не вдалося оновити: $error';
  }

  @override
  String get appLock => 'Блокування застосунку';

  @override
  String get appLockDesc =>
      'Питати код, коли застосунок відкривається або повертається через певний час';

  @override
  String get appLockBiometric => 'Розблокування за допомогою біометрії';

  @override
  String get appLockBiometricDesc =>
      'Використовуйте відбиток пальця або обличчя замість того, щоб вводити пароль';

  @override
  String get appLockBiometricReason => 'Розблокувати Дартоцу';

  @override
  String get appLockDelay => 'Блокування під час простою';

  @override
  String get appLockDelayAlways => 'Завжди';

  @override
  String get appLockDelayNever => 'Ніколи';

  @override
  String appLockDelayAfter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилин',
      one: '1 хвилина',
    );
    return 'після $_temp0';
  }

  @override
  String get appLockUseBiometric => 'Використовуйте біометрію';

  @override
  String get appLockUnlock => 'Введи код';

  @override
  String get appLockWrong => 'Невірний код';

  @override
  String appLockWait(String seconds) {
    return 'Забагато спроб, зачекай $seconds с';
  }

  @override
  String get appLockNew => 'Придумай код';

  @override
  String get appLockNewHint => 'Від 4 до 8 цифр';

  @override
  String get appLockConfirm => 'Введи ще раз';

  @override
  String get appLockMismatch => 'Коди не збігаються';

  @override
  String get appLockOn => 'Код встановлено';

  @override
  String get appLockRemoveTitle => 'Введи код, щоб вимкнути блокування';

  @override
  String get installFailed => 'Не вдалося встановити';

  @override
  String get updateFailed => 'Не вдалося оновити';

  @override
  String extensionUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Доступні оновлення $count',
      one: 'Доступне 1 оновлення',
    );
    return '$_temp0';
  }

  @override
  String get updateAll => 'Оновити все';

  @override
  String extensionsUpdated(int done, int total) {
    return '$done з $total розширень оновлено';
  }

  @override
  String get updateConflictTitle => 'Оновлення не встановлено';

  @override
  String updateConflictBody(String names) {
    return '$names не вдалося встановити поверх існуючої версії. Зазвичай це означає, що інстальована копія підписана інакше. Видалити його та встановити нову версію?';
  }

  @override
  String get updateConflictAction => 'Видаліть і перевстановіть';

  @override
  String get noSourceSettings => 'У джерела немає налаштувань';

  @override
  String get addPluginRepository => 'Додати репозиторій плагінів';

  @override
  String get pluginIndexUrlHint => 'URL індексу плагінів';

  @override
  String get addRepository => 'Додати репозиторій';

  @override
  String get importRepositoryFile => 'Імпортувати файл';

  @override
  String get pluginRepoUpdated => 'Репозиторій плагінів оновлено';

  @override
  String get pluginRepoUpdateFailed =>
      'Не вдалося оновити репозиторій плагінів';

  @override
  String get ok => 'Ок';

  @override
  String get cancel => 'Скасувати';

  @override
  String get yes => 'Так';

  @override
  String get no => 'Ні';

  @override
  String get save => 'Зберегти';

  @override
  String get reset => 'Скинути';

  @override
  String get clear => 'Очистити';

  @override
  String get test => 'Тест';

  @override
  String get testing => 'Тестуємо…';

  @override
  String get resolving => 'Визначаємо…';

  @override
  String get none => 'Немає';

  @override
  String get selectMediaService => 'Обери медіасервіс';

  @override
  String get manageServices => 'Медіа послуги';

  @override
  String get manageServicesDesc =>
      'Змініть порядок служб і виберіть, які з них відображатимуться в панелі вибору';

  @override
  String get manageServicesHint =>
      'Перетягніть, щоб змінити порядок, вимкніть ті, які не використовуєте';

  @override
  String get pickColor => 'Обери колір';

  @override
  String get colorPickerCustom => 'Свій';

  @override
  String get colorPickerTransparent => 'Прозорий';

  @override
  String get ltr => 'Зліва направо';

  @override
  String get searchSettings => 'Пошук у налаштуваннях';

  @override
  String nothingMatches(String query) {
    return 'Нічого не знайдено за «$query»';
  }

  @override
  String searchCategory(String category) {
    return 'Пошук: $category';
  }

  @override
  String get settingsAppearance => 'Вигляд';

  @override
  String get settingsAppearanceDesc => 'Тема, кольори, скляний режим';

  @override
  String get settingsGeneral => 'Загальні';

  @override
  String get settingsGeneralDesc => 'Мова та поведінка';

  @override
  String get settingsNetwork => 'Мережа';

  @override
  String get settingsNetworkDesc => 'User agent, certificates, DNS and proxy';

  @override
  String get settingsAccountDesc => 'Сервіс трекінгу та вхід';

  @override
  String get settingsUpdates => 'Оновлення';

  @override
  String get amoledBlack => 'AMOLED-чорний';

  @override
  String get amoledBlackDesc => 'Чисто чорні поверхні в темному режимі';

  @override
  String get immersiveMode => 'Immersive mode';

  @override
  String get immersiveModeDesc =>
      'Hide the system bars across the app. Swipe from an edge to show them';

  @override
  String get glassMode => 'Скляний режим';

  @override
  String get glassModeDesc => 'Матове скло поверх обкладинок твоєї бібліотеки';

  @override
  String get shelfFrame => 'Рамка навколо секцій';

  @override
  String get shelfFrameDesc =>
      'Показувати картку під кожною полицею або лишити рядки просто на сторінці';

  @override
  String get settingsExtensionsDesc =>
      'Менеджери джерел, репозиторії та опції розширень';

  @override
  String get settingsAddons => 'Доповнення';

  @override
  String get customPath => 'Свій шлях сховища';

  @override
  String get stories => 'оповідання';

  @override
  String get watchOrder => 'Слідкуйте за порядком';

  @override
  String get watchOrderOpenSite => 'Відкрити на chiaki.site';

  @override
  String get watchOrderUnavailable =>
      'Для цього заголовка не знайдено порядку перегляду';

  @override
  String get watchOrderOpenFailed => 'Не вдалося відкрити цю назву';

  @override
  String get watchOrderCurrent => 'Ви тут';

  @override
  String get watchOrderCredit => 'Дивіться замовлення на chiaki.site';

  @override
  String get customPathDesc =>
      'Де зберігаються дані застосунку. Довге натискання скидає';

  @override
  String get selectDirectory => 'Обрати теку';

  @override
  String get differentCacheManager => 'Альтернативний кеш зображень';

  @override
  String get differentCacheManagerDesc =>
      'Використовувати інший менеджер кешу для зображень';

  @override
  String get settingsSync => 'Налаштування синхронізації';

  @override
  String get settingsSyncDesc =>
      'Зберігайте налаштування однаковими на кожному пристрої. Вони зберігаються в приватному gist у вашому обліковому записі GitHub';

  @override
  String get settingsSyncSwitch => 'Синхронізувати при зміні';

  @override
  String get settingsSyncModeGithub => 'GitHub';

  @override
  String get settingsSyncSignIn => 'Увійдіть за допомогою GitHub';

  @override
  String get settingsSyncToken => 'Використовуйте особистий маркер доступу';

  @override
  String get settingsSyncTokenDesc =>
      'Створіть його на github.com/settings/tokens лише з дозволом на суть';

  @override
  String get settingsSyncTokenField => 'Токен';

  @override
  String settingsSyncSignedIn(Object user) {
    return 'Ви ввійшли як $user';
  }

  @override
  String get settingsSyncSignOut => 'Вийти';

  @override
  String get settingsSyncSignInFailed => 'Не вдалося ввійти в GitHub';

  @override
  String get dcSampleWatching => 'Дивлячись';

  @override
  String get dcSampleReading => 'Читання';

  @override
  String get dcSampleBrowsing => 'Перегляд';

  @override
  String get dcSampleLive => 'Прямо зараз';

  @override
  String get dcLiveNothing =>
      'Зараз нічого не відображається. Відкрийте заголовок, почніть епізод або розділ, і він з’явиться тут.';

  @override
  String get dcMemberList => 'У списку учасників';

  @override
  String get dcSignOut => 'Вийти';

  @override
  String get dcConnect => 'Підключіть Discord';

  @override
  String get dcConnectDesc =>
      'Відкриває сторінку авторизації Discord і додає Dartotsu у розділі Авторизовані програми. Discord просить оновити вашу присутність. Зберігається лише маркер оновлення, а не маркер вашого облікового запису.';

  @override
  String get dcConnectFailed => 'Не вдалося підключити Discord';

  @override
  String get dcConnectedSnack => 'Discord підключено';

  @override
  String get dcDisconnect => 'Відключити';

  @override
  String get dcDisconnectedSnack => 'Discord відключено';

  @override
  String get dcUseToken => 'Замість цього використовуйте маркер';

  @override
  String get dcRouteDesktop => 'Через настільну програму Discord';

  @override
  String get dcRouteHeadless => 'Через свій обліковий запис';

  @override
  String get dcRouteGateway => 'Через свій акаунт, live';

  @override
  String get dcRouteLinked => 'Підключений додаток';

  @override
  String get dcRouteNone => 'Не підключено';

  @override
  String get dcStatusNeedsToken =>
      'Потрібен жетон Discord. Підключення програми не встановлює ваш онлайн-статус.';

  @override
  String get dcAccountOnly => 'Потрібен вхід в обліковий запис';

  @override
  String get dcStatusSection => 'Статус';

  @override
  String get dcControlStatus => 'Контролюйте мій статус';

  @override
  String get dcControlStatusDesc =>
      'Підтримує живий зв’язок із Discord, коли Rich Presence увімкнено, щоб Дартоцу міг установити ваш статус.';

  @override
  String get dcStatusOnline => 'Онлайн';

  @override
  String get dcStatusIdle => 'Бездіяльність';

  @override
  String get dcStatusDnd => 'Не турбувати';

  @override
  String get dcStatusInvisible => 'Невидимий';

  @override
  String get dcCustomStatus => 'Спеціальний статус';

  @override
  String get dcCustomStatusHint => 'що ти задумав';

  @override
  String get dcActivitySection => 'діяльність';

  @override
  String get dcShowWatching => 'Показувати під час перегляду';

  @override
  String get dcShowReading => 'Показувати під час читання';

  @override
  String get dcListening => 'Слухання';

  @override
  String get dcCompeting => 'Змагаючись';

  @override
  String get dcActivityName => 'Назва діяльності';

  @override
  String get dcNameApp => 'Dartotsu';

  @override
  String get dcNameTitle => 'Назва';

  @override
  String get dcNameCustom => 'Custom';

  @override
  String get dcCustomNameHint => 'Ім\'я показано після \"Перегляд\"';

  @override
  String get dcStatusText => 'Текст статусу';

  @override
  String get dcStatusTextDesc =>
      'Що відображається в списку учасників біля вашого імені';

  @override
  String get dcDisplayName => 'Ім\'я';

  @override
  String get dcDisplayState => 'Держава';

  @override
  String get dcDisplayDetails => 'Подробиці';

  @override
  String get dcTextSection => 'текст';

  @override
  String get dcDetails => 'Верхня лінія';

  @override
  String get dcState => 'Підсумок';

  @override
  String get dcTemplateHint => 'Empty використовує значення за замовчуванням';

  @override
  String get dcVariables => 'Торкніться, щоб вставити значення';

  @override
  String get dcImagesSection => 'Зображення';

  @override
  String get dcLargeImage => 'Велике зображення';

  @override
  String get dcLargeAuto => 'Авто';

  @override
  String get dcLargeCover => 'Обкладинка';

  @override
  String get dcLargeLogo => 'логотип';

  @override
  String get dcSmallImage => 'Мале зображення';

  @override
  String get dcSmallAuto => 'логотип';

  @override
  String get dcSmallNone => 'Жодного';

  @override
  String get dcTimerStyle => 'Стиль таймера';

  @override
  String get dcTimerAuto => 'Авто';

  @override
  String get dcTimerElapsed => 'Минув';

  @override
  String get dcTimerRemaining => 'Залишилося';

  @override
  String get dcButtonsSection => 'кнопки';

  @override
  String get dcButtonMedia => 'Посилання на назву';

  @override
  String get dcButtonApp => 'Посилання на Dartotsu';

  @override
  String get dcButtonCustom => 'Спеціальна кнопка';

  @override
  String get dcButtonLabel => 'Мітка';

  @override
  String get dcButtonUrl => 'Посилання';

  @override
  String get dcPrivacySection => 'Конфіденційність';

  @override
  String get dcPrivateText => 'Приватний текст';

  @override
  String get dcPrivateHint => 'Щось приватне';

  @override
  String get dcTokenWarning =>
      'Для входу використовується маркер вашого облікового запису. Правила Discord не рекомендують цього, тому використовуйте його на свій страх і ризик.';

  @override
  String get dcConnected => 'Підключено';

  @override
  String get dcConnection => 'Підключення';

  @override
  String get dcMethodDesktop => 'Настільний додаток Discord';

  @override
  String get dcMethodDesktopDesc =>
      'Використовується автоматично, коли більше нічого не підключено. Discord має бути відкритий на цьому комп’ютері.';

  @override
  String get dcMethodToken => 'Маркер облікового запису';

  @override
  String get dcInUse => 'У користуванні';

  @override
  String get dcRecommended => 'Рекомендовано';

  @override
  String dcSignedInAs(String name) {
    return 'Ви ввійшли як $name';
  }

  @override
  String get settingsSyncOn => 'Увімкнено';

  @override
  String get settingsSyncCustom => 'Custom';

  @override
  String get settingsSyncChangedHeader => 'Змінені налаштування';

  @override
  String get settingsSyncNoneChanged =>
      'Ви ще нічого з цього не змінили, тому немає нічого для синхронізації.';

  @override
  String get settingsSyncChangedOnly =>
      'Зберігаються лише налаштування, які ви змінили. Усе інше використовує стандартне значення на кожному пристрої. Піктограма хмари показує, що вже є на сервері.';

  @override
  String get settingsSyncOffCategory =>
      'Не синхронізується. Вони залишаються на цьому пристрої, а копія сервера залишається як є.';

  @override
  String get settingsSyncPartsNote =>
      'На пристрій. Якщо вимкнено, зберігається власна вартість кожного пристрою, тому телефон і телевізор можуть відрізнятися.';

  @override
  String get settingsSyncPartSubtitles => 'Розмір і кольори субтитрів';

  @override
  String get settingsSyncPartSubtitlesDesc =>
      'Розмір, вага, кольори та розташування';

  @override
  String get settingsSyncPartPictureColors => 'Кольори малюнка';

  @override
  String get settingsSyncPartPictureColorsDesc =>
      'Яскравість, контраст, насиченість, гама, відтінок і HDR';

  @override
  String get settingsSyncPartPalette => 'Кольори теми';

  @override
  String get settingsSyncPartPaletteDesc =>
      'Тема, акцентний колір і чорний OLED';

  @override
  String get settingsSyncCatOther => 'Дивитися, читати і послуги';

  @override
  String get settingsSyncTitles => 'Слідкуйте за прогресом і титулами';

  @override
  String settingsSyncTitlesCount(Object records, Object resume) {
    return '$records заголовки та $resume записи резюме на сервері';
  }

  @override
  String get settingsSyncTitlesNone => 'Ще нічого не завантажено';

  @override
  String get settingsSyncTitlesNote =>
      'Дивіться та читайте позиції, полицю резюме, локальні списки, закладки, виділення та параметри для кожного заголовка. Збіги джерел і потоки залишаються на кожному пристрої, оскільки вони залежать від ваших розширень. Назви завантажуються щонайбільше кожні 45 секунд.';

  @override
  String get settingsSyncConnect => 'Не підключено';

  @override
  String get settingsSyncConnectDesc =>
      'Увійдіть за допомогою GitHub, щоб зберегти свої налаштування однаковими на всіх пристроях.';

  @override
  String get settingsSyncFailedTitle => 'Помилка синхронізації';

  @override
  String get settingsSyncPaused => 'Призупинено';

  @override
  String get settingsSyncPausedDesc =>
      'Поки це вимкнено, нічого не завантажується чи завантажується.';

  @override
  String get settingsSyncUpToDate => 'В актуальному стані';

  @override
  String get settingsSyncRetry => 'Повторіть спробу';

  @override
  String get settingsSyncAccount => 'Обліковий запис GitHub';

  @override
  String get settingsSyncAccountDesc =>
      'Ваші дані переходять до приватної інформації у вашому обліковому записі.';

  @override
  String get settingsSyncWaiting => 'Чекаємо на ваше схвалення на GitHub';

  @override
  String get settingsSyncCopyCode => 'Торкніться коду, щоб скопіювати його';

  @override
  String get settingsSyncCancel => 'Скасувати';

  @override
  String get settingsSyncStatSettings => 'Налаштування';

  @override
  String get settingsSyncStatTitles => 'Титули';

  @override
  String get settingsSyncStatShelf => 'Резюме';

  @override
  String settingsSyncUploaded(Object time, Object device) {
    return 'Завантажено $time з $device';
  }

  @override
  String settingsSyncChanged(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count змінено',
      one: '1 змінено',
      zero: 'Ще нічого не змінилося',
    );
    return '$_temp0';
  }

  @override
  String get settingsSyncSecrets => 'Облікові записи та паролі';

  @override
  String get settingsSyncSecretsDesc =>
      'Синхронізуйте свої входи (AniList, MAL, Kitsu, Simkl, MangaBaka, MangaUpdates), ключі API та блокування програм між своїми пристроями. Вони зашифровані за допомогою парольної фрази, яка залишається на ваших пристроях, тому GitHub ніколи їх не бачить.';

  @override
  String get settingsSyncSecretsOn =>
      'Облікові записи синхронізовані та зашифровані';

  @override
  String get settingsSyncSecretsOnDesc =>
      'Вихід на одному пристрої не означає вихід на інших.';

  @override
  String get settingsSyncSecretsBroken =>
      'Парольна фраза більше не збігається з тією на сервері. Введіть його знову, щоб продовжити синхронізацію облікових записів.';

  @override
  String get settingsSyncPassphraseSet => 'Встановіть парольну фразу';

  @override
  String get settingsSyncPassphraseEnter => 'Введіть свою парольну фразу';

  @override
  String get settingsSyncPassphraseField => 'Парольна фраза';

  @override
  String get settingsSyncPassphraseConfirm => 'Повторіть парольну фразу';

  @override
  String get settingsSyncPassphraseNew =>
      'Виберіть парольну фразу щонайменше з 6 символів. Він не зберігається ніде, крім ваших пристроїв, і не може бути відновлений. Якщо ви забули його, видаліть копію сервера та почніть знову.';

  @override
  String get settingsSyncPassphraseExisting =>
      'Введіть парольну фразу, яку ви обрали на іншому пристрої. Облікові записи на цьому пристрої буде замінено на синхронізовані.';

  @override
  String get settingsSyncPassphraseWrong => 'Неправильна парольна фраза';

  @override
  String get settingsSyncPassphraseMismatch => 'Парольні фрази не збігаються';

  @override
  String get settingsSyncPassphraseShort =>
      'Використовуйте принаймні 6 символів';

  @override
  String get settingsSyncSecretsStop =>
      'Зупинити синхронізацію облікових записів';

  @override
  String get settingsSyncSecretsDelete => 'Видалити з GitHub';

  @override
  String get settingsSyncSecretsDeleteMessage =>
      'Це видаляє зашифрований файл облікових записів із вашої суті. Інші пристрої зберігають свої входи та можуть встановити нову парольну фразу.';

  @override
  String get settingsSyncWhat => 'Що синхронізувати';

  @override
  String get settingsSyncServerEmpty => 'Ще нічого не завантажено';

  @override
  String get settingsSyncThisDevice => 'цей пристрій';

  @override
  String settingsSyncCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Налаштування $count на сервері',
      one: '1 налаштування на сервері',
      zero: 'На сервері нічого немає',
    );
    return '$_temp0';
  }

  @override
  String get settingsSyncNow => 'Синхронізувати зараз';

  @override
  String get settingsSyncRunning => 'Синхронізація…';

  @override
  String get settingsSyncNever => 'Ще не синхронізовано';

  @override
  String settingsSyncLast(Object time) {
    return 'Остання синхронізація $time';
  }

  @override
  String get settingsSyncScope =>
      'Синхронізуються лише ті налаштування, які скрізь однаково працюють. Облікові записи, токени, папки, розширення, сповіщення, Discord, оновлення та розмір вікна залишаються на кожному пристрої.';

  @override
  String get backupAndRestore => 'Резервна копія та відновлення';

  @override
  String get backupAndRestoreDesc => 'Збережи або завантаж свої налаштування';

  @override
  String get backup => 'Резервна копія';

  @override
  String get restore => 'Відновити';

  @override
  String get loadExtensionsIcon => 'Завантажувати іконки розширень';

  @override
  String get autoUpdateRuntimes =>
      'Автоматично оновлюйте середовище виконання розширення';

  @override
  String get autoUpdateRuntimesDesc =>
      'Завантажуйте нові Aniyomi, CloudStream та інші версії середовища виконання у фоновому режимі. Вимкнено, натомість біля диспетчера з’являється значок оновлення.';

  @override
  String get loadExtensionsIconDesc =>
      'Показувати іконки джерел у списках розширень';

  @override
  String get sectionStorage => 'Сховище';

  @override
  String get sectionManagers => 'Менеджери';

  @override
  String get sectionOptions => 'Опції';

  @override
  String get backupTabBackup => 'Створити копію';

  @override
  String get backupTabRestore => 'Відновити';

  @override
  String backupSummary(Object keys, Object categories) {
    return '$keys налаштувань у $categories категоріях';
  }

  @override
  String backupLastBackup(Object time) {
    return 'Остання копія: $time';
  }

  @override
  String get backupNever => 'Копій ще немає';

  @override
  String get backupSelectAll => 'Вибрати все';

  @override
  String get backupClearAll => 'Очистити';

  @override
  String backupKeys(Object count) {
    return 'Налаштувань: $count';
  }

  @override
  String get backupPasswordRequired =>
      'Пароль (необхідний для даних облікового запису)';

  @override
  String get backupProtectedNeedsPassword =>
      'Встановіть пароль для резервного копіювання даних облікового запису або зніміть його';

  @override
  String get backupProtectedSkipped =>
      'Ця резервна копія не має пароля, тому дані її облікового запису було пропущено';

  @override
  String get backupPassword => 'Пароль (необов\'язково)';

  @override
  String get backupPasswordHint => 'Залиш порожнім, щоб використати типовий';

  @override
  String get backupSensitive =>
      'Містить токени входу. Не показуй цей файл нікому';

  @override
  String get backupCreate => 'Створити копію';

  @override
  String backupSaved(Object name) {
    return 'Копію збережено в $name';
  }

  @override
  String backupFailed(Object error) {
    return 'Не вдалося створити копію: $error';
  }

  @override
  String get backupPickFile => 'Обери файл копії';

  @override
  String get backupPickFileDesc => 'Обери .json-файл, створений Dartotsu';

  @override
  String get backupChooseAnother => 'Обрати інший файл';

  @override
  String get backupCreatedAt => 'Створено';

  @override
  String get backupAppVersion => 'Версія застосунку';

  @override
  String get backupDevice => 'Пристрій';

  @override
  String get backupAccounts => 'Акаунти';

  @override
  String get backupSize => 'Розмір';

  @override
  String get backupEncrypted => 'Захищено паролем';

  @override
  String get backupUnlock => 'Розблокувати';

  @override
  String get backupWrongPassword => 'Не вдалося прочитати файл. Перевір пароль';

  @override
  String get backupRestoreSelected => 'Відновити вибране';

  @override
  String backupRestoreConfirm(Object count) {
    return 'Відновити налаштувань: $count? Наявні значення в цих категоріях буде перезаписано.';
  }

  @override
  String get backupRestored =>
      'Відновлено. Перезапусти застосунок, щоб усе застосувалось';

  @override
  String backupRestoreFailed(Object error) {
    return 'Не вдалося відновити: $error';
  }

  @override
  String get backupSelectOne => 'Обери хоча б одну категорію';

  @override
  String get backupCatTheme => 'Вигляд';

  @override
  String get backupCatThemeDesc =>
      'Тема, кольори, скло, шрифти та стиль карток';

  @override
  String get backupCatCommon => 'Загальні';

  @override
  String get backupCatCommonDesc => 'Мова, сховище, мережа та опції розширень';

  @override
  String get backupCatPlayer => 'Плеєр';

  @override
  String get backupCatPlayerDesc => 'Налаштування плеєра';

  @override
  String get backupCatReader => 'Рідер';

  @override
  String get backupCatReaderDesc => 'Налаштування рідера';

  @override
  String get backupCatProtected => 'Акаунти';

  @override
  String get backupCatProtectedDesc => 'Токени входу та дані авторизації';

  @override
  String get backupCatOther => 'Сервіси та стрічки';

  @override
  String get backupCatOtherDesc => 'Макети стрічок, списки та опції сервісів';

  @override
  String get logFile => 'Файл логів';

  @override
  String get logFileDesc =>
      'Поділитися логом застосунку або скопіювати шлях до нього в Linux';

  @override
  String get logDelete => 'Видалити файли журналу';

  @override
  String get logDeleteDesc =>
      'Очистіть збережені журнали програми, щоб звільнити місце';

  @override
  String logDeleted(String size) {
    return 'Видалено $size журналів';
  }

  @override
  String get missingSequel => 'Відсутнє продовження';

  @override
  String get rising => 'Підйом';

  @override
  String get stacks => 'Стеки';

  @override
  String get stacksAll => 'все';

  @override
  String get stacksFeatured => 'Рекомендовані';

  @override
  String get stacksMine => 'Ваша';

  @override
  String get stacksSaved => 'Збережено';

  @override
  String get stacksFollowing => 'Слідую';

  @override
  String get stacksEmpty => 'Тут ще немає стосів';

  @override
  String get stacksSignIn => 'Увійдіть у MangaBaka, щоб переглянути свої стеки';

  @override
  String get stacksScopeNeeded =>
      'Ваші стеки потребують нового дозволу. Увійдіть у MangaBaka знову, щоб дозволити це.';

  @override
  String get stacksSignInAgain => 'Увійдіть знову';

  @override
  String get stacksCouldntLoad => 'Не вдалося завантажити стеки';

  @override
  String stackSeriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Серія $count',
      one: '1 серія',
    );
    return '$_temp0';
  }

  @override
  String stackSavesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зберігає',
      one: '1 збереження',
    );
    return '$_temp0';
  }

  @override
  String stackBy(String name) {
    return 'від $name';
  }

  @override
  String get stackSpoilers => 'Спойлери';

  @override
  String get stackEmptyEntries => 'Цей стек порожній';

  @override
  String get stackSave => 'Зберегти стек';

  @override
  String get stackUnsave => 'Видалити зі збережених';

  @override
  String get stackSavedToast => 'Збережено у ваші стеки';

  @override
  String get stackRemovedToast => 'Видалено зі збережених стосів';

  @override
  String userStacks(String name) {
    return 'Стеки від $name';
  }

  @override
  String get newsTitle => 'Новини';

  @override
  String get newsEmpty => 'Зараз немає новин';

  @override
  String get newsCouldntLoad => 'Не вдалося завантажити новини';

  @override
  String get logFileCopied => 'Шлях до логу скопійовано';

  @override
  String get donateSheetTitle => 'Подобається Dartotsu?';

  @override
  String get donateSheetMessage =>
      'Dartotsu створює і підтримує одна людина. Якщо він тобі корисний, подумай про підтримку розробки.';

  @override
  String get donateLater => 'Може, пізніше';

  @override
  String get glassBackground => 'Скляне тло';

  @override
  String get glassBackgroundDesc =>
      'Банер твого профілю, якщо не задано посилання на зображення';

  @override
  String get glassBackgroundHint =>
      'Посилання на зображення (залиш порожнім для банера)';

  @override
  String get followCover => 'Слідувати обкладинці';

  @override
  String get followCoverDesc =>
      'Кольори залежать від тла, а на сторінках тайтлів — від обкладинки';

  @override
  String get followCoverMediaOnly => 'Тільки для ЗМІ';

  @override
  String get followCoverMediaOnlyDesc =>
      'Only follow the cover on media pages, everywhere else keeps the normal colors';

  @override
  String get cardStyle => 'Стиль карток';

  @override
  String get cardStyleDesc => 'Розташування назви, розмір, прогрес і бейджі';

  @override
  String get customFont => 'Шрифт';

  @override
  String get customFontDesc => 'Типовий, файл із пристрою або Google Fonts';

  @override
  String get customFontError => 'Не вдалося завантажити файл шрифту';

  @override
  String get googleFontError => 'Не вдалося завантажити шрифт';

  @override
  String get yourFonts => 'Твої шрифти';

  @override
  String get addFontFile => 'Додати файл шрифту…';

  @override
  String get browseGoogleFonts => 'Огляд Google Fonts…';

  @override
  String get searchGoogleFonts => 'Пошук у Google Fonts';

  @override
  String get defaultFont => 'Типовий';

  @override
  String get materialYou => 'Material You';

  @override
  String get materialYouDesc => 'Динамічні кольори з системи';

  @override
  String get jsonTheme => 'Файл власної теми';

  @override
  String get jsonThemeDesc =>
      'Живі кольори з ~/.config/dartotsu/theme.json (власний скрипт або ручні правки)';

  @override
  String get themeMode => 'Режим теми';

  @override
  String get mode => 'Режим';

  @override
  String get trackingService => 'Сервіс трекінгу';

  @override
  String get signOut => 'Вийти';

  @override
  String get signIn => 'Увійти';

  @override
  String get notSignedIn => 'Не ввійшов(-ла)';

  @override
  String signOutOf(String service) {
    return 'Вийти з $service?';
  }

  @override
  String get checkForUpdates => 'Перевіряти оновлення';

  @override
  String get checkForUpdatesDesc => 'Сповіщати про новий реліз на GitHub';

  @override
  String get updateChannel => 'Канал оновлень';

  @override
  String get channel => 'Канал';

  @override
  String get stable => 'Стабільний';

  @override
  String get preRelease => 'Пререліз';

  @override
  String get alpha => 'Альфа';

  @override
  String get checkNow => 'Перевірити зараз';

  @override
  String get userAgent => 'User-Agent';

  @override
  String get settingDefault => 'Типовий';

  @override
  String currentlyUsing(String value) {
    return 'Зараз: $value';
  }

  @override
  String get dnsOverHttps => 'DNS-over-HTTPS';

  @override
  String get dnsDefault => 'Типовий (Cloudflare)';

  @override
  String get proxy => 'Проксі';

  @override
  String get proxyProtocol => 'Тип';

  @override
  String get proxyHost => 'Хост';

  @override
  String get proxyPort => 'Порт';

  @override
  String get proxyUsername => 'Ім\'я користувача';

  @override
  String get proxyPassword => 'Пароль';

  @override
  String get optional => 'Необов\'язково';

  @override
  String get clearCookies => 'Очистити куки';

  @override
  String get clearCookiesDesc => 'Видалити всі збережені куки';

  @override
  String notImplementedArea(String area) {
    return '$area — скоро';
  }

  @override
  String notImplementedService(String service) {
    return '$service поки що цього не підтримує.';
  }

  @override
  String get couldNotLoadResults => 'Не вдалося завантажити результати';

  @override
  String get updateCheckFailed => 'Не вдалося перевірити оновлення';

  @override
  String get highRefreshRate => 'Висока частота оновлення';

  @override
  String get highRefreshRateDesc =>
      'Використовувати найвищу частоту, яку підтримує екран';

  @override
  String get imageSave => 'Зберегти зображення';

  @override
  String imageSavedTo(String path) {
    return 'Збережено в $path';
  }

  @override
  String get imageActionFailed => 'Не вдалося завантажити зображення';

  @override
  String get imageTitleCover => 'Обкладинка';

  @override
  String get imageTitlePage => 'Сторінка';

  @override
  String get imageTitleBanner => 'Банер';

  @override
  String get imageTitleAvatar => 'Фото профілю';

  @override
  String get verifyTls => 'Перевіряти сертифікати';

  @override
  String get verifyTlsDesc =>
      'Відхиляти сервери з недійсними HTTPS-сертифікатами. Вимикай лише для джерела з самопідписаним сертифікатом';

  @override
  String get clearCookiesConfirm =>
      'Видалити всі збережені куки? Це може вилогінити тебе з деяких джерел.';

  @override
  String get version => 'Версія';

  @override
  String get gitHub => 'GitHub';

  @override
  String get gitHubDesc => 'Код, проблеми та релізи';

  @override
  String get discordDesc => 'Спільнота та підтримка';

  @override
  String get supportDeveloper => 'Підтримайте розробника';

  @override
  String get buyMeCoffee => 'Купи мені кави';

  @override
  String get upiId => 'UPI ID';

  @override
  String get upiCopied => 'UPI ID скопійовано';

  @override
  String get donateDesc => 'Підтримати розробку';

  @override
  String get contributors => 'Учасники';

  @override
  String get contributorsDesc => 'Люди, які створили Dartotsu';

  @override
  String get contributorsLoadFailed => 'Не вдалося завантажити учасників';

  @override
  String get forks => 'Forks';

  @override
  String get forksDesc => 'Проєкти на основі Dartotsu';

  @override
  String get forksEmpty => 'Форків не знайдено';

  @override
  String get sectionColors => 'Кольори';

  @override
  String get sectionDisplay => 'Екран';

  @override
  String get sectionStyle => 'Стиль';

  @override
  String get sectionCommunity => 'Спільнота';

  @override
  String get sectionAppInfo => 'Про застосунок';

  @override
  String get sectionRequests => 'Запити';

  @override
  String get sectionDnsProxy => 'DNS і проксі';

  @override
  String get onboardingBack => 'Назад';

  @override
  String get onboardingNext => 'Далі';

  @override
  String get onboardingSkip => 'Пропустити';

  @override
  String get onboardingLanguageBody =>
      'Виберіть мову, якою буде показано Dartotsu. Ви можете змінити її пізніше в налаштуваннях.';

  @override
  String get onboardingPaletteTitle => 'Зроби під себе';

  @override
  String get onboardingPaletteBody =>
      'Обери палітру. Усі акценти, від карток до плеєра, підлаштуються під неї.';

  @override
  String get themeModeAuto => 'Авто';

  @override
  String get themeModeLight => 'Світла';

  @override
  String get themeModeDark => 'Темна';

  @override
  String get onboardingSyncTitle => 'Синхронізуй бібліотеку';

  @override
  String get onboardingSyncBody =>
      'Увійди через AniList, щоб мати під рукою свої списки, прогрес і оцінки. Або пропусти й дивись як гість.';

  @override
  String get onboardingOpenLinks =>
      'Відкривати посилання AniList і репозиторіїв у Dartotsu';

  @override
  String get onboardingPermsTitle => 'Дозволи';

  @override
  String get onboardingPermsBody =>
      'Дозволь це зараз, щоб завантаження, оновлення й сповіщення працювали без перебоїв. Потім можна змінити в налаштуваннях системи.';

  @override
  String get permNotifications => 'Сповіщення';

  @override
  String get permNotificationsDesc =>
      'Прогрес завантажень, нові серії та відповіді';

  @override
  String get permStorage => 'Доступ до всіх файлів';

  @override
  String get permStorageDesc =>
      'Зберігати завантаження в загальну теку Dartotsu';

  @override
  String get permInstall => 'Встановлення оновлень';

  @override
  String get permInstallDesc =>
      'Дозволити Dartotsu самому встановлювати оновлення';

  @override
  String get permBattery => 'Без обмежень батареї';

  @override
  String get permBatteryDesc => 'Не зупиняти довгі завантаження у фоні';

  @override
  String get permGrant => 'Дозволити';

  @override
  String get linkOpenInApp => 'Відкривати посилання в Dartotsu';

  @override
  String get linkOpenInAppDesc =>
      'Дозволити посиланням AniList і репозиторіїв відкривати застосунок';

  @override
  String get reviewsTitle => 'Рецензії';

  @override
  String get reviewsEmpty => 'Рецензій ще немає';

  @override
  String get reviewsFailed => 'Не вдалося завантажити рецензії';

  @override
  String get reviewHelpfulQuestion => 'Ця рецензія була корисною?';

  @override
  String get reviewVoteFailed => 'Не вдалося зберегти твій голос';

  @override
  String reviewHelpful(int n, int total) {
    return '$n з $total вважають корисною';
  }

  @override
  String get calendarTitle => 'Розклад виходу';

  @override
  String get calendarToday => 'Сьогодні';

  @override
  String get calendarEmpty => 'Цього дня нічого не виходить';

  @override
  String get calendarFailed => 'Не вдалося завантажити розклад';

  @override
  String calendarChapter(int n) {
    return 'Розділ $n';
  }

  @override
  String get calendarExpected => 'Очікуваний';

  @override
  String get castReceiverFailed => 'Chromecast не запустив плеєр';

  @override
  String get castPlaybackFailed => 'Пристрою не вдалося відтворити цей потік';

  @override
  String get shortcutNothingToContinue => 'Продовжувати поки що нічого';

  @override
  String shortcutNoCalendar(String service) {
    return '$service не має календаря';
  }

  @override
  String calendarEpisode(int n) {
    return 'Серія $n';
  }

  @override
  String get shareAnalytics => 'Надсилати анонімні дані використання';

  @override
  String get shareAnalyticsDesc =>
      'Анонімна кількість користувачів і звіти про збої. Без акаунта й особистих даних';

  @override
  String get linkOpenAnilist => 'Відкривати посилання AniList у Dartotsu';

  @override
  String get linkOpenAnilistDesc =>
      'Увімкни обробку посилань, щоб посилання anilist.co відкривали застосунок';

  @override
  String get linkSettingsFailed => 'Не вдалося відкрити налаштування системи';

  @override
  String get discordRichPresence => 'Rich Presence';

  @override
  String get discordBrowsing => 'Показувати активність перегляду';

  @override
  String get discordBrowsingDesc =>
      'Показувати також вкладку, сторінку чи профіль, які ти дивишся, а не лише що читаєш чи дивишся.';

  @override
  String get discordActivityType => 'Тип активності';

  @override
  String get discordActivityTypeDesc =>
      'Як це формулює Discord: «Дивиться …» або «Грає в …». Авто — «Дивиться» для аніме й «Грає» для решти.';

  @override
  String get discordWatching => 'Дивиться';

  @override
  String get discordPlaying => 'Грає';

  @override
  String get discordCovers => 'Показувати обкладинки';

  @override
  String get discordCoversDesc => 'Обкладинка та іконка Dartotsu на картці.';

  @override
  String get discordTimer => 'Показувати таймер';

  @override
  String get discordTimerDesc => 'Минулий або залишений час під назвою.';

  @override
  String get discordButtons => 'Показувати кнопки';

  @override
  String get discordButtonsDesc =>
      'Кнопки «Переглянути аніме / мангу» та «Відкрити Dartotsu».';

  @override
  String get discordHideTitles => 'Ховати назви';

  @override
  String get discordHideTitlesDesc =>
      'Замінити назви аніме й манги (та їхню обкладинку й посилання) на «Щось приватне».';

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
  String get listSearchHint => 'Пошук у цьому списку';

  @override
  String get listSort => 'Сортування';

  @override
  String get listFilter => 'Фільтр';

  @override
  String get listRandom => 'Випадковий тайтл';

  @override
  String get listReverse => 'Зворотний порядок';

  @override
  String get listSortDefault => 'Порядок списку';

  @override
  String get listSortScore => 'Твоя оцінка';

  @override
  String get listSortTitle => 'Назва';

  @override
  String get listSortUpdated => 'Останнє оновлення';

  @override
  String get listSortProgress => 'Прогрес';

  @override
  String get listSortReleased => 'Дата виходу';

  @override
  String get listSortAverage => 'Середня оцінка';

  @override
  String get listFilterFormat => 'Формат';

  @override
  String get listFilterStatus => 'Статус';

  @override
  String get listFilterGenres => 'Жанри';

  @override
  String get listFilterClear => 'Скинути фільтри';

  @override
  String get listNoMatches => 'У цьому списку нічого не підходить';

  @override
  String get discordLogin => 'Увійти в Discord';

  @override
  String get discordToken => 'Токен Discord';

  @override
  String get discordTokenSavedSnack => 'Токен Discord збережено';

  @override
  String get discordTokenRemovedSnack => 'Токен Discord видалено';

  @override
  String get discordRichPresenceRow => 'Discord Rich Presence';

  @override
  String get discordRichPresenceRowOn => 'Увімк. · натисни, щоб змінити вигляд';

  @override
  String get discordRichPresenceRowOff =>
      'Показуй у профілі Discord, що ти робиш';

  @override
  String get loginCancelled => 'Вхід скасовано';

  @override
  String get invalidToken => 'Недійсний токен';

  @override
  String loginFailed(String error) {
    return 'Не вдалося увійти: $error';
  }

  @override
  String get malLoginFailed => 'Не вдалося увійти в MyAnimeList';

  @override
  String get kitsuLoginFailed =>
      'Не вдалося увійти в Kitsu. Перевір email і пароль.';

  @override
  String get kitsuLoginTitle => 'Вхід у Kitsu';

  @override
  String get emailOrUsername => 'Email або ім\'я користувача';

  @override
  String get password => 'Пароль';

  @override
  String get kitsuProfile => 'Профіль Kitsu';

  @override
  String get mangaBakaLoginFailed => 'Не вдалося увійти в MangaBaka';

  @override
  String get comickLoginFailed => 'Помилка входу в Comick';

  @override
  String get tagline => 'Слоган';

  @override
  String get trending => 'В тренді';

  @override
  String get anticipated => 'Передбачувано';

  @override
  String get watchlist => 'Список спостереження';

  @override
  String get recommendedShows => 'Рекомендовані шоу';

  @override
  String get recommendedMovies => 'Рекомендовані фільми';

  @override
  String get boxOffice => 'Каса';

  @override
  String get popularMovies => 'Популярні фільми';

  @override
  String get popularShows => 'Популярні шоу';

  @override
  String get anticipatedMovies => 'Очікувані фільми';

  @override
  String get anticipatedShows => 'Очікувані шоу';

  @override
  String get trendingShows => 'Популярні шоу';

  @override
  String get mostWatchedThisWeek => 'Найпопулярніші цього тижня';

  @override
  String get sortMostViewed => 'Найпопулярніші';

  @override
  String get sortMostFollowed => 'Більшість слідувала';

  @override
  String get sortLatestUpdates => 'Останні оновлення';

  @override
  String get translationStatusLabel => 'Переклад';

  @override
  String get weeklySchedule => 'Тижневий розклад';

  @override
  String get mostFollowed => 'Найчастіше стежать';

  @override
  String get latestUpdates => 'Останні оновлення';

  @override
  String get trendingAnime => 'Популярне аніме';

  @override
  String get topRatedAnime => 'Аніме з найвищим рейтингом';

  @override
  String get mostFollowedAnime => 'Аніме з найбільшою популярністю';

  @override
  String get comickProfile => 'Комічний профіль';

  @override
  String get refreshFromComick => 'Оновити з Comick';

  @override
  String get mangaBakaProfile => 'Профіль MangaBaka';

  @override
  String get refreshFromMangaBaka => 'Оновити з MangaBaka';

  @override
  String get mangaUpdatesLoginTitle => 'Увійдіть до MangaUpdates';

  @override
  String get mangaUpdatesProfile => 'Профіль MangaUpdates';

  @override
  String get mangaUpdatesAnimeStart => 'Починається адаптація аніме';

  @override
  String get mangaUpdatesAnimeEnd => 'Екранізація аніме закінчується';

  @override
  String get refreshFromMangaUpdates => 'Оновити з MangaUpdates';

  @override
  String get usernameOnly => 'Ім\'я користувача';

  @override
  String get releases => 'Релізи';

  @override
  String get artistsLabel => 'Артисти';

  @override
  String get authorsLabel => 'Автори';

  @override
  String get publishersLabel => 'Видавці';

  @override
  String get licensedLabel => 'Ліцензовано';

  @override
  String get contentRatingLabel => 'Віковий рейтинг';

  @override
  String get yesLabel => 'Так';

  @override
  String get noLabel => 'Ні';

  @override
  String get ratingSteps => 'Кроки оцінки';

  @override
  String get hideNsfw => 'Ховати NSFW';

  @override
  String get hideNsfwSourcesDesc =>
      'Приховати джерела з позначкою 18+ у стрічках і в засобі вибору джерел. Вони залишаються встановленими.';

  @override
  String get hideNsfwDesc =>
      'Не показувати дорослі тайтли в стрічках і пошуку, а твої власні дорослі записи тримати в «Прихованих медіа».';

  @override
  String get kitsuAccountOptions => 'Опції акаунта Kitsu';

  @override
  String get mangaBakaAccountOptions => 'Налаштування акаунта MangaBaka';

  @override
  String get comickClientId => 'Ідентифікатор клієнта Comick';

  @override
  String get comickClientIdDesc =>
      'Спеціальний ідентифікатор клієнта, зареєстрований на comick.dev';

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
      'Не вдалося оновити налаштування Kitsu';

  @override
  String get titleCanonical => 'Канонічна';

  @override
  String get titleRomanized => 'Романізована';

  @override
  String get titleLocalized => 'Локалізована';

  @override
  String get ratingSystem => 'Система оцінювання';

  @override
  String get ratingSimple => 'Проста (3 смайли)';

  @override
  String get ratingRegular => 'Звичайна (5 зірок)';

  @override
  String get ratingAdvanced => 'Розширена (10 балів)';

  @override
  String get contentFilter => 'Фільтр контенту';

  @override
  String get contentSfw => 'Лише безпечне';

  @override
  String get contentSometimes => 'Дорослий контент у пошуку';

  @override
  String get contentEverywhere => 'Дорослий контент усюди';

  @override
  String get shareToGlobal => 'Ділитися в глобальну стрічку';

  @override
  String get shareToGlobalDesc =>
      'Дозволити, щоб твоя активність з\'являлась у глобальній стрічці Kitsu.';

  @override
  String get memberSince => 'З нами з';

  @override
  String get location => 'Місцезнаходження';

  @override
  String get accountType => 'Тип акаунта';

  @override
  String get accountSupporter => 'Прихильник';

  @override
  String get accountFree => 'Безкоштовний';

  @override
  String get accountDetails => 'Дані акаунта';

  @override
  String get refreshFromKitsu => 'Оновити з Kitsu';

  @override
  String get simklReadOnly => 'Simkl надав доступ лише для читання';

  @override
  String get incognitoEditsBlocked =>
      'Інкогніто: редагування списків заблоковано';

  @override
  String serviceError(String service, String error) {
    return '$service: $error';
  }

  @override
  String get incognitoProgressNotSaved => 'Інкогніто: прогрес не збережено';

  @override
  String progressSet(int progress) {
    return 'Прогрес: $progress';
  }

  @override
  String removedFromList(String title) {
    return '$title видалено зі списку';
  }

  @override
  String get following => 'Підписки';

  @override
  String get followsMutual => 'Взаємний';

  @override
  String get followsNotMutual => 'Не взаємно';

  @override
  String get homeSections => 'Секції головної';

  @override
  String get homeSectionsHint =>
      'Перетягуй, щоб змінити порядок. Приховані секції не завантажуються.';

  @override
  String get customListDeleteFailed => 'Не вдалося видалити власний список';

  @override
  String get customListsSaveFailed => 'Не вдалося зберегти власні списки';

  @override
  String get customListsSaved => 'Власні списки збережено';

  @override
  String get listName => 'Назва списку';

  @override
  String get addList => 'Додати список';

  @override
  String get voiceActors => 'Актори озвучення';

  @override
  String voiceActorsIn(String name) {
    return 'Сейю · $name';
  }

  @override
  String get animeAppearances => 'Поява в аніме';

  @override
  String get mangaAppearances => 'Поява в манзі';

  @override
  String get voicedCharacters => 'Озвучені персонажі';

  @override
  String get animeCredits => 'Участь в аніме';

  @override
  String get mangaCredits => 'Участь у манзі';

  @override
  String get mainProductions => 'Основні проєкти';

  @override
  String get otherWorks => 'Інші роботи';

  @override
  String get prequel => 'Приквел';

  @override
  String get sequel => 'Продовження';

  @override
  String get previousSeason => 'Минулий сезон';

  @override
  String get thisSeason => 'Цей сезон';

  @override
  String get nextSeason => 'Наступний сезон';

  @override
  String get voiceRoles => 'Ролі озвучення';

  @override
  String get staffPositions => 'Посади в команді';

  @override
  String get mangaWorks => 'Роботи в манзі';

  @override
  String get malProfile => 'Профіль MyAnimeList';

  @override
  String get refreshFromMal => 'Оновити з MyAnimeList';

  @override
  String get repullProfileCounts => 'Заново завантажити профіль і лічильники';

  @override
  String get refreshed => 'Оновлено';

  @override
  String get simklProfile => 'Профіль Simkl';

  @override
  String get traktProfile => 'Профіль тракту';

  @override
  String get refreshFromSimkl => 'Оновити з Simkl';

  @override
  String get refreshFromTrakt => 'Оновити з Trakt';

  @override
  String get repullProfileLibrary => 'Заново завантажити профіль і бібліотеку';

  @override
  String get simklSignInToSearch => 'Увійди в Simkl, щоб шукати';

  @override
  String get dropRate => 'Частка покинутих';

  @override
  String get simklAttribution => 'Дані й арти від Simkl. Дивитися на Simkl';

  @override
  String get traktAttribution =>
      'Дані та зображення надані Trakt. Вид на Тракт';

  @override
  String get listsLiked => 'Сподобалось';

  @override
  String get listsYours => 'Ваша';

  @override
  String get traktVip => 'VIP';

  @override
  String get traktVipMember => 'VIP-учасник Trakt';

  @override
  String get onHold => 'Відкладено';

  @override
  String get scoredBy => 'Оцінили';

  @override
  String get planToWatch => 'Планую дивитись';

  @override
  String get planToRead => 'Планую читати';

  @override
  String get timesRewatched => 'Разів передивлено';

  @override
  String get timesReread => 'Разів перечитано';

  @override
  String get comments => 'Коментарі';

  @override
  String get moviesAndSeries => 'Фільми й серіали';

  @override
  String get simklMoviesOnly => 'Тільки фільми та серіали';

  @override
  String get simklMoviesOnlyDesc =>
      'Замінює вкладку «Аніме»: спочатку «Фільми», потім «Шоу» кількома рядками аніме';

  @override
  String get trackingOnly => 'Лише трекінг';

  @override
  String get signedIn => 'Увійшов(-ла)';

  @override
  String get searchLanguage => 'Мова пошуку';

  @override
  String get savedToList => 'Збережено у твоєму списку';

  @override
  String get removedFromYourList => 'Видалено з твого списку';

  @override
  String get retry => 'Повторити';

  @override
  String get synopsis => 'Опис';

  @override
  String get details => 'Деталі';

  @override
  String get addToList => 'Додати до списку';

  @override
  String get trailer => 'Трейлер';

  @override
  String get trailerQuality => 'Якість трейлера';

  @override
  String get linkCopied => 'Посилання скопійовано';

  @override
  String get detailStale =>
      'AniList не вдалося отримати. Це збережена інформація, яка може бути застарілою.';

  @override
  String get copyLink => 'Копіювати посилання';

  @override
  String get openInBrowser => 'Відкрити в браузері';

  @override
  String viewOnSource(String source) {
    return 'Дивитись на $source';
  }

  @override
  String episodeAirsIn(int ep, String time) {
    return 'Серія $ep вийде через $time';
  }

  @override
  String nextEpisodeIn(String time) {
    return 'Наступна серія через $time';
  }

  @override
  String chapterExpectedIn(int chapter, String time) {
    return 'Розділ $chapter вийде приблизно через $time';
  }

  @override
  String get logPathCopied => 'Шлях до файлу логів скопійовано в буфер обміну';

  @override
  String get animeSource => 'Джерело аніме';

  @override
  String get mangaSource => 'Джерело манги';

  @override
  String get popular => 'Популярне';

  @override
  String get allCustomLists => 'Усі спеціальні списки';

  @override
  String get simklTitleLanguage => 'Мова назви аніме';

  @override
  String get titleLanguageEnglish => 'англійська';

  @override
  String get titleLanguageRomaji => 'Ромаджі';

  @override
  String get simklListsTrending => 'В тренді';

  @override
  String get simklListsMostLiked => 'Найбільше сподобалося';

  @override
  String get simklListsMostFollowed => 'Більшість слідувала';

  @override
  String get simklListsOfficial => 'Офіційний';

  @override
  String simklListTitles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count назв',
      one: '1 назва',
    );
    return '$_temp0';
  }

  @override
  String get people => 'люди';

  @override
  String get mostComments => 'Найбільше коментарів';

  @override
  String get alphabetical => 'Алфавітний';

  @override
  String get latest => 'Нове';

  @override
  String get saved => 'Збережене';

  @override
  String get nothingMatched => 'Нічого не знайдено';

  @override
  String get nothingSavedFromSource => 'З цього джерела ще нічого не збережено';

  @override
  String get sourceReturnedNothing => 'Це джерело нічого не повернуло';

  @override
  String get checkConnectionOrSource =>
      'Перевір з\'єднання або спробуй інше джерело.';

  @override
  String get tryDifferentSearch => 'Спробуй інший пошуковий запит.';

  @override
  String get savedTitlesAppearHere =>
      'Тут з\'являться тайтли, які ти додаси до списку.';

  @override
  String get tryOtherFeed => 'Спробуй іншу стрічку або пошук.';

  @override
  String searchSource(String source) {
    return 'Пошук у $source';
  }

  @override
  String get animeExtensions => 'Розширення для аніме';

  @override
  String get mangaExtensions => 'Розширення для манги';

  @override
  String get nothingHereYet => 'Тут поки порожньо';

  @override
  String get savedOnDeviceUntilLogin =>
      'Усе нижче зберігається на цьому пристрої, поки ти цього не змінив(-ла).';

  @override
  String get yourProfile => 'Твій профіль';

  @override
  String get activity => 'Активність';

  @override
  String get extensions => 'Розширення';

  @override
  String get logOut => 'Вийти';

  @override
  String get logIn => 'Увійти';

  @override
  String get logOutConfirm => 'Точно хочеш вийти?';

  @override
  String get incognitoMode => 'Режим інкогніто';

  @override
  String get alsoBlockListEdits => 'Також блокувати редагування списків';

  @override
  String get offlineMode => 'Офлайн-режим';

  @override
  String get switchService => 'Змінити сервіс';

  @override
  String logOutOf(String name) {
    return 'Вийти з $name';
  }

  @override
  String get loggedIn => 'Ти ввійшов(-ла)';

  @override
  String get notifications => 'Сповіщення';

  @override
  String get nothingNew => 'Нічого нового';

  @override
  String get thisWeek => 'Цього тижня';

  @override
  String get listOnly => 'Лише список';

  @override
  String get notInList => 'Немає в списку';

  @override
  String get filter => 'Фільтр';

  @override
  String get searchResults => 'Результати пошуку';

  @override
  String get recentSearches => 'Останні запити';

  @override
  String get searchOrSetFilter => 'Шукай або задай фільтр';

  @override
  String get filters => 'Фільтри';

  @override
  String get showLess => 'Показати менше';

  @override
  String get showAll => 'Показати все';

  @override
  String get apply => 'Застосувати';

  @override
  String get preview => 'Перегляд';

  @override
  String get preset => 'Пресет';

  @override
  String get cardNormal => 'Звичайний';

  @override
  String get cardOnCard => 'На картці';

  @override
  String get cardInCard => 'У картці';

  @override
  String get size => 'Розмір';

  @override
  String get cardWidth => 'Ширина картки';

  @override
  String get compact => 'Компактний';

  @override
  String get coverAndTitleOnly => 'Лише обкладинка й назва';

  @override
  String get titleLines => 'Рядків назви';

  @override
  String get shape => 'Форма';

  @override
  String get posterShape => 'Форма постера';

  @override
  String get cornerRadius => 'Заокруглення кутів';

  @override
  String get off => 'Вимк.';

  @override
  String get topLeft => 'Угорі ліворуч';

  @override
  String get topRight => 'Угорі праворуч';

  @override
  String get bottomLeft => 'Внизу ліворуч';

  @override
  String get bottomRight => 'Внизу праворуч';

  @override
  String get overlays => 'Накладки';

  @override
  String get progressCount => 'Прогрес / кількість';

  @override
  String get pill => 'Таблетка';

  @override
  String get bar => 'Смуга';

  @override
  String get outside => 'Поза карткою';

  @override
  String get scoreBadge => 'Бейдж оцінки';

  @override
  String get airingDot => 'Точка виходу';

  @override
  String get updateAvailable => 'Є оновлення';

  @override
  String get notInstalled => 'Не встановлено';

  @override
  String get done => 'Готово';

  @override
  String get searchOrEnterUrl => 'Пошук або введи URL';

  @override
  String get refresh => 'Оновити';

  @override
  String get animePlanetRank => 'ранг';

  @override
  String get animePlanetMagazine => 'Журнал';

  @override
  String get animePlanetRefreshLists => 'Оновіть свої списки';

  @override
  String get animePlanetRefreshListsDesc =>
      'Перечитайте свої списки Anime-Planet ще раз';

  @override
  String get animePlanetLocalNote =>
      'Увійдіть, щоб зберегти зміни в обліковому записі Anime-Planet. До того часу вони залишаються на цьому пристрої';

  @override
  String get share => 'Поділитися';

  @override
  String get characters => 'Персонажі';

  @override
  String get staff => 'Команда';

  @override
  String get readMore => 'Читати далі';

  @override
  String get couldNotLoadList => 'Не вдалося завантажити список';

  @override
  String get logInToFavourite => 'Увійди, щоб додавати в улюблене';

  @override
  String get alsoKnownAs => 'Також відомий як';

  @override
  String get hideSpoilerNames => 'Ховати імена зі спойлерами';

  @override
  String get showSpoilerNames => 'Показувати імена зі спойлерами';

  @override
  String get favourited => 'В улюбленому';

  @override
  String get favourite => 'В улюблене';

  @override
  String get couldNotOpenTitle => 'Не вдалося відкрити цей тайтл';

  @override
  String get nobodyHereYet => 'Тут поки нікого';

  @override
  String get noMatches => 'Нічого не знайдено';

  @override
  String get gridView => 'Сітка';

  @override
  String get fullWidth => 'На всю ширину';

  @override
  String get userNotFound => 'Користувача не знайдено';

  @override
  String get couldNotUpdateFollow => 'Не вдалося змінити підписку';

  @override
  String followedUser(String name) {
    return 'Ти підписався на $name';
  }

  @override
  String unfollowedUser(String name) {
    return 'Ти відписався від $name';
  }

  @override
  String get messages => 'Повідомлення';

  @override
  String get logInToSeeMessages => 'Увійди, щоб бачити свої повідомлення';

  @override
  String get editActivity => 'Редагувати активність';

  @override
  String get newActivity => 'Нова активність';

  @override
  String get editMessage => 'Редагувати повідомлення';

  @override
  String get writeMessage => 'Напиши повідомлення';

  @override
  String get editReply => 'Редагувати відповідь';

  @override
  String get posted => 'Опубліковано';

  @override
  String get couldNotPost => 'Не вдалося опублікувати';

  @override
  String get nothingToPreview => 'Нема що переглядати';

  @override
  String get writeSomethingHint => 'Напиши щось… тут працює markdown AniList';

  @override
  String get privateMessage => 'Приватне повідомлення';

  @override
  String get post => 'Опублікувати';

  @override
  String get nothingHere => 'Тут нічого';

  @override
  String get noAnimeProgress => 'Немає прогресу в аніме';

  @override
  String get noMangaProgress => 'Немає прогресу в манзі';

  @override
  String get noMessages => 'Немає повідомлень';

  @override
  String get writeMessageHint => 'Напиши повідомлення…';

  @override
  String get shareSomethingHint => 'Поділись чимось…';

  @override
  String get all => 'Усі';

  @override
  String get anime => 'Аніме';

  @override
  String get manga => 'Манга';

  @override
  String get count => 'Кількість';

  @override
  String get hoursWatched => 'Годин перегляду';

  @override
  String get chaptersRead => 'Прочитано розділів';

  @override
  String get meanScore => 'Середня оцінка';

  @override
  String get noStatsYet => 'Статистики поки немає';

  @override
  String get totalEntries => 'Усього записів';

  @override
  String get episodesWatched => 'Переглянуто серій';

  @override
  String get daysWatched => 'Днів перегляду';

  @override
  String get volumesRead => 'Прочитано томів';

  @override
  String get standardDeviation => 'Стандартне відхилення';

  @override
  String get showMore => 'Показати більше';

  @override
  String get followsYou => 'Підписаний на тебе';

  @override
  String get nobodyYet => 'Поки нікого';

  @override
  String get logInToLike => 'Увійди, щоб ставити вподобайки';

  @override
  String get failedToLikeActivity => 'Не вдалося вподобати активність';

  @override
  String get deleteActivityConfirm => 'Видалити активність?';

  @override
  String get deletedActivity => 'Активність видалено';

  @override
  String get failedToDeleteActivity => 'Не вдалося видалити активність';

  @override
  String get subscribed => 'Підписано';

  @override
  String get unsubscribed => 'Відписано';

  @override
  String get failedToUpdateSubscription => 'Не вдалося змінити підписку';

  @override
  String get edit => 'Редагувати';

  @override
  String get delete => 'Видалити';

  @override
  String get likedBy => 'Вподобали';

  @override
  String get follow => 'Підписатися';

  @override
  String get nameCopied => 'Ім\'я скопійовано';

  @override
  String get followsEachOther => 'Підписані одне на одного';

  @override
  String get unfollow => 'Відписатися';

  @override
  String get userIdCopied => 'ID користувача скопійовано';

  @override
  String get shareProfile => 'Поділитися профілем';

  @override
  String get copyUserId => 'Копіювати ID користувача';

  @override
  String get failedToDelete => 'Не вдалося видалити';

  @override
  String get failedToLike => 'Не вдалося вподобати';

  @override
  String get replies => 'Відповіді';

  @override
  String get reply => 'Відповісти';

  @override
  String get noRepliesYet => 'Відповідей поки немає';

  @override
  String get favouriteAnime => 'Улюблені аніме';

  @override
  String get favouriteManga => 'Улюблена манга';

  @override
  String get favouriteCharacters => 'Улюблені персонажі';

  @override
  String get favouriteStaff => 'Улюблена команда';

  @override
  String get favouriteStudios => 'Улюблені студії';

  @override
  String get noFavouritesYet => 'Улюбленого поки немає';

  @override
  String get yourStory => 'Твоя історія';

  @override
  String get copiedToClipboard => 'Скопійовано в буфер обміну';

  @override
  String get justNow => 'Щойно';

  @override
  String get openImage => 'Відкрити зображення';

  @override
  String get hideSpoiler => 'Сховати спойлер';

  @override
  String get showSpoiler => 'Показати спойлер';

  @override
  String get status => 'Статус';

  @override
  String get score => 'Оцінка';

  @override
  String get started => 'Розпочато';

  @override
  String get completed => 'Завершено';

  @override
  String get private => 'Приватне';

  @override
  String get hideFromStatusLists => 'Ховати зі списків статусів';

  @override
  String get totalRepeats => 'Усього повторів';

  @override
  String get other => 'Інше';

  @override
  String get customLists => 'Власні списки';

  @override
  String get activeDays => 'Активні дні';

  @override
  String get longestStreak => 'Найдовша серія днів';

  @override
  String get currentStreak => 'Поточна серія днів';

  @override
  String get tapOrHoverDay => 'Натисни або наведи на день';

  @override
  String get less => 'Менше';

  @override
  String get more => 'Більше';

  @override
  String epIn(int ep, String time) {
    return 'Серія $ep через $time';
  }

  @override
  String get sectionLoading => 'Завантаження';

  @override
  String get querySize => 'Розмір запиту';

  @override
  String get querySizeDesc =>
      'Один великий запит вантажить усі рядки (і весь профіль) за раз. Розділені запити надсилають малий запит на кожен рядок чи частину профілю: кожен швидкий, а частини з\'являються в міру надходження.';

  @override
  String get oneBig => 'Один великий';

  @override
  String get split => 'Розділені';

  @override
  String get sectionSocial => 'Соціальне';

  @override
  String get systemNotifications => 'Системні сповіщення';

  @override
  String get feedLayout => 'Макет стрічки';

  @override
  String sectionsShown(int shown, int total) {
    return 'Показано $shown з $total — натисни, щоб вибрати й упорядкувати';
  }

  @override
  String labelSections(String label) {
    return 'Секції: $label';
  }

  @override
  String get accountOptions => 'Опції акаунта';

  @override
  String get anilistAccountOptions => 'Опції акаунта AniList';

  @override
  String get sectionPrivacy => 'Приватність';

  @override
  String get hidePrivateEntries => 'Ховати приватні записи';

  @override
  String get hidePrivateEntriesDesc =>
      'Не показувати в стрічці записи, позначені приватними в AniList';

  @override
  String get anilistExcludeList => 'Сховати мій список';

  @override
  String get anilistExcludeListDesc =>
      'Не показувати на сторінках аніме та манґи тайтли, які вже є в твоєму AniList';

  @override
  String get anilistProfile => 'Профіль AniList';

  @override
  String get refreshFromAnilist => 'Оновити з AniList';

  @override
  String get couldNotUpdateAnilistSettings =>
      'Не вдалося оновити налаштування AniList';

  @override
  String get sectionNames => 'Імена';

  @override
  String get titleLanguage => 'Мова назв';

  @override
  String get titleLanguageDesc =>
      'Як записуються назви скрізь, напр. Attack on Titan / Shingeki no Kyojin / 進撃の巨人.';

  @override
  String get staffCharacterNames => 'Імена команди та персонажів';

  @override
  String get sectionLists => 'Списки';

  @override
  String get scoreFormat => 'Формат оцінок';

  @override
  String get sortListsBy => 'Сортувати списки за';

  @override
  String labelCustomLists(String label) {
    return 'Власні списки: $label';
  }

  @override
  String customListsCount(int count) {
    return 'Списків: $count — натисни, щоб додати чи видалити';
  }

  @override
  String get mergeActivities => 'Об\'єднувати активності';

  @override
  String minutesCount(int count) {
    return '$count хв';
  }

  @override
  String get timezone => 'Часовий пояс';

  @override
  String get notSet => 'Не задано';

  @override
  String get airingNotifications => 'Сповіщення про вихід серій';

  @override
  String get airingNotificationsDesc =>
      'Отримуй сповіщення, коли виходить серія тайтла зі списку підписок';

  @override
  String get displayAdultContent => 'Показувати контент для дорослих';

  @override
  String get displayAdultContentDesc =>
      'Включати тайтли 18+ у огляд, пошук і стрічки';

  @override
  String get restrictMessages => 'Обмежити повідомлення підписками';

  @override
  String get restrictMessagesDesc =>
      'Писати тобі можуть лише ті, на кого ти підписаний';

  @override
  String get sectionServices => 'Сервіси';

  @override
  String get novel => 'Новела';

  @override
  String labelService(String label) {
    return 'Сервіс: $label';
  }

  @override
  String nameSettings(String name) {
    return 'Налаштування $name';
  }

  @override
  String extensionBridgeOptions(String name) {
    return 'Опції з extension bridge для $name';
  }

  @override
  String extensionServiceFailed(String name, String error) {
    return '$name не вдалося запустити: $error';
  }

  @override
  String get importLists => 'Імпорт списків';

  @override
  String get importListsDesc =>
      'З бекапів Aniyomi, Mihon / Tachiyomi або Kotatsu';

  @override
  String get exportLists => 'Експорт списків';

  @override
  String get exportListsDesc => 'У бекап Aniyomi, Mihon або Kotatsu';

  @override
  String get sectionBrowse => 'Огляд';

  @override
  String get readingTab => 'Вкладка читання';

  @override
  String get readingTabDesc => 'Які розширення показує третя вкладка';

  @override
  String get firstTab => 'Перша вкладка';

  @override
  String get firstTabDesc =>
      'Які розширення показує перша вкладка. Виберіть мангу тут і роман на вкладці для читання, щоб скинути аніме з панелі';

  @override
  String get novelExtensions => 'Розширення роману';

  @override
  String get defaultFeed => 'Стрічка за замовчуванням';

  @override
  String get defaultFeedDesc => 'Який список відкриває джерело';

  @override
  String noServiceSupports(String type) {
    return 'Жоден сервіс не підтримує $type';
  }

  @override
  String sourcesLoading(String name, int loaded, int installed) {
    return '$name · завантажується джерел: $loaded з $installed';
  }

  @override
  String noExtensionServiceSupportsHere(String type) {
    return 'Жоден сервіс розширень тут не підтримує $type.';
  }

  @override
  String get loadDataFrom => 'Завантажити дані з';

  @override
  String noInstalledSourcesYet(String type) {
    return 'Встановлених джерел $type поки немає.';
  }

  @override
  String extensionNotInstalled(String name) {
    return 'Розширення для $name не встановлено';
  }

  @override
  String get thisSource => 'це джерело';

  @override
  String failedToAddRepository(String error) {
    return 'Не вдалося додати репозиторій: $error';
  }

  @override
  String installedType(String type) {
    return 'Встановлені: $type';
  }

  @override
  String availableType(String type) {
    return 'Доступні: $type';
  }

  @override
  String noInstalledExtensions(String type) {
    return 'Немає встановлених розширень $type';
  }

  @override
  String noAvailableExtensions(String type) {
    return 'Немає доступних розширень $type';
  }

  @override
  String get nothingToShowYet => 'Поки нічого показувати';

  @override
  String get addTitlesHint => 'Додай тайтли до списку, і вони з\'являться тут.';

  @override
  String get couldntLoad => 'Не вдалося завантажити';

  @override
  String get progressStyleHint =>
      'Таблетка й смуга накладаються на постер; «поза карткою» показує ту саму кількість звичайним текстом — обери щось одне.';

  @override
  String get nixManagedUpdate =>
      'Ця збірка керується Nix — запусти «nix flake update» у своєму flake і перезбери замість оновлення звідси';

  @override
  String autoUpdateFailed(String error) {
    return 'Автоматичне оновлення не вдалося ($error) — відкриваю сторінку завантаження';
  }

  @override
  String get unknownPreference => 'Невідома опція';

  @override
  String unsupportedPreferenceType(String type) {
    return 'Непідтримуваний тип опції $type';
  }

  @override
  String get notYetReleased => 'Ще не вийшло';

  @override
  String get notStarted => 'Ще не розпочато';

  @override
  String get country => 'Країна';

  @override
  String get sort => 'Сортування';

  @override
  String get chooseBackupDialog => 'Обери бекап Aniyomi, Mihon або Kotatsu';

  @override
  String get importListsHint =>
      'Перенеси бібліотеку з Aniyomi, Mihon / Tachiyomi або Kotatsu. Тайтли, обкладинки, прогрес і категорії збережуться.';

  @override
  String get chooseBackupFile => 'Обрати файл бекапу';

  @override
  String importAnimeCount(int count) {
    return 'Імпортувати аніме: $count';
  }

  @override
  String importMangaCount(int count) {
    return 'Імпортувати манги: $count';
  }

  @override
  String get mergeWithExisting => 'Об\'єднати з наявними списками';

  @override
  String get mergeWithExistingDesc =>
      'Зберігає те, що вже є; якщо вимкнено, замінює однакові тайтли';

  @override
  String get chooseAnother => 'Обрати інший';

  @override
  String get import => 'Імпорт';

  @override
  String animeCount(int count) {
    return 'Аніме: $count';
  }

  @override
  String mangaCount(int count) {
    return 'Манги: $count';
  }

  @override
  String savedPath(String path) {
    return 'Збережено: $path';
  }

  @override
  String exportFailed(String error) {
    return 'Не вдалося експортувати: $error';
  }

  @override
  String get nothingInLocalLists => 'У твоїх локальних списках поки нічого.';

  @override
  String exportsSummary(int anime, int manga) {
    return 'Експортує аніме: $anime і манги: $manga з твоїх локальних списків. Kotatsu підтримує лише мангу.';
  }

  @override
  String get saveToFolder => 'Зберегти в теку';

  @override
  String get formatAnimeManga => 'Аніме й манга · .tachibk';

  @override
  String get formatMangaTachibk => 'Лише манга · .tachibk';

  @override
  String get formatMangaZip => 'Лише манга · .zip';

  @override
  String get genres => 'Жанри';

  @override
  String get relations => 'Зв\'язки';

  @override
  String get recommendations => 'Рекомендації';

  @override
  String get openings => 'Опенінги';

  @override
  String get endings => 'Едінги';

  @override
  String get background => 'Передісторія';

  @override
  String get links => 'Посилання';

  @override
  String get rank => 'Ранг';

  @override
  String get members => 'Учасники';

  @override
  String get favorites => 'Улюблене';

  @override
  String get episodes => 'Серії';

  @override
  String get chapters => 'Розділи';

  @override
  String get volumes => 'Томи';

  @override
  String get format => 'Формат';

  @override
  String get source => 'Першоджерело';

  @override
  String get duration => 'Тривалість';

  @override
  String minutesPerEpisode(int minutes) {
    return '$minutes хв за серію';
  }

  @override
  String get rating => 'Рейтинг';

  @override
  String get studio => 'Студія';

  @override
  String get serialization => 'Видання';

  @override
  String get season => 'Сезон';

  @override
  String get year => 'рік';

  @override
  String get filterAny => 'Будь-який';

  @override
  String get broadcast => 'Мовлення';

  @override
  String get aired => 'Виходило';

  @override
  String get published => 'Опубліковано';

  @override
  String get popularity => 'Популярність';

  @override
  String get community => 'Спільнота';

  @override
  String get watching => 'Дивлюсь';

  @override
  String get reading => 'Читаю';

  @override
  String get dropped => 'Покинуто';

  @override
  String get unfinished => 'Незакінчений';

  @override
  String get planned => 'Заплановано';

  @override
  String get trailers => 'Трейлери';

  @override
  String get ratings => 'Оцінки';

  @override
  String get originalTitle => 'Оригінал';

  @override
  String get titleLabel => 'Назва';

  @override
  String get votes => 'Голоси';

  @override
  String get watchedStat => 'Переглянуто';

  @override
  String get runtime => 'Тривалість';

  @override
  String get director => 'Режисер';

  @override
  String get network => 'Мережа';

  @override
  String get certification => 'Сертифікація';

  @override
  String get airs => 'Виходить';

  @override
  String get budget => 'Бюджет';

  @override
  String get revenue => 'Збори';

  @override
  String get released => 'Вийшло';

  @override
  String get tags => 'Теги';

  @override
  String get author => 'Автор';

  @override
  String get born => 'Народився(-лась)';

  @override
  String get died => 'Померла';

  @override
  String get birthplace => 'Місце народження';

  @override
  String get department => 'відділ';

  @override
  String get website => 'Вебсайт';

  @override
  String get established => 'Засновано';

  @override
  String get manhwa => 'Манхва';

  @override
  String get manhua => 'Маньхуа';

  @override
  String get novels => 'Новели';

  @override
  String get thisMonth => 'Цього місяця';

  @override
  String get movies => 'Фільми';

  @override
  String get shows => 'Шоу';

  @override
  String get moviesWatched => 'Переглянуті фільми';

  @override
  String get showsWatched => 'Шоу переглянуто';

  @override
  String get moviesCollected => 'Фільми зібрані';

  @override
  String get showsCollected => 'Зібрано шоу';

  @override
  String get rewatching => 'Передивляюсь';

  @override
  String get rereading => 'Перечитую';

  @override
  String get watchedStatus => 'Переглянуто';

  @override
  String get planning => 'Планую';

  @override
  String get paused => 'Відкладено';

  @override
  String get watch => 'Дивитись';

  @override
  String get read => 'Читати';

  @override
  String get finished => 'Завершено';

  @override
  String get releasing => 'Виходить';

  @override
  String get cancelled => 'Скасовано';

  @override
  String get hiatus => 'Перерва';

  @override
  String get remove => 'Прибрати';

  @override
  String syncToService(String service) {
    return 'Синхронізувати з $service';
  }

  @override
  String syncedToService(String service) {
    return 'Синхронізовано з $service';
  }

  @override
  String get latestReleases => 'Свіжі релізи';

  @override
  String get topRated => 'Найвища оцінка';

  @override
  String localSection(String title) {
    return '$title · Локально';
  }

  @override
  String get localEntryNote =>
      'Цей тайтл є лише в локальному списку на цьому пристрої. Редагування тут вимкнено, бо воно може конфліктувати зі списком акаунта; видалити його все ж можна.';

  @override
  String get cardPresetPoster => 'Постер';

  @override
  String get cardPresetCard => 'Картка';

  @override
  String get cardPresetCozy => 'Затишний';

  @override
  String get sortTopRated => 'Найвища оцінка';

  @override
  String get sortMostPopular => 'Найпопулярніше';

  @override
  String get sortTrending => 'У тренді';

  @override
  String get sortNewest => 'Найновіше';

  @override
  String get sortAz => 'A–Z';

  @override
  String get sortMostFavourited => 'Найбільш улюблене';

  @override
  String get anyCountry => 'Будь-яка країна';

  @override
  String get orderScore => 'Оцінка';

  @override
  String get orderTitle => 'Назва';

  @override
  String get orderLastUpdated => 'Останнє оновлення';

  @override
  String get orderLastAdded => 'Останнє додане';

  @override
  String get never => 'Ніколи';

  @override
  String get always => 'Завжди';

  @override
  String get scorePoint100 => '100 балів';

  @override
  String get scorePoint10Decimal => '10 балів із десятковими';

  @override
  String get scorePoint10 => '10 балів';

  @override
  String get scorePoint5 => '5 зірок';

  @override
  String get scorePoint3 => '3 смайли';

  @override
  String hoursCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count години',
      many: '$count годин',
      few: '$count години',
      one: '$count година',
    );
    return '$_temp0';
  }

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count днів',
      few: '$count дні',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String weeksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тижня',
      many: '$count тижнів',
      few: '$count тижні',
      one: '$count тиждень',
    );
    return '$_temp0';
  }

  @override
  String get resumeTitle => 'Продовжити';

  @override
  String get resumeSourceMissing =>
      'Встанови джерело цього тайтла, щоб продовжити';

  @override
  String get resumeRemove => 'Прибрати з «Продовжити»';

  @override
  String resumeAt(String time) {
    return 'Залишилось $time';
  }

  @override
  String resumePage(int page, int total) {
    return 'Сторінка $page з $total';
  }

  @override
  String get continueWatching => 'Продовжити перегляд';

  @override
  String splitSection(String section, String kind) {
    return '$section · $kind';
  }

  @override
  String get continueReading => 'Продовжити читання';

  @override
  String get favouriteAnimeSection => 'Улюблені аніме';

  @override
  String get favouriteMangaSection => 'Улюблена манга';

  @override
  String get plannedAnime => 'Заплановані аніме';

  @override
  String get plannedManga => 'Заплановані манги';

  @override
  String get completedAnime => 'Завершені аніме';

  @override
  String get completedManga => 'Завершені манги';

  @override
  String get hiddenMedia => 'Приховані медіа';

  @override
  String get recentUpdates => 'Нещодавні оновлення';

  @override
  String get trendingNow => 'Зараз у тренді';

  @override
  String get popularThisSeason => 'Популярне цього сезону';

  @override
  String get trendingMovies => 'Фільми в тренді';

  @override
  String get topRatedSeries => 'Серіали з найвищою оцінкою';

  @override
  String get mostFavouriteSeries => 'Найулюбленіші серіали';

  @override
  String get popularAnime => 'Популярні аніме';

  @override
  String get trendingManhwa => 'Манхви в тренді';

  @override
  String get trendingNovels => 'Новели в тренді';

  @override
  String get topRatedManga => 'Манга з найвищою оцінкою';

  @override
  String get mostFavouriteManga => 'Найулюбленіша манга';

  @override
  String get popularManga => 'Популярна манга';

  @override
  String get topMovies => 'Топ фільмів';

  @override
  String get topOna => 'Топ ONA';

  @override
  String get topOva => 'Топ OVA';

  @override
  String get mostPopular => 'Найпопулярніше';

  @override
  String get mostFavourite => 'Найулюбленіше';

  @override
  String get upcoming => 'Незабаром';

  @override
  String get topManga => 'Топ манги';

  @override
  String get topManhwa => 'Топ манхв';

  @override
  String get topManhua => 'Топ маньхуа';

  @override
  String get topNovels => 'Топ новел';

  @override
  String get topOneShots => 'Топ ваншотів';

  @override
  String get trendingMoviesToday => 'Фільми в тренді сьогодні';

  @override
  String get trendingShowsToday => 'Шоу в тренді сьогодні';

  @override
  String get trendingMoviesWeek => 'Фільми в тренді цього тижня';

  @override
  String get trendingShowsWeek => 'Шоу в тренді цього тижня';

  @override
  String get mostWatchedMoviesMonth => 'Найпереглядуваніші фільми місяця';

  @override
  String get mostWatchedShowsMonth => 'Найпереглядуваніші шоу місяця';

  @override
  String get trendingThisWeek => 'У тренді цього тижня';

  @override
  String get mostWatchedThisMonth => 'Найпереглядуваніше цього місяця';

  @override
  String get repoLinksAdded => 'Посилання на репозиторії додано!';

  @override
  String repoLinkConfirm(String url) {
    return 'Додати це сховище?\n\n$url\n\nДодавайте репозиторії лише з джерел, яким довіряєте.';
  }

  @override
  String get errorGettingAnilistData => 'Помилка отримання даних з AniList.';

  @override
  String get navInfo => 'ІНФО';

  @override
  String get navComments => 'КОМЕНТАРІ';

  @override
  String get playerNotAvailable => 'Плеєр поки недоступний';

  @override
  String deepLinkInitialError(String error) {
    return 'Помилка отримання початкового deep link: $error';
  }

  @override
  String deepLinkOpenError(String error) {
    return 'Помилка відкриття посилання: $error';
  }

  @override
  String linkCantBeOpened(String link) {
    return 'Це посилання не можна відкрити: $link';
  }

  @override
  String linkOpenError(String error) {
    return 'Помилка відкриття посилання: $error';
  }

  @override
  String get progress => 'Прогрес';

  @override
  String get notes => 'Нотатки';

  @override
  String serviceNotFound(String id) {
    return 'Сервіс «$id» не знайдено';
  }

  @override
  String get glassEffectEnabled => 'Скляний ефект увімкнено';

  @override
  String get glassEffectDisabled => 'Скляний ефект вимкнено';

  @override
  String get materialYouEnabled => 'Material You увімкнено';

  @override
  String get materialYouDisabled => 'Material You вимкнено';

  @override
  String get darkModeEnabled => 'Темний режим увімкнено';

  @override
  String get darkModeDisabled => 'Темний режим вимкнено';

  @override
  String get animeList => 'Список аніме';

  @override
  String get mangaList => 'Список манги';

  @override
  String ownerAnimeList(String owner) {
    return 'Список аніме: $owner';
  }

  @override
  String ownerMangaList(String owner) {
    return 'Список манги: $owner';
  }

  @override
  String get loadingList => 'Завантаження списку';

  @override
  String get earlier => 'Раніше';

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня тому',
      many: '$count днів тому',
      few: '$count дні тому',
      one: '$count день тому',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count години тому',
      many: '$count годин тому',
      few: '$count години тому',
      one: '$count годину тому',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилини тому',
      many: '$count хвилин тому',
      few: '$count хвилини тому',
      one: '$count хвилину тому',
    );
    return '$_temp0';
  }

  @override
  String minutesAgoShort(int count) {
    return '$count хв тому';
  }

  @override
  String hoursAgoShort(int count) {
    return '$count год тому';
  }

  @override
  String daysAgoShort(int count) {
    return '$count дн. тому';
  }

  @override
  String weeksAgoShort(int count) {
    return '$count тиж. тому';
  }

  @override
  String get couldntLoadSource => 'Не вдалося завантажити це джерело';

  @override
  String get followers => 'Підписники';

  @override
  String couldntLoadTitle(String title) {
    return 'Не вдалося завантажити $title';
  }

  @override
  String userTitle(String name, String title) {
    return '$name · $title';
  }

  @override
  String get couldntLoadProfile => 'Не вдалося завантажити цей профіль';

  @override
  String get profile => 'Профіль';

  @override
  String get feed => 'Стрічка';

  @override
  String get stats => 'Статистика';

  @override
  String get received => 'Отримані';

  @override
  String get sent => 'Надіслані';

  @override
  String get global => 'Глобальна';

  @override
  String get couldntLoadPage => 'Не вдалося завантажити цю сторінку';

  @override
  String get couldntLoadAllDetails => 'Не вдалося завантажити всі деталі';

  @override
  String get series => 'Серіали';

  @override
  String get studios => 'Студії';

  @override
  String get users => 'Користувачі';

  @override
  String repositoriesTitle(String type) {
    return 'Репозиторії: $type';
  }

  @override
  String get repositoryUrl => 'URL репозиторію';

  @override
  String get downloadingRepository => 'Завантаження репозиторію…';

  @override
  String get noRepositories => 'Репозиторіїв не додано';

  @override
  String repoExtensionsCount(String count) {
    return 'Розширень: $count';
  }

  @override
  String get searchExtensions => 'Пошук розширень...';

  @override
  String deletePluginTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String get deletePluginMessage => 'Точно хочеш видалити цей плагін?';

  @override
  String pluginDeleted(String name) {
    return '$name видалено';
  }

  @override
  String pluginNotInRepo(String name) {
    return '$name немає в налаштованому репозиторії';
  }

  @override
  String get pluginFetchFailed => 'Не вдалося отримати інформацію про плагін';

  @override
  String installPluginTitle(String name) {
    return 'Встановити $name';
  }

  @override
  String get installedState => 'Встановлено';

  @override
  String updatePluginTitle(String name) {
    return 'Оновити $name';
  }

  @override
  String get errorLabel => 'Помилка:';

  @override
  String get stackTraceDetails => 'Деталі (стек викликів)';

  @override
  String get shareLogFile => 'Поділитися файлом логів';

  @override
  String get copyLogs => 'Копіювати логи';

  @override
  String noListToEdit(String service) {
    return 'У $service немає списку для редагування';
  }

  @override
  String get couldNotReadFile => 'Не вдалося прочитати цей файл';

  @override
  String importedSummary(int anime, int manga) {
    return 'Імпортовано аніме: $anime, манги: $manga';
  }

  @override
  String alreadyThere(int count) {
    return ' · вже є: $count';
  }

  @override
  String get airingNow => 'Виходить зараз';

  @override
  String get topRatedMovies => 'Фільми з найвищою оцінкою';

  @override
  String get koreanDramas => 'Корейські дорами';

  @override
  String get chineseDramas => 'Китайські дорами';

  @override
  String get japaneseDramas => 'Японські дорами';

  @override
  String get thaiDramas => 'Тайські дорами';

  @override
  String get turkishDramas => 'Турецькі серіали';

  @override
  String get miniSeries => 'Мінісеріали';

  @override
  String get topRatedShows => 'Шоу з найвищою оцінкою';

  @override
  String get recommendedSection => 'Рекомендоване';

  @override
  String get syncRow => 'Синхронізація списків';

  @override
  String get syncRowDesc =>
      'Віддзеркали список одного сервісу на інші свої акаунти';

  @override
  String get syncTitle => 'Синхронізація';

  @override
  String get syncMainService => 'Головний сервіс';

  @override
  String get syncMainServiceDesc =>
      'Його список — еталон; усі інші сервіси, куди ти ввійшов(-ла), оновлюються під нього';

  @override
  String get syncAuto => 'Автосинхронізація';

  @override
  String get syncAutoDesc =>
      'Завантажувати й синхронізувати у фоні під час запуску застосунку та кожні 30 хвилин';

  @override
  String get syncAddMissing => 'Додавати відсутні записи';

  @override
  String get syncAddMissingDesc =>
      'Також додавати записи, яких ще немає в іншому сервісі';

  @override
  String get syncDelete => 'Видаліть те, чого немає в основному сервісі';

  @override
  String get syncDeleteDesc =>
      'Видаліть записи з інших служб, яких немає в основному списку. Видаляються лише записи, які можна зіставити з назвою, тому такі речі, як фільми та серіали Simkl, залишаються';

  @override
  String get syncDeleteTitle => 'Видалити записи?';

  @override
  String syncDeleteConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записів',
      one: '1 запис',
    );
    return '$_temp0 яких немає у вашому основному списку, буде видалено з інших служб. Це неможливо скасувати.';
  }

  @override
  String get syncDeleteAction => 'Видалити';

  @override
  String get syncToDelete => 'Щоб видалити';

  @override
  String get syncDeletedNote => 'Буде видалено';

  @override
  String get syncOnlyForward => 'Зберігати більший прогрес';

  @override
  String get syncOnlyForwardDesc =>
      'Не зменшувати прогрес у сервісі, де він уже більший';

  @override
  String get animePlanetWontWatch => 'Не буде дивитися';

  @override
  String get animePlanetWontRead => 'Читати не буде';

  @override
  String get animePlanetNewList => 'Нова назва списку';

  @override
  String get syncPrivate => 'Приватні записи';

  @override
  String get syncPrivateDesc =>
      'Що робити з записами, які ви залишаєте приватними. Служба з приватною опцією робить їх приватними; інші показали б їх публічно';

  @override
  String get syncPrivateModeAsk => 'Запитуйте';

  @override
  String get syncPrivateModeSync => 'Синхронізувати їх';

  @override
  String get syncPrivateModeSkip => 'Пропустіть їх';

  @override
  String get syncPrivateTitle => 'Приватні записи';

  @override
  String syncPrivateAsk(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи є приватними',
      one: '1 запис приватний',
    );
    return '$_temp0. Сервіси з приватною опцією (AniList, Kitsu, MangaBaka) отримають їх як приватні; інші служби не мають приватних опцій і показуватимуть їх публічно. Синхронізувати їх? Ваша відповідь запам\'ятовується; змінити його в розділі Параметри синхронізації.';
  }

  @override
  String get syncPrivateInclude => 'Синхронізувати їх';

  @override
  String get syncPrivateSkip => 'Пропустіть їх';

  @override
  String get syncFetch => 'Отримати';

  @override
  String get syncFetchAgain => 'Отримати знову';

  @override
  String get syncAll => 'Синхронізувати все';

  @override
  String get syncStop => 'Стоп';

  @override
  String get syncResume => 'Продовжити';

  @override
  String get syncNothingToSync =>
      'Цей сервіс не можна синхронізувати для цього типу';

  @override
  String get syncNoTargets => 'Увійди в інший сервіс, щоб синхронізуватись';

  @override
  String get syncLoadingMap => 'Завантаження зіставлення ID';

  @override
  String get syncComparing => 'Порівнюємо списки';

  @override
  String get syncIntro =>
      'Обери головний сервіс і натисни «Отримати». Кожен сервіс опитується один раз за твоїм списком, а потім порівнюється з головним.';

  @override
  String get syncStateSynced => 'Синхронізовано';

  @override
  String get syncStateOutdated => 'Не синхронізовано';

  @override
  String get syncStateMissing => 'Немає в списку';

  @override
  String get syncStateUnmapped => 'Немає збігу';

  @override
  String syncPaused(String time) {
    return 'Очікуємо ліміт запитів, продовжимо через $time';
  }

  @override
  String syncOnlyIn(int count, String name) {
    return '$count лише в $name, не чіпаємо';
  }

  @override
  String syncProgressOf(int done, int total) {
    return '$done з $total';
  }

  @override
  String get syncNothingHere => 'Нічого показувати';

  @override
  String syncLimits(int used, int max, String window) {
    return 'Використано запитів: $used з $max за $window';
  }

  @override
  String get syncMinute => 'хвилину';

  @override
  String get syncDay => 'день';

  @override
  String get syncNotInList => 'Ще не в списку';

  @override
  String get syncCleared => 'План очищено';

  @override
  String get syncClear => 'Очистити';

  @override
  String get syncOptions => 'Опції';

  @override
  String get syncShared => 'Ділить запис з іншим елементом';

  @override
  String syncNotFound(String service) {
    return 'Не знайдено в $service';
  }

  @override
  String syncService(String service, int count) {
    return 'Синхронізувати $service ($count)';
  }

  @override
  String get syncOnEdit => 'Миттєва синхронізація';

  @override
  String get syncOnEditDesc =>
      'Одразу надсилати кожну зміну прогресу й списку в інші сервіси, куди ти ввійшов(-ла)';

  @override
  String syncRemoved(String services) {
    return 'Видалено з $services';
  }

  @override
  String syncPushed(String services) {
    return 'Синхронізовано з $services';
  }

  @override
  String syncPushFailed(String service, String error) {
    return '$service: $error';
  }

  @override
  String get syncRateLimited => 'Ліміт запитів, спробуй за хвилину';

  @override
  String get syncAhead => 'Хто попереду';

  @override
  String get syncAheadDesc =>
      'У обидва боки: для кожного тайтла перемагає запис із найбільшим прогресом і копіюється в усі інші сервіси';

  @override
  String syncAheadFrom(String service) {
    return 'З $service';
  }

  @override
  String get syncConfirm => 'Перевірити перед синхронізацією';

  @override
  String get syncConfirmDesc =>
      'Показати, що змінить «Синхронізувати все» і скільки потрібно запитів';

  @override
  String get syncPreviewTitle => 'Готово до синхронізації';

  @override
  String syncPreviewLine(int updates, int adds) {
    return 'Оновлень: $updates, додати: $adds';
  }

  @override
  String syncPreviewRequests(int count) {
    return 'Приблизно запитів: $count';
  }

  @override
  String syncPreviewLookups(int count) {
    return 'Спершу потрібен пошук ID: $count';
  }

  @override
  String get syncPreviewNothing => 'Нічого змінювати';

  @override
  String get syncStart => 'Старт';

  @override
  String get syncRetry => 'Повторити';

  @override
  String get syncSkip => 'Пропустити цей елемент';

  @override
  String get syncInclude => 'Знову включити цей елемент';

  @override
  String get syncSkippedLabel => 'Пропущено';

  @override
  String get syncChanges => 'Відмінності';

  @override
  String get syncChangeStatus => 'Статус';

  @override
  String get syncChangeProgress => 'Прогрес';

  @override
  String get syncChangeScore => 'Оцінка';

  @override
  String get syncChangeDates => 'Дати';

  @override
  String get syncChangeRepeat => 'Кількість переглядів';

  @override
  String get syncFailedReason => 'Чому не вдалося';

  @override
  String get syncSkippedHint =>
      'Пропущені елементи не чіпаються, навіть після повторного отримання';

  @override
  String get commentsRules => 'Правила коментування';

  @override
  String get commentsRulesBody =>
      'ПОРУШИШ БУДЬ-ЯКЕ ПРАВИЛО — ВИЛЕТИШ\n\n1. Жодного расизму, дискримінації чи мови ворожнечі\n2. Жодного спаму чи самореклами\n3. Категорично жодного NSFW\n4. Тільки англійська, без винятків\n5. Жодної підміни особи, цькування чи образ\n6. Жодного нелегального контенту чи крайньої неповаги до будь-якого фандому\n7. Не проси й не поширюй репозиторії чи розширення\n8. Спойлери лише під тегом спойлера й з попередженням\n9. Жодної сексуалізації чи недоречних коментарів щодо неповнолітніх персонажів\n10. Якщо це неправильно, не постуй!';

  @override
  String get commentsRulesAccept => 'Зрозуміло';

  @override
  String get commentsSortNewest => 'Найновіші';

  @override
  String get commentsSortOldest => 'Найстаріші';

  @override
  String get commentsSortHighest => 'Найвища оцінка';

  @override
  String get commentsSortLowest => 'Найнижча оцінка';

  @override
  String commentsEpisodeShort(int number) {
    return 'Серія $number';
  }

  @override
  String commentsChapterShort(int number) {
    return 'Розд. $number';
  }

  @override
  String get commentsFilterEpisodeTitle => 'Фільтр за серією';

  @override
  String get commentsFilterChapterTitle => 'Фільтр за розділом';

  @override
  String get commentsFilterTagTitle => 'Введи номер серії або розділу';

  @override
  String get commentsFilterHint => 'Номер';

  @override
  String get commentsFilterApply => 'Фільтр';

  @override
  String get commentsFilterClear => 'Показати все';

  @override
  String get commentsPlaceholder => 'Додай коментар…';

  @override
  String commentsReplyingTo(String name) {
    return 'Відповідь для $name';
  }

  @override
  String get commentsSend => 'Надіслати';

  @override
  String get commentsTagButton => 'Тег';

  @override
  String commentsTagTitle(String label) {
    return 'Тег $label (необов\'язково)';
  }

  @override
  String get commentsTagEpisode => 'серія';

  @override
  String get commentsTagChapter => 'розділ';

  @override
  String commentsTagRange(int total) {
    return '1–$total';
  }

  @override
  String commentsTagNumber(String label) {
    return 'Номер: $label';
  }

  @override
  String commentsTagTooHigh(int total) {
    return 'Тег не може перевищувати загальну кількість ($total)';
  }

  @override
  String get commentsNoTag => 'Без тега';

  @override
  String get commentsSpoiler => 'Спойлер';

  @override
  String get commentsGif => 'GIF';

  @override
  String get commentsGifSearch => 'Пошук GIF';

  @override
  String get commentsGifEmpty => 'GIF не знайдено';

  @override
  String get commentsEmptyText => 'Коментар не може бути порожнім';

  @override
  String get commentsBannedYou => 'Тобі заборонено коментувати';

  @override
  String get commentsEdited => 'Коментар змінено';

  @override
  String get commentsDeleted => 'Коментар видалено';

  @override
  String get commentsDeletedPlaceholder => '[видалено]';

  @override
  String get commentsReported => 'Скаргу на коментар надіслано';

  @override
  String get commentsUserBanned => 'Користувача забанено';

  @override
  String get commentsReport => 'Поскаржитись';

  @override
  String get commentsReportAsk => 'Поскаржитись модераторам на цей коментар?';

  @override
  String get commentsDelete => 'Видалити';

  @override
  String get commentsDeleteAsk => 'Цей коментар буде видалено для всіх.';

  @override
  String get commentsBan => 'Забанити';

  @override
  String get commentsBanAsk => 'Заборонити цьому користувачу коментувати?';

  @override
  String get commentsCopy => 'Копіювати';

  @override
  String get commentsViewReply => 'Показати 1 відповідь';

  @override
  String commentsViewReplies(int count) {
    return 'Показати відповіді: $count';
  }

  @override
  String get commentsHideReplies => 'Сховати відповіді';

  @override
  String get commentsLoadMore => 'Завантажити ще коментарі';

  @override
  String get commentsEmpty => 'Коментарів поки немає. Будь першим!';

  @override
  String get commentsEmptyFiltered => 'Для цього фільтра коментарів немає';

  @override
  String get commentsSignIn =>
      'Увійди в AniList, щоб читати й писати коментарі';

  @override
  String get commentsSignInMessage =>
      'Коментарі спільні для всіх сервісів і використовують твій акаунт AniList.';

  @override
  String get commentsUnavailable => 'Коментарі для цього тайтла недоступні';

  @override
  String get commentsUnavailableMessage =>
      'Його не вдалося зіставити із записом AniList.';

  @override
  String get commentsDisabled => 'Коментарі вимкнено';

  @override
  String get commentsDisabledMessage =>
      'Увімкнути їх знову можна в Налаштування › Загальні.';

  @override
  String get commentsOffline => 'Не вдалося завантажити коментарі';

  @override
  String get commentsSingleTitle => 'Показано один коментар';

  @override
  String get commentsShowAll => 'Показати всі коментарі';

  @override
  String get commentsSettingsHeader => 'Коментарі';

  @override
  String get commentsSettingEnabled => 'Коментарі';

  @override
  String get commentsSettingEnabledDesc =>
      'Показувати вкладку коментарів у тайтлах і входити на сервер коментарів через твій акаунт AniList';

  @override
  String get commentsSettingAlerts => 'Сповіщення про відповіді';

  @override
  String get commentsSettingAlertsDesc =>
      'Сповіщати, коли хтось відповідає на мої коментарі';

  @override
  String get commentsNoticeReplyTitle => 'Нова відповідь на коментар';

  @override
  String commentsNoticeReply(String name) {
    return '$name відповів(-ла) на твій коментар';
  }

  @override
  String get commentsNoticeWarningTitle => 'Ти отримав(-ла) попередження';

  @override
  String get commentsNoticeWarning => 'Будь уважнішим(-ою) до своїх коментарів';

  @override
  String get commentsNoticeUpdateTitle => 'Оновлення від Dantotsu';

  @override
  String get barcodeTitle => 'Сканувати штрихкод';

  @override
  String get barcodeTooltip => 'Знайди мангу чи новелу за штрихкодом';

  @override
  String get barcodeIntro =>
      'Наведи камеру на штрихкод на звороті тому або введи ISBN.';

  @override
  String get barcodeIntroManual =>
      'Введи ISBN, надрукований над штрихкодом на звороті тому.';

  @override
  String get barcodeIsbnHint => 'ISBN';

  @override
  String get barcodeInvalid => 'Це недійсний ISBN';

  @override
  String barcodeNotFound(String isbn) {
    return 'Книгу не знайдено для $isbn';
  }

  @override
  String get barcodeCameraDenied =>
      'Камера недоступна. Дозволь доступ до камери або введи ISBN.';

  @override
  String get themesTitle => 'Опенінги й едінги';

  @override
  String get themesPlayVideo => 'Відтворити відео';

  @override
  String get themesPlayAudio => 'Відтворити лише звук';

  @override
  String get themesOpenSite => 'Відкрити на AnimeThemes';

  @override
  String get themesCredit => 'Теми з AnimeThemes';

  @override
  String get themesVersions => 'Версії';

  @override
  String get sauceTitle => 'Знайти джерело';

  @override
  String get sauceIntro =>
      'Завантаж сторінку манги чи арт або встав посилання, щоб знайти, звідки це.';

  @override
  String get sauceKeyTitle => 'API-ключ SauceNAO';

  @override
  String get sauceKeyHint => 'Необов\'язково, збільшує денний ліміт пошуку';

  @override
  String get sauceKeyDesc =>
      'Отримай безкоштовний ключ на saucenao.com/user.php';

  @override
  String get sauceOpen => 'Відкрити джерело';

  @override
  String get sauceCredit => 'Пошук зображень від SauceNAO';

  @override
  String get sauceEmpty => 'Збігів не знайдено';

  @override
  String get sauceTooltip => 'Знайти джерело сторінки манги чи арту';

  @override
  String get trendzTitle => 'Аніме-чарти';

  @override
  String get trendzAnime => 'Аніме';

  @override
  String get trendzFemale => 'Жіночі персонажі';

  @override
  String get trendzMale => 'Чоловічі персонажі';

  @override
  String get trendzCouple => 'Пари';

  @override
  String get trendzOpening => 'Opening themes';

  @override
  String get trendzEnding => 'Ending themes';

  @override
  String get trendzCredit => 'Щотижневі чарти від AniTrendz';

  @override
  String get trendzNew => 'НОВЕ';

  @override
  String get trendzEmpty => 'Чарт порожній';

  @override
  String get shareCard => 'Картка для поширення';

  @override
  String get shareCardList => 'Картка списку для поширення';

  @override
  String get shareCardSaved => 'Картку збережено';

  @override
  String get shareCardFailed => 'Не вдалося створити картку';

  @override
  String get shareCardListEmpty => 'У твоєму списку поки нічого поширювати';

  @override
  String get shareCardTop => 'Мої топ-вибори';

  @override
  String themesEpisodes(String eps) {
    return 'Серії: $eps';
  }

  @override
  String sauceSimilarity(String percent) {
    return 'Збіг $percent%';
  }

  @override
  String trendzWeek(String week, String season) {
    return 'Тиждень $week · $season';
  }

  @override
  String trendzVotes(String count) {
    return 'Голосів: $count';
  }

  @override
  String trendzPeak(String rank) {
    return 'Пік: #$rank';
  }

  @override
  String trendzWeeks(String count) {
    return 'Тижнів у топ-10: $count';
  }

  @override
  String get imageSearchTitle => 'Пошук за зображенням';

  @override
  String get imageSearchTooltip => 'Знайти аніме за скриншотом';

  @override
  String get imageSearchIntro =>
      'Обери скриншот або встав посилання на зображення, і trace.moe знайде серію та момент, звідки воно.';

  @override
  String get imageSearchPick => 'Обрати зображення';

  @override
  String get imageSearchLinkHint => 'Встав посилання на зображення';

  @override
  String get imageSearchGo => 'Пошук';

  @override
  String get imageSearchEmpty => 'Збігів не знайдено';

  @override
  String get imageSearchAdult => '18+';

  @override
  String imageSearchEpisode(String number) {
    return 'Серія $number';
  }

  @override
  String imageSearchAt(String time) {
    return 'на $time';
  }

  @override
  String get imageSearchPreview => 'Попередній перегляд кліпу';

  @override
  String imageSearchSimilarity(int percent) {
    return 'Збіг $percent%';
  }

  @override
  String get imageSearchCredit => 'Працює на trace.moe';

  @override
  String get imageSearchOpenFailed => 'Не вдалося відкрити цей тайтл';

  @override
  String get groups => 'Групи';

  @override
  String get groupsYours => 'Твої групи';

  @override
  String get groupsPopular => 'Популярні';

  @override
  String get groupsNew => 'Нові';

  @override
  String get groupsFeatured => 'Рекомендовані';

  @override
  String get groupsSearch => 'Пошук груп';

  @override
  String get groupsAll => 'Усі';

  @override
  String get groupsEmpty => 'Груп не знайдено';

  @override
  String get groupsEmptyYours => 'Ти ще не вступив(-ла) до жодної групи';

  @override
  String get groupsSignIn =>
      'Увійди, щоб побачити групи, до яких ти вступив(-ла)';

  @override
  String groupsMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count учасника',
      many: '$count учасників',
      few: '$count учасники',
      one: '$count учасник',
    );
    return '$_temp0';
  }

  @override
  String get groupsJoin => 'Вступити';

  @override
  String get groupsJoined => 'Ти в групі';

  @override
  String get groupsLeave => 'Вийти з групи';

  @override
  String get groupsLeaveAsk =>
      'Ти перестанеш бачити пости цієї групи у своїй стрічці.';

  @override
  String get groupsJoinFailed =>
      'Не вдалося вступити до групи, можливо, вона лише за запрошеннями';

  @override
  String get groupsLeaveFailed => 'Не вдалося вийти з групи';

  @override
  String get groupsPosts => 'Пости';

  @override
  String get groupsMembersTab => 'Учасники';

  @override
  String get groupsAbout => 'Про групу';

  @override
  String get groupsRules => 'Правила';

  @override
  String get groupsPrivacyOpen => 'Відкрита';

  @override
  String get groupsPrivacyRestricted => 'Обмежена';

  @override
  String get groupsPrivacyClosed => 'Закрита';

  @override
  String get groupsAdult => '18+';

  @override
  String get groupsRoleAdmin => 'Адмін';

  @override
  String get groupsRoleMod => 'Модер';

  @override
  String get groupsCouldntLoad => 'Не вдалося завантажити цю групу';

  @override
  String get groupsNewPost => 'Опублікувати в групі';

  @override
  String get groupsPostHint => 'Поділись чимось із групою';

  @override
  String get groupsOpenInBrowser => 'Відкрити в браузері';

  @override
  String get groupsCategory => 'Категорія';

  @override
  String get groupsLanguage => 'Мова';

  @override
  String get groupsCreated => 'Створено';

  @override
  String groupsLeaders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лідера',
      many: '$count лідерів',
      few: '$count лідери',
      one: '$count лідер',
    );
    return '$_temp0';
  }

  @override
  String get groupsPrivacy => 'Приватність';

  @override
  String get notificationsAll => 'Усі';

  @override
  String get notificationsAiring => 'Вихід серій';

  @override
  String get notificationsMedia => 'Нові тайтли';

  @override
  String get notificationsReplies => 'Відповіді';

  @override
  String get notificationsMentions => 'Згадки';

  @override
  String get notificationsMessages => 'Повідомлення';

  @override
  String get notificationsLikes => 'Вподобайки';

  @override
  String get notificationsFollows => 'Підписки';

  @override
  String get notificationsNoServices =>
      'Жоден сервіс, куди ти ввійшов(-ла), не має сповіщень';

  @override
  String get notificationsNoServicesMessage =>
      'Увійди в сервіс, що надсилає сповіщення, і вони з\'являться тут.';

  @override
  String get notificationsEmptyKind => 'У цій категорії поки нічого';

  @override
  String get notificationsCommentsEmpty => 'Немає сповіщень про коментарі';

  @override
  String get notificationsCommentsEmptyMessage =>
      'Тут з\'являться відповіді на твої коментарі та оголошення від Dantotsu.';

  @override
  String get notificationsSettings => 'Налаштування сповіщень';

  @override
  String get notificationsPollTitle => 'Перевіряти нові сповіщення';

  @override
  String notificationsPollDesc(int minutes) {
    return 'Кожні $minutes хв, поки застосунок відкритий';
  }

  @override
  String get notificationsNotifyAbout => 'Сповіщати про';

  @override
  String get notificationsCommentsHeader => 'Сповіщення про коментарі';

  @override
  String systemNotificationsDescFor(String service) {
    return 'Показувати системне сповіщення про кожне непрочитане сповіщення $service, поки застосунок працює.';
  }

  @override
  String get notificationsTestSent => 'Тестове сповіщення надіслано';

  @override
  String get notificationsTestDenied =>
      'Сповіщення для Dartotsu не дозволено. Увімкни їх у налаштуваннях системи.';

  @override
  String get notificationsTestHint =>
      'Утримуй, щоб надіслати тестове сповіщення';

  @override
  String get notificationsTestSample => 'Це тестове сповіщення';

  @override
  String commentsNoticeReplyIn(String name, String media) {
    return '$name відповів(-ла) на твій коментар у $media';
  }

  @override
  String get imageSearchNotLink => 'Це не схоже на посилання';

  @override
  String get imageSearchQuota => 'Перевищено ліміт пошуку';

  @override
  String get imageSearchBusy => 'Забагато запитів, спробуй за хвилину';

  @override
  String imageSearchFailed(int code) {
    return 'Пошук не вдався ($code)';
  }

  @override
  String notificationsNewCount(int count) {
    return 'Нових сповіщень: $count';
  }

  @override
  String get reactionsTitle => 'Реакції';

  @override
  String get reactionsNeedEntry =>
      'Додай цей тайтл до списку, перш ніж реагувати';

  @override
  String get reactionsAdd => 'Додати реакцію';

  @override
  String get reactionsHint => 'Що скажеш? (коротко і без спойлерів)';

  @override
  String get reactionsPost => 'Опублікувати';

  @override
  String get reactionsFailed => 'Не вдалося оновити реакцію';

  @override
  String get settingsWatch => 'Дивитись і читати';

  @override
  String get settingsWatchDesc => 'Списки серій, підбір джерел і деталі серій';

  @override
  String get watchSettingsLayout => 'Список серій';

  @override
  String get watchSettingsSources => 'Джерела';

  @override
  String get watchSettingsMetadata => 'Деталі серій';

  @override
  String get watchLayout => 'Макет';

  @override
  String get watchListView => 'Список';

  @override
  String get watchGridView => 'Сітка';

  @override
  String get watchCompactView => 'Компактний';

  @override
  String get watchDefaultLayoutDesc =>
      'Як розташовуються серії й розділи, поки ти не змінив для тайтла';

  @override
  String get watchChunkSize => 'Розмір діапазону';

  @override
  String get watchChunkSizeDesc =>
      'Скільки серій чи розділів у кожній вкладці діапазону';

  @override
  String get watchShowDescription => 'Показувати описи';

  @override
  String get watchShowDescriptionDesc =>
      'Показувати опис серії під назвою в режимі списку';

  @override
  String get watchShowFiller => 'Показувати філер-серії';

  @override
  String get watchShowFillerDesc =>
      'Вимкни, щоб ховати серії, позначені як філер';

  @override
  String get watchBlurUnwatched => 'Ховати спойлерні прев\'ю';

  @override
  String get watchBlurUnwatchedDesc =>
      'Розмивати мініатюру серій, які ти ще не дивився(-лась)';

  @override
  String get watchResumeShelf => 'Полиця «Продовжити»';

  @override
  String get watchResumeShelfDesc =>
      'Показувати рядок «Продовжити» на головній';

  @override
  String get watchMarkOnLongPress => 'Довге натискання відмічає прогрес';

  @override
  String get watchMarkOnLongPressDesc =>
      'Утримуй серію чи розділ, щоб позначити переглянутим чи ні';

  @override
  String get watchMatching => 'Підбір джерела';

  @override
  String get watchMatchingDesc =>
      '«Найближчий» бере найкращий результат пошуку. «Лише точний» приймає майже ідентичну назву, а решту лишає тобі.';

  @override
  String get watchMatchClosest => 'Найближчий збіг';

  @override
  String get watchMatchExact => 'Лише точний збіг';

  @override
  String get watchMetadataDesc =>
      'Звідки беруться назви серій, описи, мініатюри, дати виходу й позначки філерів. Перетягуй, щоб задати пріоритет; перемагає перше джерело зі значенням.';

  @override
  String get watchMetaAniZipDesc => 'Назви серій, описи, кадри й дати виходу';

  @override
  String get watchMetaKitsuDesc => 'Назви серій, описи й мініатюри';

  @override
  String get watchMetaSimklDesc => 'Назви серій, описи, кадри й дати виходу';

  @override
  String get watchMetaAniListDesc =>
      'Назви серій на стрімінгу, мініатюри та розклад виходу';

  @override
  String get watchMetaTenraiDesc =>
      'Назви серій MyAnimeList, дати виходу, позначки філерів і рекапів через Tenrai';

  @override
  String get watchClearMetadata => 'Оновити деталі серій';

  @override
  String get watchClearMetadataDesc =>
      'Забути кешовані деталі серій, щоб завантажити їх знову';

  @override
  String get watchMetadataCleared => 'Деталі серій буде завантажено знову';

  @override
  String watchEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серії',
      many: '$count серій',
      few: '$count серії',
      one: '$count серія',
    );
    return '$_temp0';
  }

  @override
  String watchChapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count розділу',
      many: '$count розділів',
      few: '$count розділи',
      one: '$count розділ',
    );
    return '$_temp0';
  }

  @override
  String watchEpisodeNumber(String number) {
    return 'Серія $number';
  }

  @override
  String watchChapterNumber(String number) {
    return 'Розділ $number';
  }

  @override
  String get watchSearching => 'Шукаємо…';

  @override
  String watchSearchingFor(String term) {
    return 'Шукаємо: $term';
  }

  @override
  String watchSelected(String title) {
    return 'Обрано: $title';
  }

  @override
  String watchFound(String title) {
    return 'Знайдено: $title';
  }

  @override
  String get watchNothingFound => 'У цьому джерелі нічого не знайдено';

  @override
  String get watchSearchFailed => 'Пошук у джерелі не вдався';

  @override
  String get watchLoadFailed => 'Не вдалося завантажити список';

  @override
  String get watchSignInToTrack => 'Увійди, щоб відстежувати прогрес';

  @override
  String watchInstallSource(String action) {
    return 'Встанови розширення, щоб почати $action';
  }

  @override
  String get watchSourceMissing => 'Це джерело не встановлено';

  @override
  String get watchWrongTitle => 'Не той тайтл?';

  @override
  String get watchSearchAgain => 'Шукати ще раз';

  @override
  String watchSearchSource(String source) {
    return 'Пошук у $source';
  }

  @override
  String get watchSource => 'Джерело';

  @override
  String get sourceTags => 'Теги';

  @override
  String get sourceTagsHint =>
      'Позначте, для чого це джерело. У назві спочатку перераховуються джерела, позначені тегами, а потім непозначені. Джерела 18+ відображаються лише для назв для дорослих.';

  @override
  String get sourceTagAnime => 'аніме';

  @override
  String get sourceTagMovies => 'Фільми та серіали';

  @override
  String get sourceTagAdult => '18+';

  @override
  String get sourceHiddenByTags => 'Приховано тегами';

  @override
  String get watchOptions => 'Опції';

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
  String get watchReverse => 'Зворотний порядок';

  @override
  String get watchScanlators => 'Групи';

  @override
  String get watchResetOptions => 'Скинути ці опції';

  @override
  String get watchContinue => 'Продовжити';

  @override
  String get watchStart => 'Старт';

  @override
  String get watchPlay => 'Грати';

  @override
  String get watchRead => 'Читати';

  @override
  String get watchMarkWatched => 'Позначити переглянутим';

  @override
  String get watchMarkUnwatched => 'Позначити непереглянутим';

  @override
  String get watchMarkRead => 'Позначити прочитаним';

  @override
  String get watchMarkUnread => 'Позначити непрочитаним';

  @override
  String get watchFiller => 'Філер';

  @override
  String get watchRecap => 'Рекап';

  @override
  String get watchNoEpisodes => 'Серій не знайдено';

  @override
  String get watchNoChapters => 'Розділів не знайдено';

  @override
  String get watchSourceTools => 'Інструменти джерела';

  @override
  String get watchSourceSettings => 'Налаштування джерела';

  @override
  String get watchOpenWebView => 'Відкрити у веб-вікні';

  @override
  String get watchOpenWebViewDesc =>
      'Пройди перевірку Cloudflare або увійди; куки діляться із запитами до джерела';

  @override
  String watchCookieCount(int count, String host) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count куки збережено для $host',
      many: '$count куків збережено для $host',
      few: '$count куки збережено для $host',
      one: '$count кук збережено для $host',
      zero: 'Немає куків для $host',
    );
    return '$_temp0';
  }

  @override
  String watchClearanceActive(String time) {
    return 'Дозвіл Cloudflare активний, $time';
  }

  @override
  String get watchClearanceMissing => 'Немає куки дозволу Cloudflare';

  @override
  String get watchClearanceSession => 'діє, доки не закриєш застосунок';

  @override
  String get watchAgentShared =>
      'Запити використовують user agent веб-вікна, який перевіряє Cloudflare';

  @override
  String get watchAgentCustom =>
      'Задано власний user agent, тому дозвіл Cloudflare з веб-вікна може бути відхилено';

  @override
  String get watchTestConnection => 'Перевірити з\'єднання';

  @override
  String get watchSolveChallenge => 'Пройти';

  @override
  String watchProbeOk(int code) {
    return 'Доступно (HTTP $code)';
  }

  @override
  String get watchProbeChallenge => 'Cloudflare все ще вимагає перевірку';

  @override
  String watchProbeBlocked(int code) {
    return 'Заблоковано сайтом (HTTP $code)';
  }

  @override
  String get watchProbeFailed => 'Сайт недоступний';

  @override
  String get watchClearCookies => 'Очистити куки для цього сайту';

  @override
  String get watchCookiesCleared => 'Куки очищено';

  @override
  String get watchFailTimeout => 'Перевірка не закінчилася вчасно';

  @override
  String get watchFailBlocked =>
      'Сайт заблокував цей пристрій (доступ заборонено). Чек не допоможе';

  @override
  String get watchFailTurnstile =>
      'Ця перевірка потребує дотику, який не може зробити фоновий розв’язувач';

  @override
  String get watchFailLoad =>
      'Сторінка не завантажилася. Перевірте підключення та адресу сайту';

  @override
  String get watchFailRejected =>
      'Сайт відхилив щойно наданий дозвіл. Повторіть спробу або очистіть файли cookie';

  @override
  String get watchFailDismissed => 'Перевірку закрили до закінчення';

  @override
  String get watchFailCooldown =>
      'Ви закрили чек мить тому. Натисніть Розв’язати, щоб повторити спробу';

  @override
  String get watchFailQuiet =>
      'Чек потребує вас, і додаток працював сам по собі';

  @override
  String get watchFailWebView =>
      'Не вдалося запустити веб-перегляд у фоновому режимі';

  @override
  String get watchFailUnavailable => 'Немає екрана, щоб показати чек';

  @override
  String get watchStatusReady => 'Готовий';

  @override
  String get watchStatusChallenge => 'Потрібна перевірка Cloudflare';

  @override
  String get watchStatusBlocked => 'Заблоковано сайтом';

  @override
  String get watchStatusOffline => 'Не вдається зайти на сайт';

  @override
  String get watchStatusUntested => 'Ще не перевірено';

  @override
  String get watchStatusTesting => 'Перевірка з’єднання…';

  @override
  String get watchStatusSolving => 'Проходження перевірки Cloudflare…';

  @override
  String watchSolvedBackground(int seconds) {
    return 'Перевірка Cloudflare пройшла у фоновому режимі ($seconds с)';
  }

  @override
  String get watchSolvedByUser => 'Перевірку Cloudflare пройдено';

  @override
  String watchClearanceIssued(String time) {
    return 'зароблено $time';
  }

  @override
  String get watchClearanceStale =>
      'Дозвіл було отримано за допомогою іншого агента користувача, тому воно не надсилається. Перевірте підключення, щоб отримати нове';

  @override
  String get watchSectionSession => 'Сесія';

  @override
  String get watchSectionTools => 'Інструменти';

  @override
  String get watchMetaSource => 'Деталі серій з';

  @override
  String get watchMetaAuto => 'Автоматично';

  @override
  String get watchMetaOff => 'Вимк.';

  @override
  String get playerSettingsTitle => 'Налаштування плеєра';

  @override
  String get playerSectionPlayback => 'Відтворення';

  @override
  String get playerSectionSkip => 'Пропуск';

  @override
  String get playerSectionGestures => 'Керування';

  @override
  String get playerSectionSubtitles => 'Субтитри';

  @override
  String get playerSectionShaders => 'Шейдери';

  @override
  String get playerSectionEngine => 'Рушій';

  @override
  String get playerSectionMpv => 'mpv';

  @override
  String get playerSpeed => 'Швидкість відтворення';

  @override
  String get localSource => 'Локальні файли';

  @override
  String get localMissing =>
      'Цей файл або папка більше не знаходяться у вашій локальній папці';

  @override
  String get playerStickyStage => 'Прикріплене відео';

  @override
  String get playerStickyStageDesc =>
      'Тримайте відео вгорі, прокручуючи епізоди та коментарі нижче';

  @override
  String get playerCursedSpeed => 'Додаткові швидкості';

  @override
  String get playerCursedSpeedDesc => 'Додати до списку швидкості до 10x';

  @override
  String get playerResize => 'Режим масштабу';

  @override
  String get playerFitFit => 'Вмістити';

  @override
  String get playerFitCover => 'Заповнити';

  @override
  String get playerFitStretch => 'Розтягнути';

  @override
  String get playerSkipDuration => 'Тривалість кнопки пропуску';

  @override
  String get playerSkipDurationDesc =>
      'Скільки секунд перескакує кнопка пропуску поза опенінгами й едінгами';

  @override
  String get playerSeekDuration => 'Перемотка подвійним дотиком';

  @override
  String get playerSeekDurationDesc =>
      'Секунд для стрибка при подвійному дотику або стрілці';

  @override
  String get playerAutoPlay => 'Автоматично грати наступну';

  @override
  String get playerAutoPlayDesc =>
      'Запускати наступну серію, коли ця закінчиться';

  @override
  String get playerResume => 'Продовжити з місця зупинки';

  @override
  String get playerResumeDesc => 'Продовжувати серію з останньої позиції';

  @override
  String get playerAutoRotate => 'Rotate to fullscreen';

  @override
  String get playerAutoRotateDesc =>
      'Turning the phone sideways opens the fullscreen player. Off keeps the player page upright';

  @override
  String get playerOrientation => 'Орієнтація';

  @override
  String get playerOrientationAuto => 'Як на пристрої';

  @override
  String get playerOrientationLandscape => 'Альбомна';

  @override
  String get playerOrientationPortrait => 'Портретна';

  @override
  String get playerAutoSkipOpening => 'Пропускати опенінги';

  @override
  String get playerAutoSkipEnding => 'Пропускати едінги';

  @override
  String get playerAutoSkipRecap => 'Пропускати рекапи';

  @override
  String get playerAutoSkipDesc =>
      'Перестрибувати одразу на початку, за даними AniSkip і позначок стріму';

  @override
  String get playerDisableSkips => 'Вимкнути пропуски';

  @override
  String get playerDisableSkipsDesc =>
      'Немає позначок часу AniSkip або потоку, позначок розділів або пропусків у програвачі';

  @override
  String get playerSkipOnce => 'Пропускати лише раз';

  @override
  String get playerSkipOnceDesc =>
      'Не пропускати ту саму частину знову, якщо перемотаєш назад';

  @override
  String get playerAdjustBrightness => 'Жест яскравості';

  @override
  String get playerAdjustBrightnessDesc =>
      'Проводь вгору й вниз по правій половині екрана';

  @override
  String get playerAdjustVolume => 'Жест гучності';

  @override
  String get playerAdjustVolumeDesc =>
      'Проводь вгору й вниз по лівій половині екрана';

  @override
  String get playerHoldToSpeed => 'Утримуй для прискорення';

  @override
  String get playerHoldToSpeedDesc =>
      'Утримуй відео, щоб грати швидше, проведи вбік, щоб змінити швидкість';

  @override
  String get playerThumbless => 'Товща смуга перемотки';

  @override
  String get playerThumblessDesc => 'Товста смуга без повзунка';

  @override
  String get playerShowSubtitles => 'Показувати субтитри';

  @override
  String get playerShowSubtitlesDesc =>
      'Вимкни, щоб сховати всі доріжки субтитрів';

  @override
  String get playerSubtitleLanguage => 'Бажана мова субтитрів';

  @override
  String get playerSubtitleSize => 'Розмір субтитрів';

  @override
  String get playerSubtitleWeight => 'Товщина субтитрів';

  @override
  String get playerSubtitleBottom => 'Відступ субтитрів знизу';

  @override
  String get playerSubtitleFont => 'Шрифт субтитрів';

  @override
  String get playerSubtitleColor => 'Колір субтитрів';

  @override
  String get playerSubtitleBackground => 'Тло субтитрів';

  @override
  String get playerSubtitleOutline => 'Контур субтитрів';

  @override
  String get playerSubtitleOutlineWidth => 'Ширина контуру субтитрів';

  @override
  String get playerSubtitlePreview => 'Попередній перегляд субтитрів';

  @override
  String get playerSubtitlePreviewText =>
      'Текст попереднього перегляду субтитрів';

  @override
  String get playerLibass => 'Використовувати libass';

  @override
  String get playerLibassDesc =>
      'Рендерить стильні .ass-субтитри. Розмір, колір і шрифт вище тоді не діють';

  @override
  String get playerShaders => 'Шейдери';

  @override
  String get playerShadersEnable => 'Увімкнути шейдери';

  @override
  String get playerShadersEnableDesc =>
      'Апскейл і очищення картинки GLSL-шейдерами, як-от Anime4K';

  @override
  String get playerShadersOff => 'Шейдери вимкнено';

  @override
  String get playerShadersMissing => 'Anime4K не встановлено';

  @override
  String get playerShadersMissingDesc =>
      'Завантаж пакет шейдерів Anime4K (близько 0,8 МБ), щоб користуватись вбудованими режимами.';

  @override
  String get playerShadersDownload => 'Завантажити Anime4K';

  @override
  String get playerPictureSave => 'Збережіть цей кадр';

  @override
  String get playerPictureOriginal => 'Оригінал';

  @override
  String get playerPictureOriginalDesc =>
      'Кадр, як у відео, без шейдерів і кольорів';

  @override
  String get playerPictureProcessed => 'З шейдерами та кольорами';

  @override
  String get playerPictureProcessedDesc => 'Рамка, якою ви її бачите зараз';

  @override
  String get playerPictureSaved => 'Кадр збережено';

  @override
  String get playerPictureSaveFailed => 'Не вдалося зберегти кадр';

  @override
  String get playerShadersPreview => 'Перегляд на цьому кадрі';

  @override
  String get playerShadersUse => 'Використати';

  @override
  String get playerPicture => 'Картинка';

  @override
  String get playerColors => 'Кольори';

  @override
  String get playerColorDefault => 'Типово';

  @override
  String get playerColorVivid => 'Яскраво';

  @override
  String get playerColorPop => 'Аніме-поп';

  @override
  String get playerColorSoft => 'М\'яко';

  @override
  String get playerColorCinematic => 'Кінематографічно';

  @override
  String get playerColorBright => 'Світло';

  @override
  String get playerColorNight => 'Ніч';

  @override
  String get playerColorMono => 'Моно';

  @override
  String get playerColorCustom => 'Свій';

  @override
  String get playerColorBrightness => 'Яскравість';

  @override
  String get playerColorContrast => 'Контраст';

  @override
  String get playerColorSaturation => 'Насиченість';

  @override
  String get playerColorGamma => 'Гама';

  @override
  String get playerColorHue => 'Відтінок';

  @override
  String get playerColorReset => 'Скинути';

  @override
  String get playerColorAdjust => 'Налаштувати';

  @override
  String get playerShadersOriginal => 'Оригінал';

  @override
  String get playerShadersPreviewFailed =>
      'Не вдалося взяти кадр для перегляду';

  @override
  String get playerShadersSoftware =>
      'Шейдери потребують апаратного рендерингу, а гравець використовує програмний рендеринг. Вимкніть відтворення програмного забезпечення в налаштуваннях програвача.';

  @override
  String get playerSoftwareRender => 'Програмний рендеринг';

  @override
  String get playerSoftwareRenderDesc =>
      'Тільки для чорного відео. Шейдери з ним не працюють. Застосовується під час наступного відкриття програвача';

  @override
  String get playerShadersCustomFiles => 'Твої шейдери';

  @override
  String get playerShadersCustom => 'Власні шейдери';

  @override
  String get playerShadersImport => 'Імпорт .glsl';

  @override
  String get playerShadersNone =>
      'Імпортуй свої .glsl або .hook файли й познач їх, щоб поєднати в ланцюжок';

  @override
  String get playerShadersBadFile => 'Обери файл шейдера .glsl або .hook';

  @override
  String get playerDecoder => 'Декодер';

  @override
  String get playerDecoderAuto => 'Авто';

  @override
  String get playerDecoderAutoSafe => 'Авто (безпечно)';

  @override
  String get playerDecoderSoftware => 'Програмний';

  @override
  String get playerDecoderHardware => 'Апаратний';

  @override
  String get playerDecoderHardwarePlus => 'Апаратний+';

  @override
  String get playerVideoOutput => 'Відеовивід';

  @override
  String get playerAudioChannels => 'Аудіоканали';

  @override
  String get playerBuffer => 'Розмір буфера (МБ)';

  @override
  String get playerBufferDesc =>
      'Пам\'ять, яку плеєр може використати для буферизації стріму';

  @override
  String get playerUseMpvConf => 'Використовувати mpv.conf';

  @override
  String get playerUseMpvConfDesc =>
      'Застосовувати опції з твого mpv.conf при старті відтворення';

  @override
  String get playerMpvConf => 'mpv.conf';

  @override
  String get playerMpvConfEdit => 'Редагувати конфігурацію mpv';

  @override
  String get playerMpvConfDesc =>
      'Одна опція на рядок, як --hwdec=auto у звичайному mpv.conf. Профілі в [дужках] ігноруються.';

  @override
  String get playerMpvConfSaved => 'mpv.conf збережено';

  @override
  String get playerUseScripts => 'Використовувати скрипти mpv';

  @override
  String get playerUseScriptsDesc =>
      'Завантажувати плагіни з теки скриптів. Потрібна збірка libmpv з підтримкою Lua чи JavaScript';

  @override
  String get playerScripts => 'Скрипти mpv';

  @override
  String get playerScriptsManage => 'Додавай, видаляй і перемикай плагіни';

  @override
  String get playerScriptsAdd => 'Додати скрипт';

  @override
  String get playerScriptsDesc =>
      'Плагіни Lua, JavaScript і нативні, покладені сюди, завантажуються при старті відтворення.';

  @override
  String get playerScriptsNone => 'Скриптів поки немає';

  @override
  String get playerScriptsBadFile =>
      'Обери файл .lua, .js або нативного плагіна';

  @override
  String get playerTuning => 'Розширене налаштування відео';

  @override
  String get playerTuningDesc =>
      'Перевизначити синхронізацію, кешування, масштабування й тонмапінг. Неправильні значення можуть зіпсувати відтворення';

  @override
  String get playerVideoSync => 'Синхронізація відео';

  @override
  String get playerInterpolation => 'Інтерполяція кадрів';

  @override
  String get playerInterpolationDesc =>
      'Плавний рух, потребує синхронізації display-resample';

  @override
  String get playerPitch => 'Корекція висоти тону';

  @override
  String get playerPitchDesc =>
      'Зберігати природність голосів на інших швидкостях';

  @override
  String get playerCacheSeconds => 'Кеш (секунди)';

  @override
  String get playerReadahead => 'Читання наперед (секунди)';

  @override
  String get playerThreads => 'Потоки декодера';

  @override
  String get playerDeband => 'Дебандинг';

  @override
  String get playerDebandDesc => 'Зменшити бандинг кольору в градієнтах';

  @override
  String get playerDebandIterations => 'Ітерації дебандингу';

  @override
  String get playerDebandThreshold => 'Поріг дебандингу';

  @override
  String get playerCorrectDownscaling => 'Коректне зменшення масштабу';

  @override
  String get playerSigmoid => 'Сигмоїдний апскейл';

  @override
  String get playerScale => 'Апскейлер';

  @override
  String get playerCscale => 'Апскейлер кольорів';

  @override
  String get playerDscale => 'Даунскейлер';

  @override
  String get playerToneMapping => 'Тонмапінг';

  @override
  String get playerTargetPeak => 'Цільовий пік';

  @override
  String get playerOpenFiles => 'Відкрити відеофайли';

  @override
  String get playerOpenFilesDesc => 'Грати файли з цього пристрою';

  @override
  String get playerOpenFolder => 'Відкрити теку';

  @override
  String get playerOpenFolderDesc => 'Грати всі відео в теці як плейлист';

  @override
  String get playerNetworkStream => 'Мережевий потік';

  @override
  String get playerNetworkStreamDesc =>
      'Відкрий пряме посилання на відео або HLS';

  @override
  String get playerStreamUrl => 'URL потоку';

  @override
  String get playerStreamReferer => 'Referer (необов\'язково)';

  @override
  String get playerTorrent => 'Торент';

  @override
  String get playerTorrentDesc => 'Стрімити magnet-посилання або .torrent-файл';

  @override
  String get playerMagnetLink => 'Magnet-посилання або URL торента';

  @override
  String get playerPickTorrent => 'Обери .torrent-файл';

  @override
  String get playerTorrentMissing =>
      'Спершу встанови торент-доповнення в Налаштування > Доповнення';

  @override
  String get playerNoVideos => 'Відео для відтворення не знайдено';

  @override
  String get playerReset => 'Скинути налаштування плеєра';

  @override
  String get playerResetDesc => 'Повернути всі опції плеєра до типових';

  @override
  String get playerResetConfirm => 'Скинути всі налаштування плеєра?';

  @override
  String get playerResetDone => 'Налаштування плеєра скинуто';

  @override
  String get playerQuality => 'Якість';

  @override
  String get streamGroupSub => 'суб';

  @override
  String get streamGroupHardSub => 'Hard Sub';

  @override
  String get streamGroupSoftSub => 'Soft Sub';

  @override
  String get streamGroupDub => 'Dub';

  @override
  String get streamGroupRaw => 'Сирий';

  @override
  String get streamGroupOther => 'інше';

  @override
  String streamsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count потоки',
      one: '1 потік',
    );
    return '$_temp0';
  }

  @override
  String get playerStreams => 'Потоки';

  @override
  String get playerStreamFailedNext =>
      'Цей потік не відтворюється, спробуйте наступний';

  @override
  String get playerAutoSelect => 'Автовибір потоку';

  @override
  String get playerAutoSelectDesc =>
      'Обирати потік, найближчий до твого останнього вибору для цього тайтла';

  @override
  String get playerLoadingStreams => 'Шукаємо потоки…';

  @override
  String get playerNoStreams => 'У цій серії немає потоків';

  @override
  String get playerNoStreamsTitle => 'Потоків не знайдено';

  @override
  String get playerFailed => 'Не вдалося відтворити';

  @override
  String get playerTorrentNeeded => 'Цей потік — торент';

  @override
  String get playerTorrentNeededDesc =>
      'Встанови торент-доповнення, щоб грати magnet-посилання й .torrent-файли';

  @override
  String get playerOpenAddons => 'Відкрити доповнення';

  @override
  String get playerTryAnotherStream => 'Спробувати інший потік';

  @override
  String get playerEpisodes => 'Серії';

  @override
  String get playerLock => 'Заблокувати керування';

  @override
  String get playerFullscreen => 'На весь екран';

  @override
  String get readerChapters => 'Розділи';

  @override
  String get readerSettingsTitle => 'Налаштування рідера';

  @override
  String get readerPreviousChapter => 'Попередній розділ';

  @override
  String get readerNextChapter => 'Наступний розділ';

  @override
  String get readerFirstChapter => 'Це перший розділ';

  @override
  String get readerLastChapter => 'Ти все прочитав(-ла)';

  @override
  String get readerFailed => 'Не вдалося відкрити цей розділ';

  @override
  String get readerOpenBook => 'Відкрийте книгу';

  @override
  String get readerOpenBookDesc =>
      'Читайте epub (зчитувач романів) або PDF (зчитувач манги) зі своїх файлів';

  @override
  String get readerNoText => 'У цьому розділі немає тексту';

  @override
  String get readerPerTitle => 'Лише для цього тайтла';

  @override
  String get readerPerTitleDesc =>
      'Зберегти ці налаштування рідера лише для цього тайтла';

  @override
  String get readerSectionReading => 'Читання';

  @override
  String get readerSectionControls => 'Керування';

  @override
  String get readerSectionDisplay => 'Екран';

  @override
  String get readerSectionNovel => 'Новела';

  @override
  String get readerMode => 'Режим читання';

  @override
  String get readerModeAuto => 'Авто (за типом серії)';

  @override
  String get readerModeRtl => 'Справа наліво';

  @override
  String get readerModeLtr => 'Зліва направо';

  @override
  String get readerModeVertical => 'Вертикальні сторінки';

  @override
  String get readerModeWebtoon => 'Вебтун';

  @override
  String get readerModeContinuous => 'Безперервна прокрутка';

  @override
  String get readerScale => 'Масштаб зображення';

  @override
  String get readerScaleFit => 'Вмістити в екран';

  @override
  String get readerScaleWidth => 'Вмістити по ширині';

  @override
  String get readerScaleHeight => 'Вмістити по висоті';

  @override
  String get readerScaleOriginal => 'Оригінальний розмір';

  @override
  String get readerScaleSmart => 'Розумне вміщення';

  @override
  String get readerDoublePage => 'Подвійні сторінки';

  @override
  String get readerDoublePageDesc =>
      'Показувати дві сторінки поруч в альбомній орієнтації';

  @override
  String get readerDoubleTapZoom => 'Масштаб подвійним дотиком';

  @override
  String get readerDoubleTapZoomDesc =>
      'Збільшуй і зменшуй сторінку подвійним дотиком';

  @override
  String get readerAnimate => 'Анімація сторінок';

  @override
  String get readerAnimateDesc => 'Анімувати перегортання';

  @override
  String get readerSidePadding => 'Бічні відступи';

  @override
  String get readerSidePaddingDesc => 'Відступ збоку від сторінок у відсотках';

  @override
  String get readerPageGap => 'Проміжок між сторінками';

  @override
  String get readerPageGapDesc => 'Відстань між сторінками';

  @override
  String get readerAutoNext => 'Продовжувати в наступний розділ';

  @override
  String get readerAutoNextDesc =>
      'Вантажити наступний розділ, поки ти читаєш кінець цього';

  @override
  String get readerPreload => 'Попереднє завантаження сторінок';

  @override
  String get readerPreloadDesc => 'Скільки сторінок завантажувати наперед';

  @override
  String get readerTapZones => 'Зони дотику';

  @override
  String get readerTapDefault => 'Типові';

  @override
  String get readerTapLShaped => 'Г-подібні';

  @override
  String get readerTapKindle => 'Як у Kindle';

  @override
  String get readerTapEdge => 'Лише краї';

  @override
  String get readerTapOff => 'Вимкнено';

  @override
  String get readerInvertTaps => 'Інвертувати зони дотику';

  @override
  String get readerInvertTapsDesc =>
      'Поміняти місцями попередню й наступну зони';

  @override
  String get readerBackground => 'Тло';

  @override
  String get readerBackgroundBlack => 'Чорне';

  @override
  String get readerBackgroundGray => 'Сіре';

  @override
  String get readerBackgroundWhite => 'Біле';

  @override
  String get readerBackgroundTheme => 'Тема застосунку';

  @override
  String get readerFilter => 'Кольоровий фільтр';

  @override
  String get readerFilterNone => 'Немає';

  @override
  String get readerFilterGrayscale => 'Відтінки сірого';

  @override
  String get readerFilterInvert => 'Інверсія';

  @override
  String get readerFilterSepia => 'Сепія';

  @override
  String get readerFilterQuality => 'Якість фільтра зображення';

  @override
  String get readerFilterQualityNone => 'Немає (найближчий сусід)';

  @override
  String get readerFilterQualityLow => 'Низький (білінійний)';

  @override
  String get readerFilterQualityMedium => 'Середній (трилінійний)';

  @override
  String get readerFilterQualityHigh => 'Високий (бікубічний)';

  @override
  String get readerFilterQualityLanczos => 'Lanczos (Іржа високої якості)';

  @override
  String get readerDim => 'Затемнення';

  @override
  String get readerDimDesc => 'Затемнити сторінки';

  @override
  String get readerPageNumber => 'Номер сторінки';

  @override
  String get readerPageNumberDesc =>
      'Показувати номер сторінки під час читання';

  @override
  String get readerFullscreen => 'На весь екран';

  @override
  String get readerFullscreenDesc => 'Сховати системні панелі';

  @override
  String get readerCropBorders => 'Обрізати поля';

  @override
  String get readerCropBordersDesc =>
      'Прибирати порожні білі чи чорні поля зі сторінок';

  @override
  String get readerLongPressSave => 'Утримуйте сторінку, щоб зберегти її';

  @override
  String get readerLongPressSaveDesc =>
      'Утримуйте сторінку, щоб відкрити параметри збереження, обміну та копіювання';

  @override
  String get readerVolumeKeys => 'Гучність гортає сторінки';

  @override
  String get readerVolumeKeysDesc =>
      'Гучність вниз — вперед, гучність вгору — назад';

  @override
  String get readerBookmarks => 'Закладки';

  @override
  String get readerBookmarkAdd => 'Додати закладку';

  @override
  String get readerBookmarkRemove => 'Видалити закладку';

  @override
  String get readerBookmarksEmpty => 'Закладок поки немає';

  @override
  String readerBookmarkPage(int page, int total) {
    return 'Сторінка $page з $total';
  }

  @override
  String get readerAutoScroll => 'Автопрокрутка';

  @override
  String get readerAutoScrollStop => 'Зупинити автопрокрутку';

  @override
  String get readerAutoScrollSpeed => 'Швидкість автопрокрутки';

  @override
  String get readerAutoScrollSpeedDesc => 'Як швидко сторінки гортаються самі';

  @override
  String get readerKeepOn => 'Не гасити екран';

  @override
  String get readerKeepOnDesc => 'Не давати екрану вимикатись під час читання';

  @override
  String get readerOrientation => 'Орієнтація';

  @override
  String get readerOrientationFree => 'Вільна';

  @override
  String get readerOrientationPortrait => 'Портретна';

  @override
  String get readerOrientationLandscape => 'Альбомна';

  @override
  String get readerSaveProgress => 'Зберігати прогрес';

  @override
  String get readerSaveProgressDesc =>
      'Пам\'ятати сторінку й позначати розділи прочитаними';

  @override
  String get readerReset => 'Скинути налаштування рідера';

  @override
  String get readerResetDesc => 'Повернути типові';

  @override
  String get readerResetConfirm =>
      'Відновити всі налаштування читача до стандартних?';

  @override
  String get novelSize => 'Розмір тексту';

  @override
  String get novelFont => 'Шрифт';

  @override
  String get novelLineHeight => 'Висота рядка';

  @override
  String get novelParagraph => 'Відстань між абзацами';

  @override
  String get novelMargin => 'Поля';

  @override
  String get novelTheme => 'Тема рідера';

  @override
  String get novelThemeApp => 'Тема застосунку';

  @override
  String get novelThemeLight => 'Світла';

  @override
  String get novelThemeSepia => 'Сепія';

  @override
  String get novelThemeDark => 'Темна';

  @override
  String get novelThemeBlack => 'Чорна';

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
  String get novelJustify => 'Вирівняти за шириною';

  @override
  String get novelJustifyDesc => 'Вирівнювати текст по обох краях';

  @override
  String get trackProgressTitle => 'Зберегти прогрес?';

  @override
  String trackProgressAnime(String name) {
    return 'Відстежувати $name у твоєму списку під час перегляду? Обери «Лише на цьому пристрої», щоб зберегти локально, або «Ні», щоб нічого не зберігати.';
  }

  @override
  String trackProgressManga(String name) {
    return 'Відстежувати $name у твоєму списку, коли закінчуєш розділ? Обери «Лише на цьому пристрої», щоб зберегти локально, або «Ні», щоб нічого не зберігати.';
  }

  @override
  String trackProgressAnimeLocal(String name) {
    return 'Зберегти свій прогрес на $name у свій список на цьому пристрої під час перегляду?';
  }

  @override
  String trackProgressMangaLocal(String name) {
    return 'Зберегти ваш прогрес на $name у вашому списку на цьому пристрої, коли ви закінчите розділ?';
  }

  @override
  String get downloadClearQueue => 'Очистити чергу';

  @override
  String downloadClearQueueConfirm(int count) {
    return 'Скасувати всі завантаження $count у черзі? Те, що вже було завантажено, буде видалено.';
  }

  @override
  String downloadSelectedCount(int count) {
    return '$count вибрано';
  }

  @override
  String get downloadSelectAll => 'Вибрати все';

  @override
  String get downloadDeleteSelected => 'Видалити вибране';

  @override
  String downloadDeleteSelectedConfirm(int count) {
    return 'Видалити завантаження $count? Їхні файли видаляються з пристрою.';
  }

  @override
  String get castTitle => 'Транслювати на пристрій';

  @override
  String get castSearching => 'Пошук пристроїв у вашій мережі…';

  @override
  String get castNoDevices =>
      'Пристроїв не знайдено. Переконайтеся, що телевізор або Chromecast підключено до тієї самої мережі Wi-Fi, а потім повторіть пошук.';

  @override
  String get castRefresh => 'Пошук знову';

  @override
  String get castFailed => 'Не вдалося почати трансляцію';

  @override
  String get castStop => 'Зупинити трансляцію';

  @override
  String castNowCasting(String name) {
    return 'Трансляція на $name';
  }

  @override
  String get castProtocolChromecast => 'Chromecast';

  @override
  String get castProtocolDlna => 'DLNA / Smart TV';

  @override
  String get castProtocolRoku => 'Року';

  @override
  String get castRokuNote => 'Roku не може повідомити або змінити позицію';

  @override
  String get castControls => 'Елементи керування';

  @override
  String get castVolume => 'гучність телевізора';

  @override
  String castSkipPart(String name) {
    return 'Пропустити $name';
  }

  @override
  String get trackProgressRememberSeries => 'Запам\'ятайте цю серію';

  @override
  String get trackProgressYes => 'Зберегти';

  @override
  String get trackProgressReset =>
      'Запит про збереження прогресу скинуто для цього типу, його буде показано знову';

  @override
  String get trackProgressNo => 'Ні';

  @override
  String get trackProgressOff => 'Вимк.';

  @override
  String get trackProgressLocal => 'Лише на цьому пристрої';

  @override
  String get trackProgressSettingAnime => 'Відстежувати прогрес аніме';

  @override
  String get trackProgressSettingManga => 'Відстежувати прогрес манги й новел';

  @override
  String get trackProgressSettingDesc =>
      'Що робити, коли відкриваєш серію чи закінчуєш розділ';

  @override
  String get trackProgressAsk => 'Питати';

  @override
  String get trackProgressAlways => 'Завжди';

  @override
  String get dantotsuImport => 'Імпорт з Dantotsu';

  @override
  String get dantotsuImportDesc =>
      'Прочитати бекап налаштувань Dantotsu (.ani або зашифрований .sani)';

  @override
  String get dantotsuPick => 'Обери бекап Dantotsu';

  @override
  String get dantotsuNothing => 'З цього файлу нічого імпортувати';

  @override
  String get dantotsuApply => 'Імпортувати вибране';

  @override
  String dantotsuDone(int done, int total) {
    return 'Імпортовано $done з $total';
  }

  @override
  String get dantotsuGroupAccounts => 'Акаунти';

  @override
  String get dantotsuGroupAppearance => 'Вигляд';

  @override
  String get dantotsuGroupExtensions => 'Розширення';

  @override
  String get dantotsuGroupApp => 'Застосунок';

  @override
  String get dantotsuGroupPlayer => 'Плеєр';

  @override
  String get dantotsuAnilist => 'Вхід в AniList';

  @override
  String get dantotsuMal => 'Вхід в MyAnimeList';

  @override
  String get dantotsuDiscord => 'Токен Discord Rich Presence';

  @override
  String get dantotsuTheme => 'Тема';

  @override
  String get themePickerTitle => 'Тема';

  @override
  String get dantotsuReposAnime => 'Репозиторії розширень аніме';

  @override
  String get dantotsuReposManga => 'Репозиторії розширень манги';

  @override
  String get dantotsuReposNovel => 'Репозиторії розширень новел';

  @override
  String get dantotsuUpdates => 'Перевірка оновлень';

  @override
  String get dantotsuComments => 'Коментарі';

  @override
  String get dantotsuActivity => 'Опитування сповіщень AniList';

  @override
  String get dantotsuDns => 'DNS-провайдер';

  @override
  String get dantotsuPlayer => 'Швидкість плеєра й кольори субтитрів';

  @override
  String get dantotsuWarning =>
      'Цей файл містить токени входу. Не показуй його нікому.';

  @override
  String get novelIndent => 'Відступи абзаців';

  @override
  String get novelIndentDesc =>
      'Починати кожен абзац з відступу в першому рядку';

  @override
  String get novelLetterSpacing => 'Міжлітерний інтервал';

  @override
  String get novelSectionTranslate => 'Переклад';

  @override
  String get sectionExperimental => 'Експериментальне';

  @override
  String get kitsuGraphqlDetail => 'Швидші сторінки тайтлів (GraphQL)';

  @override
  String get kitsuGraphqlDetailDesc =>
      'Вантажити тайтл разом із персонажами, командою й твоїм записом одним запитом';

  @override
  String get togetherTitle => 'Дивитись разом';

  @override
  String get togetherIntro =>
      'Встав посилання на кімнату, яке надіслав друг. Ти одразу приєднаєшся, а плеєр відкриється, коли вони почнуть дивитись.';

  @override
  String togetherLinkConfirm(String room) {
    return 'Приєднатися до кімнати $room? Ведучий вибирає, що грає, а гравець відкривається сам, коли починає перегляд.';
  }

  @override
  String get togetherJoin => 'Приєднуйтесь';

  @override
  String get togetherName => 'Твоє ім\'я';

  @override
  String get togetherConnecting => 'Підключаємось…';

  @override
  String get togetherLeave => 'Вийти з кімнати';

  @override
  String get togetherYou => 'Ти';

  @override
  String get togetherNoChat => 'Повідомлень поки немає';

  @override
  String get togetherChatHint => 'Повідомлення';

  @override
  String get togetherCopyInvite => 'Копіювати запрошення';

  @override
  String get togetherShareInvite => 'Поділіться запрошенням';

  @override
  String togetherShareText(String link) {
    return 'Дивіться зі мною на Dartotsu: $link';
  }

  @override
  String get togetherInviteCopied => 'Сервер і кімнату скопійовано';

  @override
  String get togetherConnectionLost => 'З\'єднання втрачено';

  @override
  String togetherConnectedTo(String room) {
    return 'Підключено до $room';
  }

  @override
  String togetherFailed(String error) {
    return 'Не вдалося підключитись: $error';
  }

  @override
  String togetherJoined(String name) {
    return '$name приєднався(-лась)';
  }

  @override
  String togetherLeft(String name) {
    return '$name вийшов(-ла)';
  }

  @override
  String togetherPaused(String name) {
    return '$name поставив(-ла) на паузу';
  }

  @override
  String togetherResumed(String name) {
    return '$name продовжив(-ла)';
  }

  @override
  String togetherSeeked(String name, String time) {
    return '$name перемотав(-ла) на $time';
  }

  @override
  String get togetherFollowFailed =>
      'Не вдалося відкрити серію хоста. Відкрий її сам(-а).';

  @override
  String get togetherJoinRole => 'Приєднатись до кімнати';

  @override
  String get togetherOpenHost => 'Відкрити серію хоста';

  @override
  String get togetherShowChat => 'Показати живий чат';

  @override
  String get togetherWaitingHost => 'Чекаємо, поки хост запустить серію';

  @override
  String get togetherRoomLink => 'Посилання на кімнату';

  @override
  String get togetherBadLink => 'Це не посилання на кімнату';

  @override
  String get togetherHostClosed => 'Хост закрив кімнату';

  @override
  String get togetherNowPlaying => 'Зараз грає';

  @override
  String togetherWatchingCount(int count) {
    return 'Дивляться: $count';
  }

  @override
  String togetherWantsPause(String user) {
    return '$user хоче поставити на паузу';
  }

  @override
  String togetherWantsResume(String user) {
    return '$user хоче продовжити';
  }

  @override
  String get togetherChip => 'Разом';

  @override
  String get togetherSettingsDesc =>
      'Приєднуйся до кімнати друга за посиланням';

  @override
  String get novelBilingual => 'Показувати оригінал і переклад';

  @override
  String get novelBilingualDesc =>
      'Кожен абзац показує оригінальний текст, а під ним — переклад';

  @override
  String get novelTranslateTo => 'Перекладати на';

  @override
  String get novelTranslateOff => 'Вимк.';

  @override
  String get novelSectionSpeech => 'Озвучення тексту';

  @override
  String get novelSpeechRate => 'Швидкість мовлення';

  @override
  String get novelSpeechPitch => 'Висота мовлення';

  @override
  String get novelSpeak => 'Читати вголос';

  @override
  String get novelSpeakStop => 'Припинити читання вголос';

  @override
  String get novelTranslate => 'Перекласти розділ';

  @override
  String get novelTranslateShowOriginal => 'Показати оригінал';

  @override
  String novelTranslateFailed(String error) {
    return 'Не вдалося перекласти: $error';
  }

  @override
  String get novelSpeechUnavailable =>
      'Озвучення тексту недоступне на цьому пристрої';

  @override
  String get novelSpeechVoice => 'Голос';

  @override
  String get novelSpeechVoiceDefault => 'Системний';

  @override
  String get novelSpeakPrevious => 'Попередній рядок';

  @override
  String get novelSpeakNext => 'Наступний рядок';

  @override
  String get novelTapPaging => 'Торкнись краю, щоб гортати';

  @override
  String get novelTapPagingDesc =>
      'Торкнись лівого чи правого боку, щоб прокрутити сторінку, середина показує керування';

  @override
  String get novelPaged => 'Перегортання сторінок';

  @override
  String get novelPagedDesc =>
      'Розділіть розділ на сторінки та проведіть пальцем або торкніться, щоб перевернути їх замість прокручування';

  @override
  String novelPageOf(int current, int total) {
    return 'Сторінка $current з $total';
  }

  @override
  String get novelPaginating => 'Верстка сторінок';

  @override
  String get novelTools => 'Вміст, пошук і виділення';

  @override
  String get novelContents => 'Зміст';

  @override
  String get novelContentsEmpty => 'Цей розділ не має заголовків';

  @override
  String get novelSearch => 'Пошук';

  @override
  String get novelSearchHint => 'Шукайте в цьому розділі';

  @override
  String get novelSearchNone => 'Немає збігів';

  @override
  String novelSearchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count збігів',
      one: '1 матч',
    );
    return '$_temp0';
  }

  @override
  String get novelHighlights => 'Основні моменти';

  @override
  String get novelHighlightsEmpty =>
      'Виберіть текст і натисніть «Виділити», щоб зберегти його тут';

  @override
  String get novelHighlight => 'Виділіть';

  @override
  String get novelHighlightNote => 'Примітка';

  @override
  String get novelHighlightNoteHint => 'Додайте примітку';

  @override
  String get novelHighlightRemove => 'Видалити виділення';

  @override
  String get novelHighlightFailed => 'Не вдалося зіставити виділене з текстом';

  @override
  String novelMinutesLeft(int count) {
    return 'Залишилось $count хв';
  }

  @override
  String get novelBold => 'Жирний текст';

  @override
  String get novelBoldDesc => 'Використовувати товщий шрифт';

  @override
  String readerFinishedChapter(String chapter) {
    return 'Завершено: $chapter';
  }

  @override
  String readerNextUp(String chapter) {
    return 'Далі: $chapter';
  }

  @override
  String readerPreviousUp(String chapter) {
    return 'Раніше: $chapter';
  }

  @override
  String get readerNoPages => 'У цьому розділі немає сторінок';

  @override
  String get readerLoadingPages => 'Завантажуємо сторінки…';

  @override
  String get readerSlowPage => 'Сторінка ще завантажується…';

  @override
  String get readerPageFailed => 'Не вдалося завантажити цю сторінку';

  @override
  String get playerShowComments => 'Показати коментарі';

  @override
  String get playerHideComments => 'Сховати коментарі';

  @override
  String get playerSubtitles => 'Субтитри';

  @override
  String get playerSubtitlesOff => 'Субтитри вимкнено';

  @override
  String get playerAudio => 'Аудіо';

  @override
  String get playerAddSubtitle => 'Додати файл субтитрів';

  @override
  String get playerAddAudio => 'Додати аудіофайл';

  @override
  String get playerChapters => 'Розділи';

  @override
  String get playerSkipSubmit => 'Надіслати час пропуску';

  @override
  String get playerSkipSubmitDesc =>
      'Позначте, де починається та закінчується початок, кінцівка чи підсумок у цьому епізоді, і поділіться цим з AniSkip, щоб кожен отримав кнопку пропуску.';

  @override
  String get playerSkipStart => 'Почніть';

  @override
  String get playerSkipEnd => 'Кінець';

  @override
  String get playerSkipUseNow => 'Використовувати поточну позицію';

  @override
  String get playerSkipSend => 'Надішліть AniSkip';

  @override
  String get playerSkipSent => 'Skip times submitted to AniSkip, thank you';

  @override
  String playerSkipFailed(String error) {
    return 'AniSkip refused the skip times: $error';
  }

  @override
  String get playerUnsupported =>
      'Відеопрогравач не може працювати на цьому пристрої (його версія Android застара для бібліотеки програвача, що входить у комплект). Торкніться, щоб скопіювати деталі.';

  @override
  String get playerSkipNoMal =>
      'Цей заголовок не має ідентифікатора MyAnimeList, AniSkip не може його прийняти';

  @override
  String get playerNoChapters => 'Немає розділів';

  @override
  String get playerTimestamp => 'Мітка часу';

  @override
  String get playerAutoPlayDelay => 'Відлік до наступної серії';

  @override
  String get playerWatchedAt => 'Зараховувати як переглянуте на';

  @override
  String playerNextIn(int seconds) {
    return 'Наступна серія через $seconds с';
  }

  @override
  String get playerPlayNow => 'Грати зараз';

  @override
  String playerAutoSkipOn(String name) {
    return '$name: пропускатиметься автоматично для цього тайтла';
  }

  @override
  String playerAutoSkipOff(String name) {
    return '$name: не пропускатиметься автоматично для цього тайтла';
  }

  @override
  String get playerAudioLanguage => 'Бажана мова аудіо';

  @override
  String get playerLanguageOrderHint =>
      'Розділяй мови комами. Використовується перша знайдена.';

  @override
  String get playerPip => 'Картинка в картинці';

  @override
  String get playerAutoPip => 'Картинка в картинці при виході';

  @override
  String get playerAutoPipDesc =>
      'Продовжувати грати в маленькому вікні, коли виходиш із застосунку';

  @override
  String get playerPipPlay => 'грати';

  @override
  String get playerPipPause => 'Пауза';

  @override
  String get playerPipBack => 'Перемотати назад';

  @override
  String get playerPipForward => 'вперед';

  @override
  String get playerPipRestore => 'Назад до плеєра';

  @override
  String get playerPipActive => 'Playing in a small window';

  @override
  String get listDateAdded => 'Додано до списку';

  @override
  String get listDateLastWatched => 'Останній перегляд';

  @override
  String playerAutoPlaying(String title) {
    return 'Далі грає $title…';
  }

  @override
  String playerShadersFailed(String error) {
    return 'Не вдалося встановити шейдери: $error';
  }

  @override
  String playerChapter(int number) {
    return 'Розділ $number';
  }

  @override
  String get playerPerTitle => 'Лише для цього тайтла';

  @override
  String get playerPerTitleDesc =>
      'Зберегти ці опції для цього тайтла, не чіпаючи типових';

  @override
  String get playerSwapGestures => 'Поміняти боки свайпів';

  @override
  String get playerSwapGesturesDesc => 'Яскравість зліва, гучність справа';

  @override
  String get playerOpenBig => 'Відкривати у великому режимі';

  @override
  String get playerOpenBigDesc =>
      'Запускати плеєр на весь екран, без списку серій';

  @override
  String get playerPauseOnBlur => 'Пауза при втраті фокусу';

  @override
  String get playerPauseOnBlurDesc =>
      'Ставити на паузу, коли застосунок перекрито, наприклад шторкою сповіщень, і продовжувати після повернення';

  @override
  String get playerAudioOutput => 'Аудіовивід';

  @override
  String get fontAppDefault => 'Шрифт застосунку';

  @override
  String get fontImport => 'Імпортувати шрифт';

  @override
  String get fontSample =>
      'Щоб з\'їсти ще цих м\'яких французьких булок, та й випий чаю';

  @override
  String get playerSubtitleDelay => 'Затримка субтитрів';

  @override
  String get playerAudioDelay => 'Затримка аудіо';

  @override
  String get playerDelayReset => 'Скинути';

  @override
  String get playerOnlineSubtitles => 'Онлайн-субтитри';

  @override
  String get playerOnlineSearchHint => 'Назва й серія';

  @override
  String get playerOnlineNone => 'Субтитрів не знайдено';

  @override
  String playerOnlineFailed(String error) {
    return 'Не вдалося знайти субтитри: $error';
  }

  @override
  String playerOnlineDownloadFailed(String error) {
    return 'Не вдалося завантажити ці субтитри: $error';
  }

  @override
  String get playerOnlineMatch => 'Підходить до цього файлу';

  @override
  String get playerOnlineEpisode => 'Збіг за серією';

  @override
  String playerOnlineDownloads(int count) {
    return 'Завантажень: $count';
  }

  @override
  String get playerSeekPreview => 'Прев\'ю перемотки';

  @override
  String get playerSeekPreviewDesc =>
      'Показувати маленьке прев\'ю кадру над смугою перемотки. Відкриває другий декодер низької роздільності, тож на стрімах витрачає більше трафіку.';

  @override
  String get playerSettingsChip => 'Налаштування';

  @override
  String get playerAudioDevice => 'Аудіопристрій';

  @override
  String get settingsDownloads => 'Завантаження';

  @override
  String get settingsDownloadsDesc => 'Офлайн-серії, черга й офлайн-режим';

  @override
  String get downloadsTitle => 'Завантаження';

  @override
  String get widgetContinue => 'Продовжити';

  @override
  String get widgetReleases => 'Скоро вийде';

  @override
  String get widgetMore => 'Також в роботі';

  @override
  String get widgetNothing => 'Продовжувати поки що нічого';

  @override
  String get downloadStorageTitle => 'Зберігання';

  @override
  String downloadStorageSummary(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count завантажень',
      one: '1 завантаження',
    );
    return '$_temp0 · $size';
  }

  @override
  String downloadStorageWatched(String size) {
    return '$size already watched or read';
  }

  @override
  String get downloadFreeUp => 'Звільніть місце';

  @override
  String downloadFreeUpConfirm(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count переглянутих завантажень',
      one: '1 переглянуте завантаження',
    );
    return 'Видалити $_temp0 і безкоштовно $size?';
  }

  @override
  String downloadFreed(String size) {
    return 'Звільнений $size';
  }

  @override
  String get downloadDeleteWatched => 'Видалити переглянуте';

  @override
  String get downloadDeleteAll => 'Видалити все';

  @override
  String downloadDeleteAllConfirm(String title) {
    return 'Delete every download of $title?';
  }

  @override
  String get downloadNothingWatched =>
      'Nothing you have finished is downloaded';

  @override
  String get downloadStorageEmpty => 'Жодне завантаження не займає місце';

  @override
  String get downloadsOpenDesc =>
      'Дивись чергу та все збережене на цьому пристрої';

  @override
  String get downloadTitle => 'Завантажити';

  @override
  String get downloadMetaOnly => 'Лише метадані';

  @override
  String get downloadMetaFailed => 'Не вдалося створити папку заголовка';

  @override
  String downloadMetaSaved(String path) {
    return 'Збережено. Помістіть свої файли в $path';
  }

  @override
  String get downloadAlready => 'Уже завантажено або в черзі';

  @override
  String get downloadPickStream => 'Який потік завантажити?';

  @override
  String get downloadPickSubtitle => 'Які субтитри завантажити?';

  @override
  String get downloadPickAudio => 'Яку аудіодоріжку завантажити?';

  @override
  String get downloadAudio => 'Аудіо';

  @override
  String get downloadHlsNeedsFfmpeg =>
      'Цей потік — HLS-плейлист. Для його завантаження потрібне доповнення FFmpeg.';

  @override
  String get downloadSourceMissing => 'Джерело цієї серії не встановлено';

  @override
  String get downloadDashDrm => 'Цей потік захищено DRM';

  @override
  String get downloadDashNoVideo => 'Маніфест DASH не має відео';

  @override
  String get downloadWaitingConnection => 'Чекаємо на з\'єднання';

  @override
  String get downloadSubtitles => 'Субтитри';

  @override
  String get downloadDownloaded => 'Завантажено';

  @override
  String get downloadOffline => 'Офлайн';

  @override
  String get downloadDelete => 'Видалити завантаження';

  @override
  String get downloadCancel => 'Скасувати';

  @override
  String get downloadPause => 'Пауза';

  @override
  String get downloadPaused => 'На паузі';

  @override
  String get downloadResume => 'Продовжити';

  @override
  String get downloadPauseAll => 'Усе на паузу';

  @override
  String get downloadResumeAll => 'Продовжити все';

  @override
  String get downloadQueuedState => 'Чекає в черзі';

  @override
  String get downloadResolving => 'Отримуємо потік…';

  @override
  String get downloadUsedFallback =>
      'Немає відповідного потоку, використано перший';

  @override
  String get downloadTabQueue => 'Черга';

  @override
  String get downloadTabDone => 'Готово';

  @override
  String get downloadTabFailed => 'Помилка';

  @override
  String get downloadEmptyQueue => 'Нічого не завантажується';

  @override
  String get downloadEmptyDone => 'Поки нічого не завантажено';

  @override
  String get downloadEmptyFailed => 'Немає невдалих завантажень';

  @override
  String get downloadNext => 'Наступна серія';

  @override
  String downloadNextN(int count) {
    return 'Наступні серії: $count';
  }

  @override
  String get downloadCustom => 'Custom amount…';

  @override
  String downloadCustomPrompt(int max) {
    return 'How many from here? (1–$max)';
  }

  @override
  String downloadUnwatched(int count) {
    return 'Усі непереглянуті ($count)';
  }

  @override
  String downloadRange(int count) {
    return 'Цей діапазон ($count)';
  }

  @override
  String downloadAll(int count) {
    return 'Усі серії ($count)';
  }

  @override
  String downloadQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count серії додано в чергу',
      many: '$count серій додано в чергу',
      few: '$count серії додано в чергу',
      one: '$count серію додано в чергу',
    );
    return '$_temp0';
  }

  @override
  String downloadFinished(String name) {
    return '$name завантажено';
  }

  @override
  String downloadFailedBody(String name) {
    return '$name: не вдалося завантажити';
  }

  @override
  String downloadStorage(String size) {
    return 'Завантаження займають $size';
  }

  @override
  String get downloadQueueHeader => 'Черга';

  @override
  String get downloadParallel => 'Одночасні завантаження';

  @override
  String get downloadParallelDesc =>
      'Завантажувати по одному або кілька одразу';

  @override
  String get downloadOneByOne => 'По одному';

  @override
  String get downloadNotifications => 'Сповіщення про завантаження';

  @override
  String get downloadNotificationsDesc =>
      'Живий прогрес, де система підтримує, інакше сповіщення про завершення';

  @override
  String get downloadNotifyLive => 'Живі';

  @override
  String get downloadNotifyDone => 'Після завершення';

  @override
  String get downloadNotifyOff => 'Вимк.';

  @override
  String get downloadInfoFile =>
      'Писати інфо-файл поруч із кожним завантаженням';

  @override
  String get downloadInfoFileDesc =>
      'Зберігає потік, якість, субтитри й часи пропуску в маленький .json-файл';

  @override
  String get offlineHeader => 'Офлайн';

  @override
  String get offlineModeDesc =>
      '«Авто» переходить в офлайн, лише якщо застосунок стартує без з\'єднання. «Завжди» лишається офлайн, поки не змінеш.';

  @override
  String get offlineModeOff => 'Вимк.';

  @override
  String get offlineModeAlways => 'Завжди';

  @override
  String get offlineModeOn =>
      'Офлайн-режим увімкнено. Зміни зберігаються тут і відправляться, коли ти знову будеш онлайн.';

  @override
  String get offlineSaved =>
      'Збережено на пристрої, синхронізується, коли ти будеш онлайн';

  @override
  String offlineSynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зміни синхронізовано',
      many: '$count змін синхронізовано',
      few: '$count зміни синхронізовано',
      one: '$count зміну синхронізовано',
    );
    return '$_temp0';
  }

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зміни чекають синхронізації',
      many: '$count змін чекають синхронізації',
      few: '$count зміни чекають синхронізації',
      one: '$count зміна чекає синхронізації',
    );
    return '$_temp0';
  }

  @override
  String get offlinePendingTitle => 'Зміни, що чекають синхронізації';

  @override
  String get offlinePendingNone => 'Нічого не чекає';

  @override
  String get offlineSyncNow => 'Синхронізувати зараз';

  @override
  String get offlineDiscard => 'Відкинути';

  @override
  String get downloadNotOffline =>
      'Цю серію не завантажено, тому вона недоступна офлайн';

  @override
  String get offlineModeChip => 'Офлайн';

  @override
  String get downloadNextChapter => 'Наступний розділ';

  @override
  String downloadNextChapters(int count) {
    return 'Наступні розділи: $count';
  }

  @override
  String downloadUnread(int count) {
    return 'Усі непрочитані ($count)';
  }

  @override
  String downloadAllChapters(int count) {
    return 'Усі розділи ($count)';
  }

  @override
  String downloadPagesProgress(int done, int total) {
    return 'Сторінок: $done / $total';
  }

  @override
  String downloadPagesCount(int count) {
    return 'Сторінок: $count';
  }

  @override
  String get downloadFfmpegTitle => 'Потрібне доповнення FFmpeg';

  @override
  String get downloadFfmpegBody =>
      'Цей потік — HLS-плейлист. Доповнення FFmpeg склеює його частини в один mp4-файл. Без нього частини лежать у теці серії й грають звідти.';

  @override
  String get downloadFfmpegInstall => 'Встановити';

  @override
  String get downloadFfmpegInstalling =>
      'Встановлюємо FFmpeg, це може зайняти час…';

  @override
  String get downloadFinishing => 'Склеюємо частини в один файл…';

  @override
  String downloadSegmentsProgress(int done, int total) {
    return 'Частин: $done / $total';
  }

  @override
  String get downloadTorrentNoFile =>
      'У торенті немає відеофайлу для завантаження';

  @override
  String downloadServiceText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Завантажується $count елемента',
      many: 'Завантажується $count елементів',
      few: 'Завантажується $count елементи',
      one: 'Завантажується $count елемент',
    );
    return '$_temp0';
  }

  @override
  String get downloadAutoDelete => 'Видаляти переглянуті завантаження';

  @override
  String get downloadAutoDeleteDesc =>
      'Видаляє завантаження, коли твій прогрес досягає цієї серії чи розділу';

  @override
  String get downloadConnections => 'З\'єднань на завантаження';

  @override
  String get downloadConnectionsDesc =>
      'Ділить великий файл на частини, що вантажаться одночасно. Деякі сервери це обмежують.';

  @override
  String get downloadPlayChoice => 'Грати з';

  @override
  String get downloadPlayLocalDesc => 'Файл, збережений на цьому пристрої';

  @override
  String get downloadPlayStream => 'Стрімити онлайн';

  @override
  String get downloadPlayStreamDesc => 'Завантажувати серію з джерела';

  @override
  String get offlineFeedTitle => 'Завантажено на цей пристрій';

  @override
  String get offlineFeedEmpty =>
      'Завантаж щось, поки ти онлайн, і воно з\'явиться тут';

  @override
  String get offlineEnabled => 'Офлайн-режим увімкнено';

  @override
  String get offlineDisabled => 'Офлайн-режим вимкнено';

  @override
  String get downloadReadChoice => 'Читати з';

  @override
  String get downloadReadLocalDesc => 'Сторінки, збережені на цьому пристрої';

  @override
  String get downloadReadOnline => 'Читати онлайн';

  @override
  String get downloadReadOnlineDesc => 'Завантажувати розділ з джерела';

  @override
  String downloadDeleteConfirm(String name) {
    return 'Видалити $name з цього пристрою?';
  }

  @override
  String downloadCancelConfirm(String name) {
    return 'Скасувати завантаження $name? Те, що вже завантажено, буде видалено.';
  }

  @override
  String get downloadFfmpegFolder => 'Лишити як теку';

  @override
  String offlineDiscardConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Викинути $count зміни, які так і не надіслано? Це не можна скасувати.',
      many:
          'Викинути $count змін, які так і не надіслано? Це не можна скасувати.',
      few:
          'Викинути $count зміни, які так і не надіслано? Це не можна скасувати.',
      one:
          'Викинути $count зміну, яку так і не надіслано? Це не можна скасувати.',
    );
    return '$_temp0';
  }

  @override
  String get downloadWaitingWifi => 'Чекаємо на Wi-Fi';

  @override
  String get downloadWaitingMetered => 'Пауза на лімітному з\'єднанні';

  @override
  String get downloadWifiOnly => 'Лише Wi-Fi';

  @override
  String get downloadWifiOnlyDesc =>
      'Завантаження чекають, поки ти на мобільному інтернеті';

  @override
  String get downloadMetered => 'Пауза на лімітних з\'єднаннях';

  @override
  String get downloadMeteredDesc =>
      'Також чекає на Wi-Fi, який пристрій вважає лімітним';

  @override
  String get downloadSpeedLimit => 'Ліміт швидкості';

  @override
  String get downloadSpeedLimitDesc =>
      'Обмежує загальну швидкість завантаження';

  @override
  String get downloadUnlimited => 'Без ліміту';

  @override
  String get downloadMoveToTop => 'Нагору';

  @override
  String downloadSwarm(int seeds, int peers) {
    return 'Сідів: $seeds · Пірів: $peers';
  }

  @override
  String get downloadTorrentFile => 'Який файл?';

  @override
  String get downloadTorrentAuto => 'Підбирати серію автоматично';

  @override
  String get downloadTorrentLoading => 'Читаємо торент…';

  @override
  String get watchAutoSource => 'Автоматично перемикатись на наступне джерело';

  @override
  String get watchAutoSourceDesc =>
      'Якщо джерело не знаходить тайтл або не завантажується, спробувати наступне встановлене';

  @override
  String get extensionTest => 'Тест розширень';

  @override
  String get extensionTestCopy => 'Скопіювати помилки та їхні логи';

  @override
  String get extensionTestQuery => 'Пошуковий запит';

  @override
  String get extensionTestRun => 'Запустити';

  @override
  String get extensionTestStop => 'Стоп';

  @override
  String get extensionTestNone => 'Немає встановлених розширень цього типу';

  @override
  String get extensionTestNotRun => 'Ще не тестувалось';

  @override
  String get extensionTestSearch => 'Пошук';

  @override
  String get extensionTestDetail => 'Деталі';

  @override
  String get extensionTestUnits => 'Серії / розділи';

  @override
  String get extensionTestLinks => 'Потоки / сторінки';

  @override
  String extensionTestFailedAt(String step) {
    return 'Помилка на кроці: $step';
  }

  @override
  String extensionTestSummary(int done, int total, int passed, int failed) {
    return 'Протестовано $done з $total · успішно: $passed · помилок: $failed';
  }

  @override
  String get extensionTestCopyLogs => 'Скопіювати все з повними логами';

  @override
  String get onboardingFeaturesTitle => 'Усе в одному місці';

  @override
  String get onboardingFeaturesBody =>
      'Усе, що ти відстежуєш, дивишся й читаєш, без жонглювання застосунками.';

  @override
  String get onboardingFeatureTrack => 'Відстежуй усе';

  @override
  String get onboardingFeatureTrackDesc =>
      'Списки, прогрес і оцінки в AniList, MyAnimeList, Simkl, Kitsu та MangaBaka.';

  @override
  String get onboardingFeatureWatch => 'Дивись і читай';

  @override
  String get onboardingFeatureWatchDesc =>
      'Став розширення й стрімь аніме чи читай мангу й новели просто в застосунку.';

  @override
  String get onboardingFeatureOffline => 'Бери з собою офлайн';

  @override
  String get onboardingFeatureOfflineDesc =>
      'Завантажуй серії й розділи та продовжуй без інтернету.';

  @override
  String get onboardingFeatureSync => 'Тримай списки синхронними';

  @override
  String get onboardingFeatureSyncDesc =>
      'Віддзеркалюй список між сервісами або дай перемогти тому, де прогрес більший.';

  @override
  String get onboardingServices => 'Працює з';

  @override
  String sourceNotifyOn(String source) {
    return 'Вам повідомлять, коли $source матиме щось нове';
  }

  @override
  String get sourceNotifyOff => 'Сповіщення про випуск вимкнено';

  @override
  String get sourceNotifyNeedsSource =>
      'Спочатку виберіть джерело з відповідністю';

  @override
  String sourceNotifyAllOut(int count) {
    return 'Все ($count) вже вийшло, чекати нічого';
  }

  @override
  String get sourceNotifyTooltipOn => 'Зупинити сповіщення про випуски';

  @override
  String get sourceNotifyTooltipOff => 'Повідомляти мене про нові випуски';

  @override
  String sourceFoundEpisode(String number, String source) {
    return 'Епізод $number вийшов на $source';
  }

  @override
  String sourceFoundEpisodes(String from, String to, String source) {
    return 'Епізоди $from–$to вийшли на $source';
  }

  @override
  String sourceFoundChapter(String number, String source) {
    return 'Розділ $number вийшов на $source';
  }

  @override
  String sourceFoundChapters(String from, String to, String source) {
    return 'Розділи $from–$to вийшли на $source';
  }

  @override
  String sourceFoundSummary(int count) {
    return 'У назвах $count є щось нове';
  }

  @override
  String get navSources => 'Джерела';

  @override
  String sourceInactiveOpen(String manager) {
    return 'Це джерело належить до $manager, який не є активною службою розширення';
  }

  @override
  String get sourceAlertsHeader => 'Сповіщення про випуск';

  @override
  String get sourceAlertsSwitch =>
      'Перевірити заголовки, на які ви підписалися';

  @override
  String get sourceAlertsSwitchDesc =>
      'Кожного разу, коли програма відкривається, для назв, які ви ввімкнули';

  @override
  String get sourceSkipUnstarted =>
      'Пропустіть заголовки, які ви ще не починали';

  @override
  String get sourceSkipUnstartedDesc =>
      'Ще нічого не дивився і не читав, але випуски вже є';

  @override
  String get sourceSkipUnseen =>
      'Пропускайте, поки у вас є непереглянуті серії';

  @override
  String get sourceSkipUnseenDesc =>
      'У вас ще є випущені серії, щоб наздогнати';

  @override
  String get sourceManage => 'Підписки';

  @override
  String sourceManageDesc(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count назв',
      one: '1 назва',
      zero: 'Без назв',
    );
    return '$_temp0';
  }

  @override
  String get sourceCheckNow => 'Перевір зараз';

  @override
  String get sourceCheckNowDesc => 'Ігнорує розклад і правила пропуску';

  @override
  String get sourceChecking => 'Перевірка…';

  @override
  String sourceCheckResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У назвах $count є щось нове',
      one: '1 назва має щось нове',
      zero: 'Нічого нового',
    );
    return '$_temp0';
  }

  @override
  String get sourceEmpty => 'Ще немає підписок';

  @override
  String get sourceEmptyMessage =>
      'Торкніться дзвіночка над епізодами заголовка, щоб отримати сповіщення про нові';

  @override
  String get sourceAll => 'все';

  @override
  String sourceInactive(String manager) {
    return 'Неактивний: $manager';
  }

  @override
  String sourceMissingDesc(String source) {
    return '$source не встановлено в цій службі розширення';
  }

  @override
  String get sourceUnreachable => 'Джерело не відповідає';

  @override
  String get sourceFinished => 'Готово';

  @override
  String get sourceSkippedCompleted => 'Пропущено: завершено';

  @override
  String get sourceSkippedUnstarted => 'Пропущено: не розпочато';

  @override
  String get sourceSkippedUnseen => 'Пропущені: непереглянуті епізоди';

  @override
  String get sourceWaiting => 'Чекаю наступного випуску';

  @override
  String sourceNextCheck(String when) {
    return 'Наступна перевірка $when';
  }

  @override
  String get sourceSoon => 'скоро';

  @override
  String sourceInHours(int count) {
    return 'в $countгод';
  }

  @override
  String sourceInDays(int count) {
    return 'в $countд';
  }

  @override
  String sourceLatest(String number) {
    return 'Останній: $number';
  }

  @override
  String get sourceMute => 'Вимкнути звук';

  @override
  String get sourceUnmute => 'Увімкнути звук';

  @override
  String get sourceMuted => 'Вимкнено';

  @override
  String get sourceUnsubscribe => 'Відписатися';

  @override
  String get sourcePickAnother => 'Виберіть інше джерело';

  @override
  String get sourceOpenExtensions => 'Відкриті розширення';

  @override
  String get sourceNoticesEmpty => 'Поки що немає повідомлень про випуск';

  @override
  String get sourceNoticesEmptyMessage =>
      'Тут відображаються нові епізоди та розділи з назв, на які ви підписалися';

  @override
  String get sourceOpenTitle => 'Відкритий заголовок';

  @override
  String get extensionsLoading => 'Завантаження розширень…';

  @override
  String get updateWhatsNew => 'Що нового';

  @override
  String get updateLater => 'Пізніше';

  @override
  String get updateSkipVersion => 'Пропустити цю версію';

  @override
  String get updatePreparing => 'Підготовка…';

  @override
  String get updateDownloading => 'Завантаження';

  @override
  String get updateInstalling => 'Встановлення…';

  @override
  String updateSizeOf(String done, String total) {
    return '$done з $total';
  }

  @override
  String updateSpeed(String speed) {
    return '$speed/с';
  }

  @override
  String updateReleased(String date) {
    return 'Випущено $date';
  }

  @override
  String get updateNoAsset =>
      'Цей випуск не має завантаження для вашого пристрою';

  @override
  String get updateUpToDate => 'Ви використовуєте останню версію';

  @override
  String get updateIosHint =>
      'Збірок iOS немає в App Store. Візьміть .ipa зі сторінки випуску та завантажте його за допомогою AltStore або SideStore';

  @override
  String get updateOpenedBrowser => 'Перевірте свій браузер';

  @override
  String get updateTryAgain => 'Спробуйте знову';

  @override
  String get settingsNotifications => 'Сповіщення';

  @override
  String get settingsNotificationsDesc =>
      'Сповіщення про ваші списки, нові епізоди та розділи та відповіді на коментарі';

  @override
  String get settingsAboutUpdates => 'Про та оновлення';

  @override
  String get settingsAboutUpdatesDesc =>
      'Оновлення програми, версія, журнали, посилання та підтримка';

  @override
  String get settingsGroupAccount => 'Ваш рахунок';

  @override
  String get settingsGroupContent => 'Зміст';

  @override
  String get settingsGroupApp => 'додаток';

  @override
  String get settingsAnimeDesc =>
      'Програвач, субтитри, пропуск, список епізодів і деталі епізоду';

  @override
  String get settingsMangaDesc =>
      'Режим читання, елементи керування, дисплей і відстеження розділів';

  @override
  String get settingsNovelDesc =>
      'Текст, гортання сторінок, переклад і читання вголос';

  @override
  String get settingsLocalPlay => 'Місцева гра';

  @override
  String get settingsLocalPlayDesc =>
      'Відтворюйте файли, папки, мережеві потоки та торренти або відкривайте книгу';

  @override
  String get settingsLocalPlayVideo => 'відео';

  @override
  String get settingsLocalPlayBooks => 'Книги';

  @override
  String get settingsWatchSections => 'Розділи';

  @override
  String get settingsSectionLists => 'Списки епізодів і розділів';

  @override
  String get settingsSectionProgress => 'Відстеження прогресу';

  @override
  String get updateChannelDesc =>
      'Стабільною є перевірена версія. Попередня версія та альфа-версія отримують нові функції раніше, але можуть вийти з ладу';

  @override
  String get checkNowDesc => 'Відразу шукайте новішу версію';

  @override
  String get generalSectionBasics => 'Мова та поведінка';

  @override
  String get generalSectionSecurity => 'Безпека';

  @override
  String get generalSectionPrivacy => 'Конфіденційність';

  @override
  String get secPlayerPlayback =>
      'Швидкість за замовчуванням, автоматичне відтворення, розмір відео, орієнтація та картинка в картинці';

  @override
  String get secPlayerSkip =>
      'Пропускати відкриття, закінчення та підсумки автоматично';

  @override
  String get secPlayerControls =>
      'Проведіть пальцем, утримуйте та торкайтеся жестів і шукайте попередній перегляд';

  @override
  String get secPlayerSubtitles =>
      'Мови, зовнішній вигляд і відтворення субтитрів';

  @override
  String get secPlayerShaders => 'Розширення аніме та власні шейдери';

  @override
  String get secPlayerEngine =>
      'Декодер, відео та аудіо вихід, буферизація. Змінюйте їх, лише якщо виникають проблеми з відтворенням';

  @override
  String get secPlayerMpv => 'mpv.conf, скрипти та розширене налаштування';

  @override
  String get secAnimeList => 'Епізоди-заповнювачі та непереглянуті мініатюри';

  @override
  String get secProgress =>
      'Коли прогрес перегляду чи читання зберігається у вашому списку';

  @override
  String get secAnimeDetails =>
      'Звідки взято назви епізодів, мініатюри та підсумки';

  @override
  String get secReaderReading =>
      'Режим читання, гортання сторінок, масштабування та наступна глава';

  @override
  String get secReaderControls =>
      'Торкніться зон, клавіш гучності та автоматичного прокручування';

  @override
  String get secReaderDisplay =>
      'Фон, яскравість, повний екран і номер сторінки';

  @override
  String get secNovelText =>
      'Шрифт, розмір, інтервал, поля та гортання сторінок';

  @override
  String get secNovelTranslate => 'Перекладайте розділи під час читання';

  @override
  String get secNovelSpeech => 'Голос, швидкість і тон для читання вголос';

  @override
  String get secNotifyAbout =>
      'Виберіть види діяльності, які надсилають сповіщення';

  @override
  String get layoutTitle => 'Макет';

  @override
  String get layoutDesc =>
      'Виберіть, перемістіть і приховайте кнопки на смугах';

  @override
  String get layoutHint =>
      'Перетягніть кнопку, щоб перемістити її (спочатку утримуйте на сенсорному екрані). Торкніться одного, щоб вирізати, перемістити або сховати його';

  @override
  String layoutDropInto(String zone) {
    return 'Зайти: $zone';
  }

  @override
  String layoutCutting(String name) {
    return 'Переміщення $name. Натисніть кнопку вставки, щоб розмістити його';
  }

  @override
  String get layoutTitleFixed => 'Назва';

  @override
  String get layoutZoneTopStart => 'Верхня панель перед заголовком';

  @override
  String get layoutZoneTopEnd => 'Верхня панель після заголовка';

  @override
  String get layoutZoneBottomStart => 'Нижня панель, ліворуч';

  @override
  String get layoutZoneBottomEnd => 'Нижня панель справа';

  @override
  String get layoutZoneSecondRow =>
      'Приховано: другий рядок у звичайному вигляді';

  @override
  String get layoutZoneOverflow => 'Приховано: у меню Додатково';

  @override
  String get layoutEmptyZone => 'Опустіть кнопки сюди';

  @override
  String get layoutCut => 'Вирізати';

  @override
  String get layoutPaste => 'Вставте сюди';

  @override
  String get layoutHide => 'Сховати';

  @override
  String layoutMoveTo(String zone) {
    return 'Перейти до $zone';
  }

  @override
  String get layoutReset => 'Скинути до замовчування';

  @override
  String get layoutMore => 'більше';

  @override
  String get sourceWhyAction => 'Чому немає оповіщення?';

  @override
  String get sourceWhyStatus => 'Статус';

  @override
  String get sourceWhyLastCheck => 'Востаннє перевірено';

  @override
  String get sourceWhyNever => 'ще ні';

  @override
  String get sourceWhyNextCheck => 'Наступна перевірка';

  @override
  String get sourceWhyNewest => 'Найновіший у джерела';

  @override
  String get sourceWhyProgress => 'Ваш прогрес';

  @override
  String get sourceWhyListStatus => 'Статус списку';

  @override
  String get sourceWhyFailures => 'Невдалі перевірки поспіль';

  @override
  String get sourceWhyLastRelease => 'Останній новий випуск';

  @override
  String get sourceWhyVerdictNew =>
      'Новий випуск з’являється тут, щойно джерело містить його в списку, і виконується наступна перевірка.';

  @override
  String get sourceWhyVerdictAhead =>
      'Джерело вже випереджає ваш прогрес, тому вам про це сказали один раз. Прочитайте або подивіться його, щоб отримати наступне сповіщення.';

  @override
  String get sourceWhyVerdictSkipped =>
      'Цей заголовок пропускається за наведеними вище правилами. Змініть їх у налаштуваннях сповіщень або скористайтеся Перевірити зараз, щоб все одно запустити його.';

  @override
  String get sourceWhyVerdictBroken =>
      'Джерело недоступне або його видалено, тому нічого не перевіряється.';

  @override
  String get sourceWhyVerdictMuted => 'Цю підписку вимкнено.';

  @override
  String get externalPlayerTitle => 'Відкрити потік в іншому місці';

  @override
  String get externalCopyUrl => 'Копіювати посилання на потік';

  @override
  String get externalCopied => 'Посилання на потік скопійовано';

  @override
  String get externalChooser => 'Відкрити в іншій програмі';

  @override
  String get externalVlc => 'Відкрити у VLC';

  @override
  String get externalMpv => 'Відкрити в mpv';

  @override
  String get externalWebVideoCast => 'Відтворення веб-відео';

  @override
  String get castViaAppHint => 'Надішліть потік до програми Web Video Cast';

  @override
  String get externalFailed => 'Не вдалося відкрити потік. Плеєр встановлений?';

  @override
  String get addonInstalled => 'встановлено';

  @override
  String get loadFailedActivity => 'Не вдалося завантажити активність';

  @override
  String get loadFailedFavourites =>
      'Не вдалося завантажити вибране. Повторіть спробу';

  @override
  String get loadFailedStats => 'Не вдалося завантажити статистику';

  @override
  String get loadFailedReplies => 'Не вдалося завантажити відповіді';

  @override
  String get cantBeUndone => 'Цю дію не можна скасувати.';

  @override
  String get searchTags => 'Пошук тегів';

  @override
  String get spoilerTapToView => 'Спойлер, торкніться, щоб переглянути';

  @override
  String get mediaVideo => 'відео';

  @override
  String get notificationSomeone => 'Хтось';

  @override
  String get notificationATitle => 'заголовок';

  @override
  String get notificationAddedDetail => 'Був доданий до AniList';

  @override
  String get updateNoReleases => 'Випусків не знайдено';

  @override
  String get updateInvalidResponse => 'Недійсна відповідь на оновлення';

  @override
  String anilistRateLimited(String seconds) {
    return 'AniList rate limit reached. Try again in $seconds seconds.';
  }

  @override
  String get commentsRateLimited => 'Тариф обмежений';

  @override
  String get commentsConnectFailed => 'Не вдалося підключитися';

  @override
  String get dnsNoRecords => 'Записи A не повернуто';

  @override
  String get importTokenRejected => 'Маркер відхилено';

  @override
  String get developerRoleLead => 'Провідний розробник';

  @override
  String get developerRoleModerator => 'Модератор Discord';

  @override
  String extensionManagerTitle(String type) {
    return '$type менеджер';
  }

  @override
  String extensionsOfType(String type) {
    return '$type розширення';
  }

  @override
  String extensionSettingsTitle(String name) {
    return 'Налаштування $name';
  }

  @override
  String extensionNoSettings(String name) {
    return '$name не надає жодних налаштувань.';
  }

  @override
  String notificationAired(String episode, String title) {
    return 'Епізод $episode з $title вийшов в ефір';
  }

  @override
  String notificationAiredDetail(String episode) {
    return 'Епізод $episode вийшов в ефір';
  }

  @override
  String notificationAdded(String title) {
    return '$title додано до AniList';
  }

  @override
  String updateNotFound(String message) {
    return 'Серверу оновлення не вдалося знайти цей випуск: $message';
  }

  @override
  String get installStepJre => 'Середа виконання Java';

  @override
  String get installStepCore => 'Ядро виконання';

  @override
  String installStepsProgress(int current, int total) {
    return 'Крок $current з $total';
  }

  @override
  String get stepChecking => 'Перевірка…';

  @override
  String get stepUpToDate => 'В актуальному стані';

  @override
  String stepUpToDateWith(String detail) {
    return 'Актуально · $detail';
  }

  @override
  String get stepWillInstall => 'Буде встановлено';

  @override
  String get stepWillUpdate => 'Буде оновлено';

  @override
  String stepWillUpdateTo(String version) {
    return 'Буде оновлено до $version';
  }

  @override
  String get stepInstalled => 'встановлено';

  @override
  String get stepNotNeeded => 'Тут не потрібен';

  @override
  String get stepFailed => 'Не вдалося';

  @override
  String stepFailedWith(String reason) {
    return 'Помилка: $reason';
  }

  @override
  String get installNeedsRuntime =>
      'Він працює на середовищі виконання Java та спільному ядрі середовища виконання. Вони встановлюються спочатку та оновлюються, якщо змінилися.';

  @override
  String get installRuntimeNewer =>
      'Середовище виконання, на якому працює цей менеджер, має оновлення.';

  @override
  String get removeJvmTitle => 'Видалити середовище виконання Java?';

  @override
  String get removeJvmMessage =>
      'Диспетчери розширень робочого столу припиняють працювати, доки його не буде встановлено знову. Він завантажується знову під час наступного встановлення або відкриття.';

  @override
  String get runtimePreparing => 'Підготовка середовища виконання…';

  @override
  String get calendarAll => 'все';

  @override
  String get calendarAnime => 'аніме';

  @override
  String get calendarManga => 'Манга';

  @override
  String get readerCloudflare => 'Відкрити в браузері (перевірка Cloudflare)';

  @override
  String get badgeBoardHint =>
      'Перетягніть значок у кут першої картки або перетягніть значок, який уже є на ній, щоб перемістити його. Бейджі міняються місцями, тому жоден ніколи не накладається. Торкніться значка нижче, щоб увімкнути або вимкнути його.';

  @override
  String get unreadCounter => 'Лічильник непрочитаних';

  @override
  String get settingsShortcuts => 'Комбінації клавіш';

  @override
  String get settingsShortcutsDesc =>
      'Перегляньте, змініть і вимкніть кожен ключ';

  @override
  String get shortcutGroupApp => 'додаток';

  @override
  String get shortcutGroupPlayer => 'Відеоплеєр';

  @override
  String get shortcutGroupReader => 'читач';

  @override
  String get shortcutsEnableApp => 'Ярлики програм';

  @override
  String get shortcutsEnablePlayer => 'Ярлики програвача';

  @override
  String get shortcutsEnableReader => 'Ярлики читача';

  @override
  String get shortcutsEnableDesc =>
      'Увімкнути або вимкнути кожну клавішу в цій групі';

  @override
  String get shortcutNotSet => 'Не встановлено';

  @override
  String get shortcutAddKey => 'Додайте ключ';

  @override
  String get shortcutResetOne => 'Скинути до замовчування';

  @override
  String get shortcutResetAll => 'Скинути всі ярлики';

  @override
  String get shortcutResetAllDesc =>
      'Поверніть усі ключі до стандартних значень';

  @override
  String get shortcutPress => 'Натисніть потрібну клавішу або комбінацію';

  @override
  String get shortcutPressHint =>
      'Кожна комбінація може належати лише до однієї дії, тому її переміщує.';

  @override
  String get shortcutSeekPercent => 'Перейдіть до певної частини відео';

  @override
  String get shortcutSeekPercentKeys => '0 – 9';

  @override
  String get shortcutAppBack => 'Іди назад';

  @override
  String get shortcutAppFullscreen => 'Перемкнути повноекранний режим';

  @override
  String get shortcutAppGlass => 'Перемкнути режим скла';

  @override
  String get shortcutAppMaterialYou => 'Перемкнути матеріал Ви';

  @override
  String get shortcutAppDark => 'Увімкнути темний режим';

  @override
  String get shortcutAppOled => 'Переключити OLED на чорний';

  @override
  String get shortcutAppSearch => 'Відкрийте пошук';

  @override
  String get shortcutAppSettings => 'Відкрийте налаштування';

  @override
  String get shortcutAppDownloads => 'Відкрийте завантаження';

  @override
  String get shortcutAppNotifications => 'Відкрити сповіщення';

  @override
  String get shortcutAppIncognito => 'Увімкнути інкогніто';

  @override
  String get shortcutAppShortcuts => 'Показати комбінації клавіш';

  @override
  String get shortcutPlayerPlayPause => 'Відтворення або пауза';

  @override
  String get shortcutPlayerSeekForward => 'Шукати вперед';

  @override
  String get shortcutPlayerSeekBack => 'Шукати назад';

  @override
  String get shortcutPlayerSeekForwardLong => 'Перейти вперед на 30 секунд';

  @override
  String get shortcutPlayerSeekBackLong => 'Перейти на 30 секунд назад';

  @override
  String get shortcutPlayerFrameForward => 'Наступний кадр';

  @override
  String get shortcutPlayerFrameBack => 'Попередній кадр';

  @override
  String get shortcutPlayerVolumeUp => 'Збільшити гучність';

  @override
  String get shortcutPlayerVolumeDown => 'Зменшити гучність';

  @override
  String get shortcutPlayerMute => 'Вимкнути звук';

  @override
  String get shortcutPlayerFullscreen => 'Повний екран';

  @override
  String get shortcutPlayerNext => 'Наступний епізод';

  @override
  String get shortcutPlayerPrevious => 'Попередній епізод';

  @override
  String get shortcutPlayerSkip => 'Пропустіть вступ або кінцівку';

  @override
  String get shortcutPlayerPanel => 'Список епізодів';

  @override
  String get shortcutPlayerSpeedUp => 'Швидше відтворення';

  @override
  String get shortcutPlayerSpeedDown => 'Повільніше відтворення';

  @override
  String get shortcutPlayerSpeedReset => 'Нормальна швидкість';

  @override
  String get shortcutPlayerSubtitleToggle => 'Увімкнути або вимкнути субтитри';

  @override
  String get shortcutPlayerSubtitleCycle => 'Наступна доріжка субтитрів';

  @override
  String get shortcutPlayerAudioCycle => 'Наступна звукова доріжка';

  @override
  String get shortcutPlayerStreamCycle => 'Наступний потік';

  @override
  String get shortcutPlayerFit => 'Змінити розмір відео';

  @override
  String get shortcutReaderRight => 'Сторінка праворуч';

  @override
  String get shortcutReaderLeft => 'Сторінка ліворуч';

  @override
  String get shortcutReaderNextPage => 'Наступна сторінка';

  @override
  String get shortcutReaderPreviousPage => 'Попередня сторінка';

  @override
  String get shortcutReaderControls =>
      'Показати або приховати елементи керування';

  @override
  String get shortcutReaderNextChapter => 'Наступна глава';

  @override
  String get shortcutReaderPreviousChapter => 'Попередня глава';

  @override
  String shortcutTaken(String action) {
    return 'Взято з $action';
  }

  @override
  String get incognitoTurnedOn => 'Режим інкогніто ввімкнено';

  @override
  String get incognitoTurnedOff => 'Режим інкогніто вимкнено';

  @override
  String get onHoldAnime => 'Аніме на очікуванні';

  @override
  String get onHoldManga => 'Манга на очікуванні';

  @override
  String get droppedAnime => 'Випав аніме';

  @override
  String get droppedManga => 'Випала манга';

  @override
  String get generalSectionDesktop => 'Робочий стіл';

  @override
  String get closeAction => 'Коли вікно закрите';

  @override
  String get closeActionQuit => 'Закрийте програму';

  @override
  String get closeActionWhenBusy =>
      'Продовжуйте працювати в треї, поки щось працює';

  @override
  String get closeActionAlways => 'Завжди продовжуйте працювати в лотку';

  @override
  String get gamepadNav => 'Навігація геймпада';

  @override
  String get gamepadNavDesc =>
      'Переміщайтеся по програмі та керуйте гравцем за допомогою ігрового контролера';

  @override
  String get trayShow => 'Показати Дартоцу';

  @override
  String get trayQuit => 'Вийти';

  @override
  String get trayIdle => 'Нічого не працює';

  @override
  String trayDownloading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Завантаження елементів $count',
      one: 'Завантаження елемента $count',
    );
    return '$_temp0';
  }

  @override
  String get traySyncing => 'Синхронізація списків';

  @override
  String get trayUpdating => 'Оновлення програми';

  @override
  String get trayPlaying => 'Гра в маленьке віконце';

  @override
  String get traySearch => 'Пошук';

  @override
  String get trayPauseDownloads => 'Призупинити завантаження';

  @override
  String get trayResumeDownloads => 'Відновити завантаження';

  @override
  String get playerDownloadTitle => 'Завантаження плеєра';

  @override
  String get playerDownloadBody =>
      'Dartotsu отримує свій відеомобіль один раз. Відтворення почнеться, як тільки він буде готовий.';

  @override
  String get playerDownloadStarting => 'Початок завантаження…';

  @override
  String get playerDownloadFailedTitle => 'Не вдалося отримати плеєр';

  @override
  String get playerDownloadFailedBody =>
      'Перевірте підключення та повторіть спробу. Завантаження продовжується там, де зупинилося.';

  @override
  String get playerDownloadRetry => 'Спробуйте знову';

  @override
  String get playerDownloadCopy => 'Скопіюйте деталі';

  @override
  String get removePlayerTitle => 'Видалити плеєр?';

  @override
  String get removePlayerMessage =>
      'Відео не можна відтворювати, доки плеєр не буде завантажено знову.';

  @override
  String get trailerFailed =>
      'Не вдалося відтворити трейлер тут, відкривши його в браузері';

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
