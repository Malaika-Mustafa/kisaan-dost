import 'dart:io';
import '../entities/crop_analysis_entity.dart';
import '../repositories/crop_repository.dart';

class AnalyzeCropUseCase {
  final CropRepository repository;
  AnalyzeCropUseCase(this.repository);

  Future<CropAnalysisEntity> call(File image, String question) {
    return repository.analyzeCrop(image, question);
  }
}
