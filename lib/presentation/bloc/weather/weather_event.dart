import 'package:equatable/equatable.dart';

abstract class WeatherEvent extends Equatable {
  const WeatherEvent();

  @override
  List<Object?> get props => [];
}

class FetchWeatherEvent extends WeatherEvent{

  final double lat;
  final double long;
  const FetchWeatherEvent({required this.lat, required this.long});

  @override
  List<Object?> get props => [lat,long];

}

// Equatable Bloc mein is liye use hota hai taake state aur events value ke base pe compare hon aur unnecessary UI rebuilds na hon.