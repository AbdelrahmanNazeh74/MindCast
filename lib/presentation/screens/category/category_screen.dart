import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/podcast_providers.dart';
import '../../widgets/episode_card.dart';

class CategoryScreen extends ConsumerWidget {
  final String categoryId;
  final String name;
  const CategoryScreen({super.key, required this.categoryId, required this.name});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final episodes = ref.watch(categoryEpisodesProvider(categoryId));

    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: episodes.when(
        data: (list) => GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
          ),
          itemCount: list.length,
          itemBuilder: (context, index) {
            return EpisodeCard(episode: list[index]);
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
