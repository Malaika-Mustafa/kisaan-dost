import 'package:kisaan_dost/src/modules/weather_intelligence/data/dtos/weather_remote_data_source.dart';

import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;
  WeatherRepositoryImpl(this.remoteDataSource);

  @override
  Future<WeatherEntity> fetchWeather(String city) {
    return remoteDataSource.fetchWeather(city);
  }
}
