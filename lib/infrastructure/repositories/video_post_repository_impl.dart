import 'package:fast_main/domain/datasources/video_post_ds.dart';
import 'package:fast_main/domain/entities/video_post.dart';
import 'package:fast_main/domain/repositories/video_post_repository.dart';

class VideoPostRepositoryImpl implements VideoPostRepository {
  final VideoPostDs videoDs;

  VideoPostRepositoryImpl({required this.videoDs});

  @override
  Future<List<VideoPost>> getFavoriteVideos(String userId) {
    throw UnimplementedError();
  }

  @override
  Future<List<VideoPost>> getVideos(int page) {
    return videoDs.getVideos(page);
  }
}
