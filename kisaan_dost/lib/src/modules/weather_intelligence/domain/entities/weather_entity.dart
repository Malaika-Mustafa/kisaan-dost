class WeatherEntity {
  final String location;
  final double temperature;
  final String condition;
  final double humidity;
  final double windSpeed;
  final String advice;

  const WeatherEntity({
    required this.location,
    required this.temperature,
    required this.condition,
    required this.humidity,
    required this.windSpeed,
    required this.advice,
  });
}
