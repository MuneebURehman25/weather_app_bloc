import 'package:weather_app/core/network/dio_client.dart';

import '../core/constants/api_constants.dart';

class WeatherRepository {
  final DioClient dioClient;

  WeatherRepository(this.dioClient);

  /// 🌦️ Get weather data from Meteoblue API
  Future<Map<String, dynamic>> getWeather({
    required double lat,
    required double lon,
    int asl = 216,
  }) async {
    final response = await dioClient.dio.get(
      ApiConstants.basic1hBasicDay,
      queryParameters: {
        'apikey': ApiConstants.apiKey,
        'lat': lat,
        'lon': lon,
        'asl': asl,
        'format': 'json',
      },
    );

    return response.data;
  }
}


