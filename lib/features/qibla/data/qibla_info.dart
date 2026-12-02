/// Qibla direction for the user's city.
class QiblaInfo {
  const QiblaInfo({
    required this.city,
    required this.bearing,
    required this.distanceKm,
  });

  final String city;

  /// Angle from North, clockwise, in degrees (0 = North, 90 = East).
  final double bearing;
  final int distanceKm;
}
