import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiRoutes {
  static const String baseUrl = 'https://kisaan-dost-ai.up.railway.app';
  static const String weatherBaseUrl =
      'https://kisaan-dost-weather-api.up.railway.app';

  static const String analyzeCrop = '/api/analyze-crop';
  static const String quickDiagnosis = '/api/quick-diagnosis';
  static const String weatherEndpoint = '/api/weather';
}
