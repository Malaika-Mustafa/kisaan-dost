import '../../domain/entities/reaction.dart';

class ReactionModel extends Reaction {
  ReactionModel({required int userId, required bool isLike})
      : super(userId: userId, isLike: isLike);

  factory ReactionModel.fromJson(Map<String, dynamic> json) {
    return ReactionModel(userId: json['user_id'], isLike: json['is_like']);
  }

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'is_like': isLike,
      };
}
