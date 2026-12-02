/// A place on Earth (the user's city).
class AppLocation {
  const AppLocation({
    required this.city,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

  final String city;
  final String country;
  final double latitude;
  final double longitude;

  /// "صفاقس، تونس"
  String get cityAndCountry => country.isEmpty ? city : '$city، $country';

  /// Short id used in cache keys: "34.74,10.76".
  String get key =>
      '${latitude.toStringAsFixed(2)},${longitude.toStringAsFixed(2)}';

  Map<String, dynamic> toJson() => {
    'city': city,
    'country': country,
    'latitude': latitude,
    'longitude': longitude,
  };

  factory AppLocation.fromJson(Map<String, dynamic> json) => AppLocation(
    city: json['city'] as String,
    country: json['country'] as String? ?? '',
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
  );
}
