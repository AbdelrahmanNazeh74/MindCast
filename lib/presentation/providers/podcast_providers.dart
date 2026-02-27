import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/podcast_repository_impl.dart';
import '../../data/sources/mock_data_source.dart';
import '../../domain/entities/podcast_entities.dart';
import '../../domain/repositories/podcast_repository.dart';

final podcastRepositoryProvider = Provider<PodcastRepository>((ref) {
  return PodcastRepositoryImpl(mockDataSource: MockDataSource());
});

final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  return ref.watch(podcastRepositoryProvider).getCategories();
});

final teachersProvider = FutureProvider<List<Teacher>>((ref) async {
  return ref.watch(podcastRepositoryProvider).getTeachers();
});

final featuredEpisodesProvider = FutureProvider<List<Episode>>((ref) async {
  return ref.watch(podcastRepositoryProvider).getFeaturedEpisodes();
});

final recentEpisodesProvider = FutureProvider<List<Episode>>((ref) async {
  return ref.watch(podcastRepositoryProvider).getEpisodes();
});

final bookmarkedEpisodesProvider = FutureProvider<List<Episode>>((ref) async {
  return ref.watch(podcastRepositoryProvider).getBookmarkedEpisodes();
});

final searchEpisodesProvider = FutureProvider.family<List<Episode>, String>((ref, query) async {
  return ref.watch(podcastRepositoryProvider).getEpisodes(query: query);
});

final categoryEpisodesProvider = FutureProvider.family<List<Episode>, String>((ref, categoryId) async {
  return ref.watch(podcastRepositoryProvider).getEpisodes(categoryId: categoryId);
});

final teacherEpisodesProvider = FutureProvider.family<List<Episode>, String>((ref, teacherId) async {
  return ref.watch(podcastRepositoryProvider).getEpisodes(teacherId: teacherId);
});

final episodeDetailProvider = FutureProvider.family<Episode, String>((ref, episodeId) async {
  return ref.watch(podcastRepositoryProvider).getEpisodeById(episodeId);
});
