import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:kisaan_dost/src/modules/community/data/dtos/community_remote_data_source.dart';
import 'package:kisaan_dost/src/modules/community/data/dtos/community_websocket.dart'
    show CommunityWebSocket;
import 'package:kisaan_dost/src/modules/community/data/models/reaction_model.dart';
import 'package:kisaan_dost/src/modules/community/data/repositories/community_repository_impl.dart';
import 'package:kisaan_dost/src/modules/community/domain/entities/reaction.dart';
import 'package:kisaan_dost/src/modules/community/domain/repositories/community_repository.dart';
import '../../domain/entities/post.dart';
import '../../domain/usecases/get_posts_usecase.dart';
import '../../domain/usecases/create_post_usecase.dart';
import '../../domain/usecases/reply_post_usecase.dart';
import '../../domain/usecases/react_post_usecase.dart';

// ------------------ Controller ------------------
class CommunityController with ChangeNotifier {
  final GetPostsUseCase getPostsUseCase;
  final CreatePostUseCase createPostUseCase;
  final ReplyPostUseCase replyPostUseCase;
  final ReactPostUseCase reactPostUseCase;
  final CommunityWebSocket webSocket;

  List<Post> posts = [];
  bool loading = false;
  String? error;

  CommunityController({
    required this.getPostsUseCase,
    required this.createPostUseCase,
    required this.replyPostUseCase,
    required this.reactPostUseCase,
    required this.webSocket,
  }) {
    fetchPosts();
    _listenWebSocket();
  }
  Future<void> fetchPosts() async {
    loading = true;
    notifyListeners();
    try {
      posts = await getPostsUseCase();
    } catch (e) {
      debugPrint('Error fetching posts: $e'); // only log
    }
    loading = false;
    notifyListeners();
  }

  Future<void> addPost(
    int userId,
    String title,
    String description,
    List<String> images,
  ) async {
    try {
      await createPostUseCase(userId, title, description, images);
      await fetchPosts(); // Refresh posts silently
    } catch (e) {
      debugPrint('Error creating post: $e'); // Only log, no UI prompt
    }
  }

  Future<void> addReply(int postId, int userId, String content) async {
    try {
      await replyPostUseCase(postId, userId, content);
      await fetchPosts();
    } catch (e) {
      debugPrint('Error replying post: $e');
    }
  }

  Future<void> reactPost(int postId, int currentUserId, bool isLike) async {
  try {
    // 1️⃣ Update local post immediately
    final postIndex = posts.indexWhere((p) => p.id == postId);
    if (postIndex == -1) return;

    final post = posts[postIndex];

    // Remove previous reaction by this user
    post.reactions.removeWhere((r) => r.userId == currentUserId);

    // Add new reaction
    post.reactions.add(ReactionModel(userId: currentUserId, isLike: isLike));

    notifyListeners(); // UI updates instantly

    // 2️⃣ Call API to save reaction
    await reactPostUseCase(postId, currentUserId, isLike);

  } catch (e) {
    debugPrint('Error reacting to post: $e');
    // Optional: revert to backend state if API fails
    await fetchPosts();
  }
}

void _listenWebSocket() {
  webSocket.listenUpdates((data) {
    // When a new reaction comes from another user, refresh posts
    fetchPosts();
  });
}

}

// ------------------ Provider ------------------
final communityControllerProvider = ChangeNotifierProvider<CommunityController>(
  (ref) {
    final getPostsUseCase = ref.read(getPostsUseCaseProvider);
    final createPostUseCase = ref.read(createPostUseCaseProvider);
    final replyPostUseCase = ref.read(replyPostUseCaseProvider);
    final reactPostUseCase = ref.read(reactPostUseCaseProvider);
    final webSocket = CommunityWebSocket();

    return CommunityController(
      getPostsUseCase: getPostsUseCase,
      createPostUseCase: createPostUseCase,
      replyPostUseCase: replyPostUseCase,
      reactPostUseCase: reactPostUseCase,
      webSocket: webSocket,
    );
  },
);

// ------------------ Dummy UseCase Providers ------------------
// Provider for CommunityRemoteDataSource
final communityRemoteDataSourceProvider = Provider<CommunityRemoteDataSource>((
  ref,
) {
  return CommunityRemoteDataSource();
});
final communityRepositoryProvider = Provider<CommunityRepository>((ref) {
  final remote = ref.read(communityRemoteDataSourceProvider);
  return CommunityRepositoryImpl(remoteDataSource: remote);
});

final getPostsUseCaseProvider = Provider<GetPostsUseCase>((ref) {
  final repo = ref.read(communityRepositoryProvider);
  return GetPostsUseCase(repo);
});

final createPostUseCaseProvider = Provider<CreatePostUseCase>((ref) {
  final repo = ref.read(communityRepositoryProvider);
  return CreatePostUseCase(repo);
});

final replyPostUseCaseProvider = Provider<ReplyPostUseCase>((ref) {
  final repo = ref.read(communityRepositoryProvider);
  return ReplyPostUseCase(repo);
});

final reactPostUseCaseProvider = Provider<ReactPostUseCase>((ref) {
  final repo = ref.read(communityRepositoryProvider);
  return ReactPostUseCase(repo);
});
