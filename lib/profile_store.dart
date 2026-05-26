import 'package:flutter/foundation.dart';

import 'account_api_service.dart';
import 'profile_data.dart';

class ProfileStore {
  ProfileStore._();

  static const int currentAccountId = 1;

  static final ValueNotifier<ProfileData> notifier = ValueNotifier<ProfileData>(
    const ProfileData(
      firstName: 'Huynh',
      lastName: 'Quan',
      role: 'Traveler',
      email: 'huynhphuocquan2005@gmail.com',
      phone: '+84 987 654 321',
      gender: 'Male',
      dateOfBirth: 'Sep 1, 2005',
      country: 'Vietnam',
      city: 'Da Nang',
      address: 'Lien Chieu District, Da Nang',
      bio: 'Love travel, food tours, and discovering local experiences.',
      password: 'Quan1092005@',
      avatarPath: null,
      avatarBytes: null,
      notificationsEnabled: true,
    ),
  );

  static void update(ProfileData data) {
    notifier.value = data;
  }

  static Future<void> refreshFromApi() async {
    final data = await AccountApiService.fetchAccount(currentAccountId);
    notifier.value = data;
  }

  static Future<void> saveToApi(ProfileData data) async {
    final saved = await AccountApiService.updateAccount(currentAccountId, data);
    notifier.value = saved;
  }
}
