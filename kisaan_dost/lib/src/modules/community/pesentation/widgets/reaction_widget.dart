import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kisaan_dost/src/modules/community/domain/entities/post.dart';
import 'package:kisaan_dost/src/modules/community/domain/entities/reaction.dart';

class ReactionWidget extends StatelessWidget {
  final Post post;
  final int currentUserId;
  final VoidCallback onLike;
  final VoidCallback onDislike;

  const ReactionWidget({
    Key? key,
    required this.post,
    required this.currentUserId,
    required this.onLike,
    required this.onDislike,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Find current user's reaction safely
    final currentUserReaction =
        post.reactions.where((r) => r.userId == currentUserId).isNotEmpty
        ? post.reactions.firstWhere((r) => r.userId == currentUserId)
        : null;

    final likesCount = post.reactions.where((r) => r.isLike).length;
    final dislikesCount = post.reactions.where((r) => !r.isLike).length;

    return Row(
      children: [
        IconButton(
          icon: Icon(
            FontAwesomeIcons.thumbsUp,
            color: currentUserReaction?.isLike == true
                ? Colors.green
                : Colors.grey,
          ),
          onPressed: onLike,
        ),
        Text('$likesCount'),
        const SizedBox(width: 16),
        IconButton(
          icon: Icon(
            FontAwesomeIcons.thumbsDown,
            color: currentUserReaction?.isLike == false
                ? Colors.red
                : Colors.grey,
          ),
          onPressed: onDislike,
        ),
        Text('$dislikesCount'),
      ],
    );
  }
}
