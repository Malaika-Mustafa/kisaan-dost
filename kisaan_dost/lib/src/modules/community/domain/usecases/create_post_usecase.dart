import '../repositories/community_repository.dart';

class CreatePostUseCase {
  final CommunityRepository repository;
  CreatePostUseCase(this.repository);

  Future<void> call(int userId, String title, String description, List<String> imagePaths) async {
    await repository.createPost(userId, title, description, imagePaths);
  }
}
