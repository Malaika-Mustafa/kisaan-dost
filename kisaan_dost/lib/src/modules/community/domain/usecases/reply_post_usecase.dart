import '../repositories/community_repository.dart';

class ReplyPostUseCase {
  final CommunityRepository repository;

  ReplyPostUseCase(this.repository);

  Future<void> call(int postId, int userId, String content) async {
    await repository.replyPost(postId, userId, content);
  }
}
