import 'Api/SectionJobs.dart';
import '../ThemeManager/LanguageSwitcher.dart';
import 'Screens/ServiceScreens.dart' show localSectionPrefix;

String sectionLabel(String title) => title.startsWith(localSectionPrefix)
    ? getString.localSection(
        sectionLabel(title.substring(localSectionPrefix.length)),
      )
    : _sectionLabel(title);

const kAnimeSuffix = ' · Anime';
const kShowsSuffix = ' · Movies & Series';
const kMangaSuffix = ' · Manga';
const kNovelsSuffix = ' · Novels';

String _sectionLabel(String title) {
  for (final (suffix, kind) in [
    (kAnimeSuffix, () => getString.anime),
    (kShowsSuffix, () => getString.moviesAndSeries),
    (kMangaSuffix, () => getString.manga),
    (kNovelsSuffix, () => getString.novels),
  ]) {
    if (title.endsWith(suffix)) {
      return getString.splitSection(
        _sectionLabel(title.substring(0, title.length - suffix.length)),
        kind(),
      );
    }
  }
  return _named(title);
}

String _named(String title) => switch (title) {
  'Continue Watching' => getString.continueWatching,
  'Continue Reading' => getString.continueReading,
  'Favourite Anime' => getString.favouriteAnimeSection,
  'Favourite Manga' => getString.favouriteMangaSection,
  'Planned Anime' => getString.plannedAnime,
  'Planned Manga' => getString.plannedManga,
  'Completed Anime' => getString.completedAnime,
  'Completed Manga' => getString.completedManga,
  kHiddenMediaTitle => getString.hiddenMedia,
  'Recent Updates' => getString.recentUpdates,
  'Trending Now' => getString.trendingNow,
  'Rising' => getString.rising,
  'Latest Releases' => getString.latestReleases,
  'Top Rated' => getString.topRated,
  'Popular This Season' => getString.popularThisSeason,
  'Trending Movies' => getString.trendingMovies,
  'Top Rated Series' => getString.topRatedSeries,
  'Most Favourite Series' => getString.mostFavouriteSeries,
  'Popular Anime' => getString.popularAnime,
  'Trending Manhwa' => getString.trendingManhwa,
  'Trending Novels' => getString.trendingNovels,
  'Top Rated Manga' => getString.topRatedManga,
  'Most Favourite Manga' => getString.mostFavouriteManga,
  'Popular Manga' => getString.popularManga,
  'Top Movies' => getString.topMovies,
  'Top ONA' => getString.topOna,
  'Top OVA' => getString.topOva,
  'Most Popular' => getString.mostPopular,
  'Most Favourite' => getString.mostFavourite,
  'Upcoming' => getString.upcoming,
  'Top Manga' => getString.topManga,
  'Top Manhwa' => getString.topManhwa,
  'Top Manhua' => getString.topManhua,
  'Top Novels' => getString.topNovels,
  'Top One-shots' => getString.topOneShots,
  'Plan to Watch' => getString.planToWatch,
  'Trending Movies Today' => getString.trendingMoviesToday,
  'Trending Shows Today' => getString.trendingShowsToday,
  'Trending Movies This Week' => getString.trendingMoviesWeek,
  'Trending Shows This Week' => getString.trendingShowsWeek,
  'Most Watched Movies This Month' => getString.mostWatchedMoviesMonth,
  'Most Watched Shows This Month' => getString.mostWatchedShowsMonth,
  'Trending This Week' => getString.trendingThisWeek,
  'Most Watched This Month' => getString.mostWatchedThisMonth,
  'Airing Now' => getString.airingNow,
  'Top Rated Movies' => getString.topRatedMovies,
  'Top Rated Shows' => getString.topRatedShows,
  'Korean Dramas' => getString.koreanDramas,
  'Chinese Dramas' => getString.chineseDramas,
  'Japanese Dramas' => getString.japaneseDramas,
  'Thai Dramas' => getString.thaiDramas,
  'Turkish Dramas' => getString.turkishDramas,
  'Mini Series' => getString.miniSeries,
  'Missing Sequel' => getString.missingSequel,
  'Recommended' => getString.recommendedSection,
  'On Hold' => getString.onHold,
  'On Hold Anime' => getString.onHoldAnime,
  'On Hold Manga' => getString.onHoldManga,
  'Dropped Anime' => getString.droppedAnime,
  'Dropped Manga' => getString.droppedManga,
  'Completed' => getString.completed,
  'Planned' => getString.planned,
  'Watchlist' => getString.watchlist,
  'Recommended Shows' => getString.recommendedShows,
  'Recommended Movies' => getString.recommendedMovies,
  'Box Office' => getString.boxOffice,
  'Popular Movies' => getString.popularMovies,
  'Popular Shows' => getString.popularShows,
  'Anticipated Movies' => getString.anticipatedMovies,
  'Anticipated Shows' => getString.anticipatedShows,
  'Trending Shows' => getString.trendingShows,
  'Most Watched This Week' => getString.mostWatchedThisWeek,
  'Weekly Schedule' => getString.weeklySchedule,
  'Most Followed' => getString.mostFollowed,
  'Latest Updates' => getString.latestUpdates,
  'Trending Anime' => getString.trendingAnime,
  'Top Rated Anime' => getString.topRatedAnime,
  'Most Followed Anime' => getString.mostFollowedAnime,
  'Dropped' => getString.dropped,
  _ => title,
};
