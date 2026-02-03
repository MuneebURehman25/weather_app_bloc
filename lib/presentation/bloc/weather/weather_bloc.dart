import 'package:bloc/bloc.dart';
import 'package:weather_app/data/models/daily_weather_model.dart';
import 'package:weather_app/presentation/bloc/weather/weather_event.dart';
import 'package:weather_app/presentation/bloc/weather/weather_state.dart';
import 'package:weather_app/repositories/weather_repository.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final WeatherRepository repository;

  WeatherBloc({required this.repository}) : super(WeatherInitials()) {
    on<FetchWeatherEvent>(_onFetchWeather);
  }

  Future<void> _onFetchWeather(
    FetchWeatherEvent event,
    Emitter<WeatherState> emit,
  ) async {
    emit(const WeatherLoading());

    try {
      final response = await repository.getWeather(
        lat: event.lat,
        lon: event.long,
      );
      final weather = WeatherResponse.fromJson(response);
      emit(WeatherLoaded(weatherResponse: weather));
    } catch (e) {
      emit(WeatherError(message: e.toString()));
    }
  }
}
