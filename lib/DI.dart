import 'Core/Cast/CastService.dart';
import 'Screen/Together/TogetherController.dart';

import 'dart:async';

import 'Api/Discord/BaseDiscordRPC.dart';
import 'Core/Desktop/TrayController.dart';
import 'Core/Input/GamepadNav.dart';
import 'Api/Discord/DiscordAccount.dart';
import 'Api/Discord/DiscordRpcRouter.dart';
import 'Api/Discord/DiscordPresenceController.dart';
import 'Api/Services/Anilist/Auth.dart';
import 'Api/Services/MyAnimeList/Auth.dart';
import 'Api/Services/Simkl/Auth.dart';
import 'Api/Services/Trakt/Auth.dart';
import 'Api/Services/Kitsu/Auth.dart';
import 'Api/Services/MangaBaka/Auth.dart';
import 'Api/Services/AnimePlanet/Auth.dart';
import 'Api/Services/Comick/Auth.dart';
import 'Api/Services/MangaUpdates/Auth.dart';
import 'Api/Updater/AppUpdater.dart';
import 'Core/Offline/NetStatus.dart';
import 'Core/Security/AppLock.dart';
import 'Core/Offline/OfflineMode.dart';
import 'Core/Offline/PendingWrites.dart';
import 'Core/Downloads/DownloadEngine.dart';
import 'Core/Analytics/AnalyticsManager.dart';
import 'Screen/Detail/Comments/Data/CommentAlerts.dart';
import 'Screen/Detail/Comments/Data/CommentsApi.dart';
import 'Core/NetworkManager/NetworkManager.dart';
import 'Core/NotificationManager/NotificationManager.dart';
import 'Core/Services/ActivityAlerts.dart';
import 'Core/SourceAlerts/SourceAlerts.dart';
import 'Core/SourceAlerts/SourceSubscriptions.dart';
import 'Core/Services/MediaServiceController.dart';
import 'Screen/Settings/Sync/Data/SyncController.dart';
import 'Core/ThemeManager/CardStyleController.dart';
import 'Core/ThemeManager/LocaleController.dart';
import 'Core/ThemeManager/ThemeController.dart';
import 'Utils/Functions/RefreshController.dart';
import 'Core/Preferences/PrefManager.dart';
import 'Screen/Player/Engine/PlayerSettings.dart';
import 'Screen/Reader/Engine/ReaderSettings.dart';
import 'Core/SettingsSync/GithubAuth.dart';
import 'Core/SettingsSync/SettingsSync.dart';
import 'Core/State/State.dart';
import 'Screen/Detail/Watch/Data/Media/MediaRecord.dart';
import 'Screen/Detail/Watch/Data/Media/ResumeStore.dart';

/// Single registration point for every long-lived controller.
///
/// Eager (`put`): infrastructure needed immediately at startup.
/// Lazy (`lazyPut`): built on first `find<T>()`. Hooks that only poke an
/// existing controller use `findBuilt`, so a restore never constructs one.
class DI {
  static void init() {
    _wireHooks();
    _putInfrastructure();
    _lazyApp();
    _lazyServices();
    _lazyOffline();
    _lazyDiscord();
  }

  static void _wireHooks() {
    SettingsSync.titleHooks.addAll([
      MediaRecords.reload,
      ResumeStore.reload,
      LocalListStore.reloadAll,
      () => findBuilt<RefreshController>()?.all(),
    ]);
    SettingsSync.secretHooks.add(() {
      findBuilt<DiscordAccount>()?.onSignedIn();
      for (final service in find<MediaServiceController>().services) {
        final auth = service.auth;
        if (auth != null && auth.isLoggedIn) unawaited(auth.refreshUser());
      }
    });
    PrefManager.customReloaders.addAll({
      'PLAYER/playerSettings': PlayerPrefs.reload,
      'READER/readerSettings': ReaderPrefs.reload,
      'READER/webtoonReaderSettings': ReaderPrefs.reload,
    });
    PrefManager.restoreHooks.addAll([
      MediaRecords.reload,
      ResumeStore.reload,
      () => findBuilt<PendingWrites>()?.reload(),
      () => findBuilt<DownloadEngine>()?.reload(),
      () => findBuilt<SourceSubscriptions>()?.reload(),
      LocalListStore.reloadAll,
      () => findBuilt<NetworkManager>()?.cookieManager.reload(),
    ]);
  }

  static void _putInfrastructure() {
    put(NetworkManager());
    put(AnalyticsManager());
    unawaited(put(NotificationManager(), permanent: true).initialize());
  }

  static void _lazyApp() {
    lazyPut<AppLock>(AppLock.new);
    lazyPut<ThemeController>(ThemeController.new);
    lazyPut<CardStyleController>(CardStyleController.new);
    lazyPut<LocaleController>(LocaleController.new);
    lazyPut<RefreshController>(RefreshController.new);
    lazyPut<AppUpdater>(AppUpdater.new);
    lazyPut<SettingsSync>(SettingsSync.new);
    lazyPut<GithubAuth>(GithubAuth.new);
    lazyPut<TogetherController>(TogetherController.new);
    lazyPut<CastService>(CastService.new);
  }

  static void _lazyServices() {
    lazyPut<MediaServiceController>(MediaServiceController.new);
    lazyPut<AnilistAuth>(AnilistAuth.new);
    lazyPut<MalAuth>(MalAuth.new);
    lazyPut<SimklAuth>(SimklAuth.new);
    lazyPut<TraktAuth>(TraktAuth.new);
    lazyPut<KitsuAuth>(KitsuAuth.new);
    lazyPut<MangaBakaAuth>(MangaBakaAuth.new);
    lazyPut<MangaUpdatesAuth>(MangaUpdatesAuth.new);
    lazyPut<AnimePlanetAuth>(AnimePlanetAuth.new);
    lazyPut<ComickAuth>(ComickAuth.new);
    lazyPut<SyncController>(SyncController.new);
    lazyPut<CommentsApi>(() => CommentsApi(find<AnilistAuth>().token));
    lazyPut<CommentAlerts>(CommentAlerts.new);
    lazyPut<ActivityAlerts>(ActivityAlerts.new);
    lazyPut<SourceSubscriptions>(SourceSubscriptions.new);
    lazyPut<SourceAlerts>(SourceAlerts.new);
  }

  static void _lazyOffline() {
    lazyPut<NetStatus>(NetStatus.new);
    lazyPut<PendingWrites>(PendingWrites.new);
    lazyPut<OfflineMode>(OfflineMode.new);
    lazyPut<DownloadEngine>(DownloadEngine.new);
  }

  static void _lazyDiscord() {
    lazyPut<DiscordPresenceController>(DiscordPresenceController.new);
    lazyPut<DiscordRpcRouter>(DiscordRpcRouter.new);
    lazyPut<BaseDiscordRPC>(() => find<DiscordRpcRouter>());
    lazyPut<DiscordAccount>(DiscordAccount.new);
    lazyPut<TrayController>(TrayController.new);
    lazyPut<GamepadNav>(GamepadNav.new);
  }
}
