import 'package:equatable/equatable.dart';

enum AppUserGender { male, female, unknown }

class AppUser extends Equatable {
  final String userId;
  final String username;
  final String email;
  final String country;
  final int? dobYear;
  final String? nativeLanguage;
  final AppUserGender gender;

  const AppUser({
    required this.userId,
    required this.username,
    required this.email,
    required this.country,
    this.dobYear,
    this.nativeLanguage,
    this.gender = AppUserGender.unknown,
  });

  @override
  List<Object?> get props => [userId, username, email, country, dobYear, nativeLanguage, gender];

  static const empty = AppUser(userId: '', username: '', email: '', country: '');

  bool get isEmpty => this == empty;
  bool get isNotEmpty => this != empty;

  factory AppUser.fromMap(Map<String, dynamic> map, String authUserId) {
    if (map.isEmpty) return empty;

    String userId = map['userId'] ?? '';
    String username = map['username'] ?? '';
    String email = map['email'] ?? '';
    String country = map['country'] ?? '';
    String nativeLanguage = map['nativeLanguage'] ?? '';
    int? dobYear = map['dobYear'];
    String? genderRaw = map['gender']?.toString().toLowerCase();
    AppUserGender gender =
        genderRaw == 'male'
            ? AppUserGender.male
            : genderRaw == 'female'
            ? AppUserGender.female
            : AppUserGender.unknown;
    return AppUser(
      userId: userId,
      username: username,
      email: email,
      country: country,
      dobYear: dobYear,
      nativeLanguage: nativeLanguage,
      gender: gender,
    );
  }
}
