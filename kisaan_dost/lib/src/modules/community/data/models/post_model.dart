import '../../domain/entities/post.dart';
import 'reply_model.dart';
import 'reaction_model.dart';

class PostModel extends Post {
  PostModel({
    required int id,
    required int userId,
    required String title,
    required String description,
    required List<String> images,
    required List<ReplyModel> replies,
    required List<ReactionModel> reactions,
  }) : super(
          id: id,
          userId: userId,
          title: title,
          description: description,
          images: images,
          replies: replies,
          reactions: reactions,
        );

  factory PostModel.fromJson(Map<String, dynamic> json) {
  return PostModel(
    id: json['id'] ?? 0,
    userId: json['user_id'] ?? 0,
    title: json['title'] ?? '',
    description: json['description'] ?? '',
    images: (json['images'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
    replies: (json['replies'] as List<dynamic>?)
            ?.map((r) => ReplyModel.fromJson(r))
            .toList() ?? [],
    reactions: (json['reactions'] as List<dynamic>?)
            ?.map((r) => ReactionModel.fromJson(r))
            .toList() ?? [],
  );
}


Map<String, dynamic> toJson() => {
  'id': id,
  'user_id': userId,
  'title': title,
  'description': description,
  'images': images,
  'replies': replies.map((r) => r.toJson()).whereType<Map<String, dynamic>>().toList(),
  'reactions': reactions.map((r) => r.toJson()).whereType<Map<String, dynamic>>().toList(),
};



}
