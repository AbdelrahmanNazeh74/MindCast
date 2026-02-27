import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/podcast_entities.dart';
import 'package:go_router/go_router.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/theme/app_theme.dart';
import '../../providers/podcast_providers.dart';
import '../../widgets/episode_card.dart';
import '../../widgets/category_chip.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    final featured = ref.watch(featuredEpisodesProvider);
    final recent = ref.watch(recentEpisodesProvider);

    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          _buildFeaturedBanner(context, featured),
          _buildCategories(context, categories),
          _buildSectionHeader(l10n.continueListening),
          _buildRecentEpisodes(recent),
          _buildSectionHeader(l10n.recentlyAdded),
          _buildRecentEpisodes(recent),
          const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      title: const Text('MindCast'),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none), 
          onPressed: () => context.push('/notifications'),
        ),
      ],
    );
  }

  Widget _buildFeaturedBanner(BuildContext context, AsyncValue<List<Episode>> episodes) {
    final l10n = AppLocalizations.of(context)!;
    return SliverToBoxAdapter(
      child: episodes.when(
        data: (list) => SizedBox(
          height: 200,
          child: PageView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              final episode = list[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: NetworkImage(episode.thumbnailUrl),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.3), BlendMode.darken),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.accentColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(l10n.featured, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 10)),
                      ),
                      const SizedBox(height: 8),
                      Text(episode.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold), maxLines: 2),
                      Text(episode.teacherName, style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
        error: (e, s) => SizedBox(height: 200, child: Center(child: Text(l10n.errorLoadingFeatured))),
      ),
    );
  }

  Widget _buildCategories(BuildContext context, AsyncValue<List<Category>> categories) {
    final l10n = AppLocalizations.of(context)!;
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(l10n.categories, isSliver: false),
          SizedBox(
            height: 50,
            child: categories.when(
              data: (list) => ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: list.length,
                itemBuilder: (context, index) {
                  return CategoryChip(category: list[index]);
                },
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, s) => Text(l10n.error),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentEpisodes(AsyncValue<List<Episode>> episodes) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 220,
        child: episodes.when(
          data: (list) => ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: list.length,
            itemBuilder: (context, index) {
              return EpisodeCard(episode: list[index]);
            },
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, s) => const Text('Error'),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, {bool isSliver = true}) {
    final padding = const EdgeInsets.all(16.0);
    final text = Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold));
    
    if (isSliver) {
      return SliverPadding(
        padding: padding,
        sliver: SliverToBoxAdapter(child: text),
      );
    }
    return Padding(padding: padding, child: text);
  }
}
