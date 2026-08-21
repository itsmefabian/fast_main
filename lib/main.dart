import 'package:fast_main/config/theme/app_theme.dart';
import 'package:fast_main/infrastructure/datasources/local_videos_ds_impl.dart';
import 'package:fast_main/infrastructure/repositories/video_post_repository_impl.dart';
import 'package:fast_main/presentation/providers/discover.dart';
import 'package:fast_main/presentation/screens/discover/discover_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final VideoPostRepositoryImpl videoPostRepositoryImpl =
        VideoPostRepositoryImpl(videoDs: LocalVideosDSImpl());

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              DiscoverProvider(videoPostRepository: videoPostRepositoryImpl)
                ..loadNextPages(),
        ),
      ],
      child: MaterialApp(
        title: 'Fast Main',
        theme: AppTheme().getTheme(),
        home: DiscoverScreen(),
      ),
    );
  }
}
