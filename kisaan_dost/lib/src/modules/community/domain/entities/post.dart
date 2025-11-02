import 'package:kisaan_dost/src/modules/community/data/models/reaction_model.dart';
import 'package:kisaan_dost/src/modules/community/data/models/reply_model.dart';

class Post {
  final int id;
  final int userId;
  final String title;
  final String description;
  final List<String> images;
  final List<ReplyModel> replies;      // <-- not dynamic
  final List<ReactionModel> reactions; // <-- not dynamic

  Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.images,
    required this.replies,
    required this.reactions,
  });
}
