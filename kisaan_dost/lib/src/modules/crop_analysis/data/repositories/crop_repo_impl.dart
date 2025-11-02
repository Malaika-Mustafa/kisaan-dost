import 'dart:io';
import 'package:kisaan_dost/src/modules/crop_analysis/data/dtos/crop_remote_datasource.dart';

import '../../domain/entities/crop_analysis_entity.dart';
import '../../domain/repositories/crop_repository.dart';

class CropRepositoryImpl implements CropRepository {
  final CropRemoteDataSource remoteDataSource;
  CropRepositoryImpl(this.remoteDataSource);

  @override
  Future<CropAnalysisEntity> analyzeCrop(File image, String question) {
    return remoteDataSource.analyzeCrop(image, question);
  }

  @override
  Future<CropAnalysisEntity> quickDiagnosis(File image) {
    return remoteDataSource.quickDiagnosis(image);
  }
}
