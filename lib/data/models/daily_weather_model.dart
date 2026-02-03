import 'package:weather_app/data/models/weather_response.dart';

import 'hourly_weather_model.dart';
import 'metadata_model.dart';

class WeatherResponse {
  final Metadata metadata;
  final HourlyWeather hourly;
  final DailyWeather daily;

  WeatherResponse({
    required this.metadata,
    required this.hourly,
    required this.daily,
  });

  factory WeatherResponse.fromJson(Map<String, dynamic> json) {
    return WeatherResponse(
      metadata: Metadata.fromJson(json['metadata']),
      hourly: HourlyWeather.fromJson(json['data_1h']),
      daily: DailyWeather.fromJson(json['data_day']),
    );
  }
}