import 'package:fast_main/domain/datasources/video_post_ds.dart';
import 'package:fast_main/domain/entities/video_post.dart';
import 'package:fast_main/shared/data/local_video_posts.dart';

class LocalVideosDSImpl implements VideoPostDs {
  @override
  Future<List<VideoPost>> getFavoriteVideos(String userId) {
    throw UnimplementedError();
  }

  @override
  Future<List<VideoPost>> getVideos(int page) async {
    final LocalVideoPostsRepository getVideos = LocalVideoPostsRepository();
    List<VideoPost> videoPosts = [];

    final videos = await getVideos.getVideos();
    videoPosts.addAll(videos.map((video) => video.toVideoPostEntity()));

    return videoPosts;
  }
}
