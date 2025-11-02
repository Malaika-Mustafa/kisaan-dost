import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'package:kisaan_dost/src/modules/crop_analysis/data/dtos/crop_remote_datasource.dart';
import 'package:kisaan_dost/src/modules/crop_analysis/data/repositories/crop_repo_impl.dart';
import '../../domain/entities/crop_analysis_entity.dart';
import '../../domain/usecases/analyze_crop_usecase.dart';

// Dependencies
final httpClientProvider = Provider((ref) => http.Client());
final remoteDataSourceProvider = Provider(
  (ref) => CropRemoteDataSourceImpl(ref.read(httpClientProvider)),
);
final repositoryProvider = Provider(
  (ref) => CropRepositoryImpl(ref.read(remoteDataSourceProvider)),
);
final analyzeCropUseCaseProvider = Provider(
  (ref) => AnalyzeCropUseCase(ref.read(repositoryProvider)),
);

// StateNotifier for UI state
class CropAnalysisNotifier
    extends StateNotifier<AsyncValue<CropAnalysisEntity?>> {
  final AnalyzeCropUseCase useCase;

  CropAnalysisNotifier(this.useCase) : super(const AsyncValue.data(null));

  Future<void> analyzeCrop(File image, String question) async {
    state = const AsyncValue.loading();
    try {
      final result = await useCase(image, question);
      state = AsyncValue.data(result);
    } catch (e, st) {
      print('❌ analyzeCrop() failed: $e');
      state = AsyncValue.error(e, st);
    }
  }
}

final cropAnalysisProvider =
    StateNotifierProvider<
      CropAnalysisNotifier,
      AsyncValue<CropAnalysisEntity?>
    >((ref) => CropAnalysisNotifier(ref.read(analyzeCropUseCaseProvider)));
