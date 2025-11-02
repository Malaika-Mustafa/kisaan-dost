import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:kisaan_dost/src/core/services/network_service/routes/api_routes.dart';

import '../models/post_model.dart';

class CommunityRemoteDataSource {
  final String communityBaseUrl = ApiRoutes.communityBaseUrl;
  Future<List<PostModel>> getPosts() async {
    try {
      final url = Uri.parse(
        '${ApiRoutes.communityBaseUrl}${ApiRoutes.getPosts}',
      );
      final response = await http.get(url);

      debugPrint('Status code: ${response.statusCode}');
      debugPrint('Raw response: ${utf8.decode(response.bodyBytes)}');

      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));

        if (decoded is List) {
          return decoded.map<PostModel>((json) {
            // 1️⃣ Convert relative paths to full URLs
            if (json['images'] != null) {
              json['images'] = (json['images'] as List<dynamic>)
                  .map((img) => '${ApiRoutes.communityBaseUrl}/$img')
                  .toList();
            }

            // 2️⃣ Ensure replies & reactions are not null
            json['replies'] ??= [];
            json['reactions'] ??= [];

            // 3️⃣ Return PostModel
            return PostModel.fromJson(json);
          }).toList();
        } else {
          debugPrint('Unexpected response format: $decoded');
          return [];
        }
      } else {
        debugPrint('Failed to fetch posts: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      debugPrint('Error fetching posts: $e');
      return [];
    }
  }

  /// Create a new post with optional images
  Future<void> createPost({
    required int userId,
    required String title,
    required String description,
    List<File>? images,
  }) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('$communityBaseUrl/posts/'),
    );

    request.fields['user_id'] = userId.toString();
    request.fields['title'] = title;
    request.fields['description'] = description;

    if (images != null) {
      for (var img in images) {
        request.files.add(
          await http.MultipartFile.fromPath('images', img.path),
        );
      }
    }

    final response = await request.send();
    if (response.statusCode != 200) {
      throw Exception('Failed to create post');
    }
  }

  /// Reply to a post
  Future<void> replyPost({
    required int postId,
    required int userId,
    required String content,
  }) async {
    final response = await http.post(
      Uri.parse('$communityBaseUrl/posts/$postId/reply'),
      body: {'user_id': userId.toString(), 'content': content},
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to reply');
    }
  }
Future<void> reactPost({
  required int postId,
  required int userId,
  required bool isLike,
}) async {
  final url = Uri.parse('$communityBaseUrl/posts/$postId/react');

  // Send form data (x-www-form-urlencoded)
  final response = await http.post(
    url,
    headers: {
      'Content-Type': 'application/x-www-form-urlencoded',
    },
    body: {
      'user_id': userId.toString(),
      'is_like': isLike.toString(),
    },
  );

  debugPrint('React API status: ${response.statusCode}');
  debugPrint('React API body: ${response.body}');

  if (response.statusCode != 200) {
    throw Exception('Failed to react');
  } else {
    debugPrint('React API succeeded!');
  }
}

}
