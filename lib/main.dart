import 'package:flutter/material.dart';
import 'package:weather_app/core/network/dio_client.dart';
import 'package:weather_app/presentation/bloc/views/weather/weather_screen.dart';
import 'package:weather_app/presentation/bloc/weather/weather_bloc.dart';
import 'package:weather_app/repositories/weather_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<WeatherRepository>(
      create: (context) => WeatherRepository(DioClient()),
      child: BlocProvider<WeatherBloc>(
        create: (context) =>
            WeatherBloc(repository: context.read<WeatherRepository>()),
        child: MaterialApp(
          title: 'Weather App',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home: const WeatherScreen(),
        ),
      ),
    );
  }
}
