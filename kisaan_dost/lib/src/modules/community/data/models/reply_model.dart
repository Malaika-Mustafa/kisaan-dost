import '../../domain/entities/reply.dart';

class ReplyModel extends Reply {
  ReplyModel({required int userId, required String content})
      : super(userId: userId, content: content);

  factory ReplyModel.fromJson(Map<String, dynamic> json) {
    return ReplyModel(userId: json['user_id'], content: json['content']);
  }

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'content': content,
      };
}
