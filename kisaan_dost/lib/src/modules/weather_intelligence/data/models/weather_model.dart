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

  // 🟢 REPLACE your old fromJson with this one:
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final dataList = json['ڈیٹا'] as List<dynamic>?;
    final firstData = dataList != null && dataList.isNotEmpty
        ? dataList.first
        : {};

    // 🌦 Map English weather conditions to Urdu
    final conditionEn = (firstData['موسم'] ?? '').toString();
    final conditionMap = {
      'Clear Sky': 'صاف آسمان',
      'Few Clouds': 'تھوڑی بادل',
      'Scattered Clouds': 'چھٹے بادل',
      'Broken Clouds': 'ٹوٹے بادل',
      'Shower Rain': 'ہلکی بارش',
      'Rain': 'بارش',
      'Thunderstorm': 'آندھی طوفان',
      'Snow': 'برف باری',
      'Mist': 'دھند',
      'Haze': 'دھندلا',
      'Fog': 'کہر',
      'Drizzle': 'بونداباندی',
      'Smoke': 'دھواں',
      'Overcast Clouds': 'مکمل بادل',
      'Light Rain': 'ہلکی بارش',
      'Heavy Rain': 'تیز بارش',
    };
    final conditionUr = conditionMap[conditionEn] ?? conditionEn;

    return WeatherModel(
      location: json['شہر'] ?? 'نامعلوم مقام',
      temperature: (firstData['درجہ حرارت'] is num)
          ? (firstData['درجہ حرارت'] as num).toDouble()
          : 0.0,
      condition: conditionUr, // ✅ localized Urdu condition
      humidity: (firstData['نمی'] is num)
          ? (firstData['نمی'] as num).toDouble()
          : 0.0,
      windSpeed: (firstData['ہوا کی رفتار'] is num)
          ? (firstData['ہوا کی رفتار'] as num).toDouble()
          : 0.0,
      advice: firstData['آبپاشی مشورہ'] ?? '',
    );
  }
}
