import 'package:hive_flutter/hive_flutter.dart';
import '../../core/config/api_config.dart';
import '../../domain/entities/podcast_entities.dart';
import '../../domain/repositories/podcast_repository.dart';
import '../models/podcast_models.dart';
import '../sources/mock_data_source.dart';

class PodcastRepositoryImpl implements PodcastRepository {
  final MockDataSource mockDataSource;
  // final RemoteDataSource remoteDataSource; // To be implemented when ready
  
  static const String bookmarksBox = 'bookmarks_box';
  static const String progressBox = 'progress_box';

  PodcastRepositoryImpl({required this.mockDataSource});

  @override
  Future<List<Category>> getCategories() async {
    if (ApiConfig.useMockData) {
      final data = await mockDataSource.getCategories();
      return data.map((e) => CategoryModel.fromJson(e)).toList();
    }
    // TODO: Remote implementation
    return [];
  }

  @override
  Future<List<Teacher>> getTeachers() async {
    if (ApiConfig.useMockData) {
      final data = await mockDataSource.getTeachers();
      return data.map((e) => TeacherModel.fromJson(e)).toList();
    }
    return [];
  }

  @override
  Future<List<Episode>> getEpisodes({String? categoryId, String? teacherId, MediaType? type, String? query}) async {
    if (ApiConfig.useMockData) {
      final data = await mockDataSource.getEpisodes();
      var episodes = data.map((e) => EpisodeModel.fromJson(e)).toList();
      
      if (categoryId != null) {
        episodes = episodes.where((e) => e.categoryId == categoryId).toList();
      }
      if (teacherId != null) {
        episodes = episodes.where((e) => e.teacherId == teacherId).toList();
      }
      if (query != null && query.isNotEmpty) {
        episodes = episodes.where((e) => e.title.toLowerCase().contains(query.toLowerCase())).toList();
      }
      
      // Inject bookmarks and progress
      return _enrichEpisodes(episodes);
    }
    return [];
  }

  @override
  Future<Episode> getEpisodeById(String id) async {
    final episodes = await getEpisodes();
    return episodes.firstWhere((e) => e.id == id);
  }

  @override
  Future<List<Series>> getSeries() async {
    // Mock implementation for now
    return [];
  }

  @override
  Future<List<Episode>> getSeriesEpisodes(String seriesId) async {
    // Mock implementation for now
    return [];
  }

  @override
  Future<List<Episode>> getFeaturedEpisodes() async {
    if (ApiConfig.useMockData) {
      final data = await mockDataSource.getFeatured();
      final episodes = data.map((e) => EpisodeModel.fromJson(e)).toList();
      return _enrichEpisodes(episodes);
    }
    return [];
  }

  @override
  Future<List<Episode>> getBookmarkedEpisodes() async {
    final episodes = await getEpisodes();
    final box = Hive.box(bookmarksBox);
    final bookmarkedIds = box.keys.toSet();
    return episodes.where((e) => bookmarkedIds.contains(e.id)).toList();
  }

  @override
  Future<void> toggleBookmark(String episodeId) async {
    final box = Hive.box(bookmarksBox);
    if (box.containsKey(episodeId)) {
      await box.delete(episodeId);
    } else {
      await box.put(episodeId, true);
    }
  }

  @override
  Future<void> updateProgress(String episodeId, double progress) async {
    final box = Hive.box(progressBox);
    await box.put(episodeId, progress);
  }

  Future<List<Episode>> _enrichEpisodes(List<EpisodeModel> items) async {
    final boxBookmark = Hive.box(bookmarksBox);
    final boxProgress = Hive.box(progressBox);
    
    return items.map((item) {
      return Episode(
        id: item.id,
        title: item.title,
        description: item.description,
        teacherId: item.teacherId,
        teacherName: item.teacherName,
        categoryId: item.categoryId,
        audioUrl: item.audioUrl,
        videoUrl: item.videoUrl,
        thumbnailUrl: item.thumbnailUrl,
        duration: item.duration,
        publishedAt: item.publishedAt,
        isBookmarked: boxBookmark.containsKey(item.id),
        progress: boxProgress.get(item.id, defaultValue: 0.0),
      );
    }).toList();
  }
}
