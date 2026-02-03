class Metadata {
  final double latitude;
  final double longitude;
  final int height;
  final String timezone;

  Metadata({
    required this.latitude,
    required this.longitude,
    required this.height,
    required this.timezone,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) {
    return Metadata(
      latitude: json['latitude'],
      longitude: json['longitude'],
      height: json['height'],
      timezone: json['timezone_abbrevation'],
    );
  }
}
