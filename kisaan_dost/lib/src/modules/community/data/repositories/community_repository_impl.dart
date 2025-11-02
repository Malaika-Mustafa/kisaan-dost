import 'dart:io';
import 'package:kisaan_dost/src/modules/community/data/dtos/community_remote_data_source.dart';
import '../../domain/entities/post.dart';
import '../../domain/repositories/community_repository.dart';

class CommunityRepositoryImpl implements CommunityRepository {
  final CommunityRemoteDataSource remoteDataSource;

  CommunityRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Post>> getPosts() async {
    try {
      final postModels = await remoteDataSource.getPosts();

      // Convert PostModel to Post entity
      return postModels.map((p) {
        return Post(
          id: p.id,
          userId: p.userId,
          title: p.title,
          description: p.description,
          images: p.images,
          replies: p.replies,
          reactions: p.reactions,
        );
      }).toList();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> createPost(
    int userId,
    String title,
    String description,
    List<String>? imagePaths,
  ) async {
    try {
      List<File>? images;
      if (imagePaths != null) {
        images = imagePaths.map((path) => File(path)).toList();
      }
      await remoteDataSource.createPost(
        userId: userId,
        title: title,
        description: description,
        images: images,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> replyPost(
    int postId,
    int userId,
    String content,
  ) async {
    try {
      await remoteDataSource.replyPost(
        postId: postId,
        userId: userId,
        content: content,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> reactPost(
    int postId,
    int userId,
    bool isLike,
  ) async {
    try {
      await remoteDataSource.reactPost(
        postId: postId,
        userId: userId,
        isLike: isLike,
      );
    } catch (e) {
      rethrow;
    }
  }
}
