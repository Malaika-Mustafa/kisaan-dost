import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:kisaan_dost/src/core/services/network_service/routes/api_routes.dart';
import '../models/crop_analysis_model.dart';

abstract class CropRemoteDataSource {
  Future<CropAnalysisModel> analyzeCrop(File image, String question);
  Future<CropAnalysisModel> quickDiagnosis(File image);
}

class CropRemoteDataSourceImpl implements CropRemoteDataSource {
  final http.Client client;

  CropRemoteDataSourceImpl(this.client);

  @override
  Future<CropAnalysisModel> analyzeCrop(File image, String question) async {
    final uri = Uri.parse('${ApiRoutes.baseUrl}${ApiRoutes.analyzeCrop}');
    final request = http.MultipartRequest('POST', uri)
      ..fields['question'] = question
      ..fields['language'] = 'auto'
      ..files.add(await http.MultipartFile.fromPath('image', image.path));

    final response = await http.Response.fromStream(await request.send());
    if (response.statusCode == 200) {
      return CropAnalysisModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to analyze crop: ${response.statusCode}');
    }
  }

  @override
  Future<CropAnalysisModel> quickDiagnosis(File image) async {
    final uri = Uri.parse('${ApiRoutes.baseUrl}${ApiRoutes.quickDiagnosis}');
    final request = http.MultipartRequest('POST', uri)
      ..files.add(await http.MultipartFile.fromPath('image', image.path));

    final response = await http.Response.fromStream(await request.send());
    if (response.statusCode == 200) {
      return CropAnalysisModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed quick diagnosis: ${response.statusCode}');
    }
  }
}
