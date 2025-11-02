import '../entities/post.dart';


abstract class CommunityRepository {
  Future<List<Post>> getPosts();
  Future<void> createPost(int userId, String title, String description, List<String> imagePaths);
  Future<void> replyPost(int postId, int userId, String content);
  Future<void> reactPost(int postId, int userId, bool isLike);
}
