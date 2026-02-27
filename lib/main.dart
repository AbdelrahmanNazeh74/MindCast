import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/podcast_repository_impl.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Hive.initFlutter();
  await Hive.openBox(PodcastRepositoryImpl.bookmarksBox);
  await Hive.openBox(PodcastRepositoryImpl.progressBox);
  
  runApp(
    const ProviderScope(
      child: MindCastApp(),
    ),
  );
}

class MindCastApp extends StatelessWidget {
  const MindCastApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MindCast',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: AppRouter.router,
    );
  }
}
