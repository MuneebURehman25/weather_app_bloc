import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class WeatherCard extends StatelessWidget {
  final String time;
  final double temperature;
  final double windSpeed;

  const WeatherCard({
    super.key,
    required this.time,
    required this.temperature,
    required this.windSpeed,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isHot = temperature >= 30;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // 🌡 Temperature
          Container(
            width: size.width * 0.18,
            height: size.width * 0.18,
            decoration: BoxDecoration(
              color: isHot ? AppColors.hot : AppColors.cold,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                '${temperature.toStringAsFixed(1)}°',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(width: 16),

          // 📊 Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  time,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Wind: ${windSpeed.toStringAsFixed(1)} km/h',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.air,
            color: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
