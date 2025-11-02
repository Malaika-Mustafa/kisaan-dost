import 'package:flutter/material.dart';
import 'package:kisaan_dost/src/modules/community/domain/entities/post.dart';
import 'package:kisaan_dost/src/modules/community/pesentation/screens/post_detail_screen.dart';

class PostCard extends StatelessWidget {
  final Post post;
  final int currentUserId; // Add this to pass the logged-in user ID

  const PostCard({
    Key? key,
    required this.post,
    required this.currentUserId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        title: Text(post.title),
        subtitle: Text(post.description),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PostDetailScreen(
              post: post,
              currentUserId: currentUserId, // Pass it here
            ),
          ),
        ),
      ),
    );
  }
}
