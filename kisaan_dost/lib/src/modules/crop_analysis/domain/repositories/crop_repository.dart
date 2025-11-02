import 'dart:io';
import '../entities/crop_analysis_entity.dart';

abstract class CropRepository {
  Future<CropAnalysisEntity> analyzeCrop(File image, String question);
  Future<CropAnalysisEntity> quickDiagnosis(File image);
}
