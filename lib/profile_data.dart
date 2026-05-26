import 'dart:typed_data';

class ProfileData {
  final String firstName;
  final String lastName;
  final String role;
  final String email;
  final String phone;
  final String gender;
  final String dateOfBirth;
  final String country;
  final String city;
  final String address;
  final String bio;
  final String password;
  final String? avatarPath;
  final Uint8List? avatarBytes;
  final bool notificationsEnabled;

  const ProfileData({
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.email,
    required this.phone,
    required this.gender,
    required this.dateOfBirth,
    required this.country,
    required this.city,
    required this.address,
    required this.bio,
    required this.password,
    this.avatarPath,
    this.avatarBytes,
    required this.notificationsEnabled,
  });

  String get fullName => '$firstName $lastName';

  ProfileData copyWith({
    String? firstName,
    String? lastName,
    String? role,
    String? email,
    String? phone,
    String? gender,
    String? dateOfBirth,
    String? country,
    String? city,
    String? address,
    String? bio,
    String? password,
    Object? avatarPath = _profileNoChange,
    Object? avatarBytes = _profileNoChange,
    bool? notificationsEnabled,
  }) {
    return ProfileData(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      role: role ?? this.role,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      country: country ?? this.country,
      city: city ?? this.city,
      address: address ?? this.address,
      bio: bio ?? this.bio,
      password: password ?? this.password,
      avatarPath: identical(avatarPath, _profileNoChange) ? this.avatarPath : avatarPath as String?,
      avatarBytes: identical(avatarBytes, _profileNoChange) ? this.avatarBytes : avatarBytes as Uint8List?,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}

const Object _profileNoChange = Object();
