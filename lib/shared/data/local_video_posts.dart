import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:fast_main/infrastructure/models/pexels_video.dart';
import 'package:flutter/services.dart';

class LocalVideoPostsRepository {
  final Dio _dio = Dio();

  Future<List<PexelsVideo>> getVideos() async {
    final apiKey = await _getApiKey();

    final response = await _dio.get(
      'https://api.pexels.com/videos/search',
      queryParameters: {'query': 'dogs', 'per_page': 10},
      options: Options(headers: {'Authorization': apiKey}),
    );

    final videos = response.data['videos'] as List<dynamic>;

    return videos
        .map((video) => PexelsVideo.fromJson(video as Map<String, dynamic>))
        .toList();
  }

  Future<String> _getApiKey() async {
    final jsonString = await rootBundle.loadString('assets/key.json');

    final config = jsonDecode(jsonString);

    return config['API_KEY'];
  }
}
