import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:kisaan_dost/src/core/services/network_service/routes/api_routes.dart';
import '../models/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<WeatherModel> fetchWeather(String city);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final http.Client client;
  WeatherRemoteDataSourceImpl(this.client);

  @override
  Future<WeatherModel> fetchWeather(String city) async {
    final uri = Uri.parse(
      '${ApiRoutes.weatherBaseUrl}${ApiRoutes.weatherEndpoint}?city=$city',
    );
    final response = await client.get(uri);

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch weather: ${response.statusCode}');
    }
  }
}
