import 'package:fast_main/domain/entities/video_post.dart';
import 'package:fast_main/shared/data/local_video_posts.dart';
import 'package:flutter/material.dart';

class DiscoverProvider extends ChangeNotifier {
  bool initialLoading = false;
  List<VideoPost> videoPosts = [];
  final LocalVideoPostsRepository getVideos = LocalVideoPostsRepository();

  Future<void> loadNextPages() async {
    initialLoading = true;
    notifyListeners();

    final videos = await getVideos.getVideos();
    videoPosts.addAll(videos.map((video) => video.toVideoPostEntity()));

    initialLoading = false;
    notifyListeners();
  }
}
