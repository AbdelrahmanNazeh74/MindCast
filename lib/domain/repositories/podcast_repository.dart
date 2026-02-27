import '../entities/podcast_entities.dart';

abstract class PodcastRepository {
  Future<List<Category>> getCategories();
  Future<List<Teacher>> getTeachers();
  Future<List<Episode>> getEpisodes({String? categoryId, String? teacherId, MediaType? type, String? query});
  Future<Episode> getEpisodeById(String id);
  Future<List<Series>> getSeries();
  Future<List<Episode>> getSeriesEpisodes(String seriesId);
  Future<List<Episode>> getFeaturedEpisodes();
  Future<List<Episode>> getBookmarkedEpisodes();
  Future<void> toggleBookmark(String episodeId);
  Future<void> updateProgress(String episodeId, double progress);
}
