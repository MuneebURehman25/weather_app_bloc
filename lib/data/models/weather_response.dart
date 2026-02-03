class DailyWeather {
  final List<String> time;
  final List<double> tempMax;
  final List<double> tempMin;
  final List<int> pictocode;

  DailyWeather({
    required this.time,
    required this.tempMax,
    required this.tempMin,
    required this.pictocode,
  });

  factory DailyWeather.fromJson(Map<String, dynamic> json) {
    return DailyWeather(
      time: List<String>.from(json['time']),
      tempMax: List<double>.from(json['temperature_max']),
      tempMin: List<double>.from(json['temperature_min']),
      pictocode: List<int>.from(json['pictocode']),
    );
  }
}
