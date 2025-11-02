import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

class FetchWeatherUseCase {
  final WeatherRepository repository;
  FetchWeatherUseCase(this.repository);

  Future<WeatherEntity> call(String city) {
    return repository.fetchWeather(city);
  }
}
