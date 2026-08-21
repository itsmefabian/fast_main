import 'package:fast_main/domain/entities/video_post.dart';
import 'package:fast_main/domain/repositories/video_post_repository.dart';
import 'package:fast_main/shared/data/local_video_posts.dart';
import 'package:flutter/material.dart';

class DiscoverProvider extends ChangeNotifier {
  bool initialLoading = false;
  List<VideoPost> videoPosts = [];
  final LocalVideoPostsRepository getVideos = LocalVideoPostsRepository();

  final VideoPostRepository videoPostRepository;
  DiscoverProvider({required this.videoPostRepository});

  Future<void> loadNextPages() async {
    initialLoading = true;
    notifyListeners();

    final videos = await videoPostRepository.getVideos(1);
    videoPosts.addAll(videos);

    initialLoading = false;
    notifyListeners();
  }
}
