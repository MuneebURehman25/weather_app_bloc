import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../weather/weather_bloc.dart';
import '../../weather/weather_event.dart';
import '../../weather/weather_state.dart';
import '../../../widgets/weather_card.dart';
import '../../../widgets/error_view.dart';
import '../../../../core/theme/app_colors.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  /// 📍 Lahore (default for learning)
  static const double _lat = 31.558;
  static const double _lon = 74.3507;

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  void _fetchWeather() {
    context.read<WeatherBloc>().add(
      const FetchWeatherEvent(lat: _lat, long: _lon),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather Forecast'),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: BlocBuilder<WeatherBloc, WeatherState>(
        // 🔥 sirf relevant states par rebuild
        buildWhen: (previous, current) =>
            current is WeatherLoading ||
            current is WeatherLoaded ||
            current is WeatherError,
        builder: (context, state) {
          /// ⏳ Loading
          if (state is WeatherLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          /// ❌ Error
          if (state is WeatherError) {
            return ErrorView(message: state.message, onRetry: _fetchWeather);
          }

          /// ✅ Success (HOURLY LIST)
          if (state is WeatherLoaded) {
            final hourly = state.weatherResponse.hourly;

            return RefreshIndicator(
              onRefresh: () async => _fetchWeather(),
              child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 12),
                itemCount: hourly.time.length,
                itemBuilder: (context, index) {
                  return WeatherCard(
                    time: hourly.time[index],
                    temperature: hourly.temperature[index],
                    windSpeed: hourly.windSpeed[index],
                  );
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
