import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_base.dart';
import 'profile_data.dart';

class AccountApiService {
  AccountApiService._();

  static Future<ProfileData> fetchAccount(int id) async {
    final response = await http.get(
      Uri.parse('$apiBaseUrl/accounts/$id'),
      headers: const {'Accept': 'application/json'},
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to load account: HTTP ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return ProfileData(
      firstName: (data['FirstName'] ?? data['firstName'] ?? '').toString(),
      lastName: (data['LastName'] ?? data['lastName'] ?? '').toString(),
      role: (data['Role'] ?? data['role'] ?? '').toString(),
      email: (data['Email'] ?? data['email'] ?? '').toString(),
      phone: (data['Phone'] ?? data['phone'] ?? '').toString(),
      gender: (data['Gender'] ?? data['gender'] ?? '').toString(),
      dateOfBirth: _formatDate(data['DateOfBirth'] ?? data['dateOfBirth']),
      country: (data['Country'] ?? data['country'] ?? '').toString(),
      city: (data['City'] ?? data['city'] ?? '').toString(),
      address: (data['Address'] ?? data['address'] ?? '').toString(),
      bio: (data['Bio'] ?? data['bio'] ?? '').toString(),
      password: (data['Password'] ?? data['password'] ?? '').toString(),
      avatarPath: _nullableString(data['AvatarPath'] ?? data['avatarPath']),
      avatarBytes: null,
      notificationsEnabled: _readBool(data['NotificationsEnabled'] ?? data['notificationsEnabled']),
    );
  }

  static Future<ProfileData> updateAccount(int id, ProfileData profile) async {
    final response = await http.put(
      Uri.parse('$apiBaseUrl/accounts/$id'),
      headers: const {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'firstName': profile.firstName,
        'lastName': profile.lastName,
        'fullName': profile.fullName,
        'email': profile.email,
        'phone': profile.phone,
        'password': profile.password,
        'role': profile.role,
        'gender': profile.gender,
        'dateOfBirth': profile.dateOfBirth,
        'country': profile.country,
        'city': profile.city,
        'address': profile.address,
        'bio': profile.bio,
        'avatarPath': profile.avatarPath,
        'notificationsEnabled': profile.notificationsEnabled,
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to update account: HTTP ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return ProfileData(
      firstName: (data['FirstName'] ?? data['firstName'] ?? '').toString(),
      lastName: (data['LastName'] ?? data['lastName'] ?? '').toString(),
      role: (data['Role'] ?? data['role'] ?? '').toString(),
      email: (data['Email'] ?? data['email'] ?? '').toString(),
      phone: (data['Phone'] ?? data['phone'] ?? '').toString(),
      gender: (data['Gender'] ?? data['gender'] ?? '').toString(),
      dateOfBirth: _formatDate(data['DateOfBirth'] ?? data['dateOfBirth']),
      country: (data['Country'] ?? data['country'] ?? '').toString(),
      city: (data['City'] ?? data['city'] ?? '').toString(),
      address: (data['Address'] ?? data['address'] ?? '').toString(),
      bio: (data['Bio'] ?? data['bio'] ?? '').toString(),
      password: (data['Password'] ?? data['password'] ?? '').toString(),
      avatarPath: _nullableString(data['AvatarPath'] ?? data['avatarPath']),
      avatarBytes: null,
      notificationsEnabled: _readBool(data['NotificationsEnabled'] ?? data['notificationsEnabled']),
    );
  }

  static String _formatDate(dynamic value) {
    final text = value?.toString() ?? '';
    if (text.isEmpty) return '';
    if (text.contains('T')) {
      return text.split('T').first;
    }
    return text;
  }

  static String? _nullableString(dynamic value) {
    final text = value?.toString();
    if (text == null || text.isEmpty || text == 'null') {
      return null;
    }
    return text;
  }

  static bool _readBool(dynamic value) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) {
      return ['true', '1', 'yes', 'on'].contains(value.toLowerCase());
    }
    return false;
  }
}
