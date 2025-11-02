import '../../domain/entities/weather_entity.dart';

class WeatherModel extends WeatherEntity {
  const WeatherModel({
    required super.location,
    required super.temperature,
    required super.condition,
    required super.humidity,
    required super.windSpeed,
    required super.advice,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      location: json['location'] ?? '',
      temperature: (json['temperature'] ?? 0).toDouble(),
      condition: json['condition'] ?? '',
      humidity: (json['humidity'] ?? 0).toDouble(),
      windSpeed: (json['wind_speed'] ?? 0).toDouble(),
      advice: json['advice'] ?? '',
    );
  }
}
