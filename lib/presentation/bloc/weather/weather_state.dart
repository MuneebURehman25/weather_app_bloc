import 'package:equatable/equatable.dart';
import 'package:weather_app/data/models/daily_weather_model.dart';

abstract class WeatherState extends Equatable {
  const WeatherState();

  @override
  List<Object?> get props => [];
}

class WeatherInitials extends WeatherState {
  const WeatherInitials();
}

class WeatherLoading extends WeatherState {
  const WeatherLoading();
}

class WeatherLoaded extends WeatherState {
  final WeatherResponse weatherResponse;

  const WeatherLoaded({required this.weatherResponse});

  @override
  List<Object?> get props => [weatherResponse];
}

class WeatherError extends WeatherState {
  final String message;

  const WeatherError({required this.message});

  @override
  List<Object?> get props => [message];
}

// Equatable Bloc mein is liye use hota hai taake state aur events value ke base pe compare hon aur unnecessary UI rebuilds na hon.