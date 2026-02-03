import 'package:dio/dio.dart';
import 'package:weather_app/core/constants/api_constants.dart';

class DioClient {
  // singleton instance
  static final DioClient _instance = DioClient._internal();

  late final Dio dio;

  // private constructor
  DioClient._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
      ),
    );
  }

  //factory constructor
  factory DioClient() {
    return _instance;
  }
}

// We use DioClient as a singleton to ensure a single, centrally configured HTTP client across the application.