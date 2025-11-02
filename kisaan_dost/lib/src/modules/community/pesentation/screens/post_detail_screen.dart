import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/post.dart';
import '../controllers/community_controller.dart';
import '../widgets/reaction_widget.dart';
import '../widgets/reply_card.dart';

class PostDetailScreen extends ConsumerWidget {
  final Post post;
  final int currentUserId;

  const PostDetailScreen({
    super.key,
    required this.post,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(communityControllerProvider);

    final currentPost = controller.posts.firstWhere(
      (p) => p.id == post.id,
      orElse: () => post,
    );

    final replyController = TextEditingController();
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.green.shade700,
        elevation: 0.5,
        centerTitle: true,
        title: Text(
          'کمیونٹی پوسٹ',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- Image Header ---
                    if (currentPost.images.isNotEmpty)
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(16),
                          bottomRight: Radius.circular(16),
                        ),
                        child: Image.network(
                          currentPost.images.first,
                          width: double.infinity,
                          height: size.height * 0.3,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Image.asset(
                            'assets/images/placeholder.png',
                            width: double.infinity,
                            height: size.height * 0.3,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // --- User Info Row ---
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 18,
                                backgroundColor: Color(0xFFEAF1FF),
                                child: Icon(
                                  FontAwesomeIcons.user,
                                  color: Colors.green,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'نامعلوم صارف',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      '${'پاکستان'} • ${'ابھی'}',
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // --- Post Title & Description ---
                          Text(
                            currentPost.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            currentPost.description,
                            style: TextStyle(
                              fontSize: 15,
                              height: 1.6,
                              color: Colors.grey[800],
                            ),
                          ),
                          const SizedBox(height: 12),

                          // --- Translate Text ---
                          const Divider(),

                          // --- Reaction Row ---
                          ReactionWidget(
                            post: currentPost,
                            onLike: () => controller.reactPost(
                              currentPost.id,
                              currentUserId,
                              true,
                            ),
                            onDislike: () => controller.reactPost(
                              currentPost.id,
                              currentUserId,
                              false,
                            ),
                            currentUserId: currentUserId,
                          ),
                          const Divider(),

                          // --- Replies Section ---
                          Text(
                            'کمیونٹی کے جوابات',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),

                          if (currentPost.replies.isEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: Center(
                                child: Text(
                                  'ابھی تک کوئی جواب نہیں آیا۔ پہلا جواب دیں!',
                                  style: TextStyle(color: Colors.grey[600]),
                                ),
                              ),
                            )
                          else
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: currentPost.replies.length,
                              itemBuilder: (_, index) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6.0,
                                ),
                                child: ReplyCard(
                                  reply: currentPost.replies[index],
                                ),
                              ),
                            ),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // --- Reply Input Field (Fixed Bottom Bar) ---
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey.shade300)),
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: replyController,
                        decoration: InputDecoration(
                          hintText: 'اپنا جواب لکھیں...',
                          hintStyle: const TextStyle(
                            color: Colors.grey,
                            fontSize: 15,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        textDirection: TextDirection.rtl,
                        keyboardType: TextInputType.multiline,
                        textCapitalization: TextCapitalization.none,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) {
                          final content = replyController.text.trim();
                          if (content.isEmpty) return;
                          controller.addReply(
                            currentPost.id,
                            currentUserId,
                            content,
                          );
                          replyController.clear();
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () {
                        final content = replyController.text.trim();
                        if (content.isEmpty) return;
                        controller.addReply(
                          currentPost.id,
                          currentUserId,
                          content,
                        );
                        replyController.clear();
                      },
                      borderRadius: BorderRadius.circular(50),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: const BoxDecoration(
                          color: AppColors.secondaryGreen,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.send,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
