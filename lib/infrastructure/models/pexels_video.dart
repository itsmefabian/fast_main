import 'dart:math';

import 'package:fast_main/domain/entities/video_post.dart';

class PexelsVideo {
  final String name;
  final String url;
  final int likes;
  final int views;

  PexelsVideo({
    required this.name,
    required this.url,
    this.likes = 0,
    this.views = 0,
  });

  factory PexelsVideo.fromJson(Map<String, dynamic> json) {
    final videoFiles = json['video_files'] as List<dynamic>? ?? [];

    final videoFile = videoFiles.firstWhere(
      (file) => file['width'] == 1080 && file['height'] == 1920,
      orElse: () => videoFiles.isNotEmpty ? videoFiles.first : null,
    );

    return PexelsVideo(
      name: json['user']?['name'] ?? '',
      url: videoFile?['link'] ?? '',
      likes: (Random().nextInt(10000) + 1) * 10,
      views: (Random().nextInt(10000) + 1) * 10,
    );
  }

  VideoPost toVideoPostEntity() {
    return VideoPost(caption: name, videoUrl: url, likes: likes, views: views);
  }
}
