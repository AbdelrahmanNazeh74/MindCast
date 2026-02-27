import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/podcast_providers.dart';
import '../../../l10n/app_localizations.dart';

class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarked = ref.watch(bookmarkedEpisodesProvider);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.myLibrary)),
      body: bookmarked.when(
        data: (list) => list.isEmpty
            ? Center(child: Text(l10n.libraryEmpty))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final episode = list[index];
                  return ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(episode.thumbnailUrl, width: 60, height: 60, fit: BoxFit.cover),
                    ),
                    title: Text(episode.title),
                    subtitle: Text(episode.teacherName),
                    onTap: () => context.push('/episode/${episode.id}'),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text(l10n.errorPrefix(e.toString()))),
      ),
    );
  }
}
