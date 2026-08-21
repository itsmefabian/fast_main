import 'package:fast_main/domain/entities/video_post.dart';

abstract class VideoPostRepository {
  Future<List<VideoPost>> getVideos(int page);
  Future<List<VideoPost>> getFavoriteVideos(String userId);
}
