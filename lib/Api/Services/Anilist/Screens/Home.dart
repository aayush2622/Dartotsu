import '../../../../Core/Preferences/Pref.dart';
import '../../../../Core/Services/LayoutPref.dart';
import '../../../../Core/Services/MediaService.dart';
import '../Auth.dart';
import '../Prefs.dart';

class AnilistHomeView extends HomeScreenView {
  AnilistHomeView(super.service);

  @override
  Pref<bool>? get storiesPref => AnilistPref.showStories;

  @override
  Stream<List<ScreenWidget>> screenStream() {
    if (!anilistAuth.isLoggedIn) return super.screenStream();
    return sectionWidgets(
      anilistAuth.queries.homeJobs(),
      parallel: AnilistPref.queryLoadMode.value == QueryLoadMode.sequential,
      build: ScreenWidget.media,
    ).map(
      (list) =>
          applyLayout(list, (w) => w.title ?? '', AnilistPref.homeLayout.value),
    );
  }

  @override
  bool isHiddenSection(String title) =>
      title == kHiddenMediaTitle &&
      AnilistPref.homeLayout.value[kHiddenMediaTitle] != true;

  @override
  Future<List<String?>> bannerImages() => anilistAuth.queries.getBannerImages();
}
