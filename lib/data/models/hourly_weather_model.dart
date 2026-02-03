class HourlyWeather {
  final List<String> time;
  final List<double> temperature;
  final List<double> windSpeed;
  final List<int> precipitationProbability;

  HourlyWeather({
    required this.time,
    required this.temperature,
    required this.windSpeed,
    required this.precipitationProbability,
  });

  factory HourlyWeather.fromJson(Map<String, dynamic> json) {
    return HourlyWeather(
      time: List<String>.from(json['time']),
      temperature: List<double>.from(json['temperature']),
      windSpeed: List<double>.from(json['windspeed']),
      precipitationProbability:
      List<int>.from(json['precipitation_probability']),
    );
  }
}
