/// The person using the app.
class AppUser {
  const AppUser({
    required this.id,
    required this.fullName,
    required this.email,
    this.isGuest = false,
  });

  /// Firebase uid ('' when Firebase is off).
  final String id;
  final String fullName;
  final String email;
  final bool isGuest;

  /// Someone who did not create an account.
  static const guest = AppUser(
    id: '',
    fullName: 'ضيف',
    email: 'بدون حساب',
    isGuest: true,
  );

  /// "أسامة بوشحوة" → "أسامة"
  String get firstName => fullName.split(' ').first;

  /// First letter for the round avatar.
  String get initial => fullName.isEmpty ? '' : fullName.substring(0, 1);
}
