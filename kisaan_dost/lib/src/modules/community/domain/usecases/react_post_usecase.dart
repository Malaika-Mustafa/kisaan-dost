import '../repositories/community_repository.dart';

class ReactPostUseCase {
  final CommunityRepository repository;

  ReactPostUseCase(this.repository);

  Future<void> call(int postId, int userId, bool isLike) async {
    await repository.reactPost(postId, userId, isLike);
  }
}
