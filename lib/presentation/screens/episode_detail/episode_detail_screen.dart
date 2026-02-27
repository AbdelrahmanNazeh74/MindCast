import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/podcast_providers.dart';
import '../../../core/theme/app_theme.dart';
import 'package:go_router/go_router.dart';

class EpisodeDetailScreen extends ConsumerWidget {
  final String episodeId;
  const EpisodeDetailScreen({super.key, required this.episodeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final episodeAsync = ref.watch(episodeDetailProvider(episodeId));

    return Scaffold(
      body: episodeAsync.when(
        data: (episode) => CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 300,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Image.network(episode.thumbnailUrl, fit: BoxFit.cover),
              ),
              actions: [
                IconButton(
                  icon: Icon(episode.isBookmarked ? Icons.bookmark : Icons.bookmark_border),
                  onPressed: () {
                    ref.read(podcastRepositoryProvider).toggleBookmark(episode.id);
                    ref.invalidate(bookmarkedEpisodesProvider);
                    ref.invalidate(episodeDetailProvider(episodeId));
                  },
                ),
              ],
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(episode.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(episode.teacherName, style: TextStyle(color: AppTheme.accentColor, fontSize: 18, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => context.push('/player/${episode.id}?type=audio'),
                            icon: const Icon(Icons.headphones),
                            label: const Text('LISTEN AUDIO'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => context.push('/player/${episode.id}?type=video'),
                            icon: const Icon(Icons.play_circle_outline),
                            label: const Text('WATCH VIDEO'),
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: AppTheme.primaryColor),
                              foregroundColor: AppTheme.primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Text('Description', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(episode.description, style: const TextStyle(color: Colors.white70, height: 1.5)),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
