import '../../domain/entities/crop_analysis_entity.dart';

class CropAnalysisModel extends CropAnalysisEntity {
  const CropAnalysisModel({
    required bool success,
    String? answer,
    String? error,
  }) : super(success: success, answer: answer, error: error);

  factory CropAnalysisModel.fromJson(Map<String, dynamic> json) {
    return CropAnalysisModel(
      success: json['success'] ?? false,
      answer: json['answer'],
      error: json['error'],
    );
  }
}
