import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'package:kisaan_dost/src/modules/weather_intelligence/data/dtos/weather_remote_data_source.dart';
import '../../data/repositories/weather_repository_impl.dart';
import '../../domain/entities/weather_entity.dart';
import '../../domain/usecases/fetch_weather_usecase.dart';

// Dependencies
final httpClientProvider = Provider((ref) => http.Client());
final remoteDataSourceProvider = Provider(
  (ref) => WeatherRemoteDataSourceImpl(ref.read(httpClientProvider)),
);
final repositoryProvider = Provider(
  (ref) => WeatherRepositoryImpl(ref.read(remoteDataSourceProvider)),
);
final fetchWeatherUseCaseProvider = Provider(
  (ref) => FetchWeatherUseCase(ref.read(repositoryProvider)),
);

// StateNotifier
class WeatherNotifier extends StateNotifier<AsyncValue<WeatherEntity?>> {
  final FetchWeatherUseCase useCase;
  WeatherNotifier(this.useCase) : super(const AsyncValue.data(null));

  Future<void> fetchWeather(String city) async {
    state = const AsyncValue.loading();
    try {
      final weather = await useCase(city);
      state = AsyncValue.data(weather);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final weatherProvider =
    StateNotifierProvider<WeatherNotifier, AsyncValue<WeatherEntity?>>(
      (ref) => WeatherNotifier(ref.read(fetchWeatherUseCaseProvider)),
    );
