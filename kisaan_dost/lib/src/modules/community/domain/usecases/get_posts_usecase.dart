import '../repositories/community_repository.dart';
import '../entities/post.dart';

class GetPostsUseCase {
  final CommunityRepository repository;
  GetPostsUseCase(this.repository);

  Future<List<Post>> call() async {
    return repository.getPosts();
  }
}
