import 'dart:typed_data';

import 'package:flutter/material.dart';

import 'edit_profile_screen.dart';
import 'profile_data.dart';
import 'profile_store.dart';
import 'sign_in_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static const Color _teal = Color(0xFF15CDB2);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _textBody = Color(0xFF616161);
  static const Color _line = Color(0xFFE9E9E9);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _loading = true;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      await ProfileStore.refreshFromApi();
    } catch (error) {
      _loadError = error.toString();
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ProfileData>(
      valueListenable: ProfileStore.notifier,
      builder: (context, profile, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            behavior: HitTestBehavior.opaque,
                            child: const SizedBox(
                              width: 28,
                              height: 28,
                              child: Icon(Icons.close, size: 20, color: Colors.black87),
                            ),
                          ),
                          const Expanded(
                            child: Center(
                              child: Text(
                                'Settings',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: ProfileScreen._textTitle,
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: _refresh,
                            behavior: HitTestBehavior.opaque,
                            child: const SizedBox(
                              width: 28,
                              height: 28,
                              child: Icon(Icons.refresh, size: 18, color: Colors.black87),
                            ),
                          ),
                        ],
                      ),
                      if (_loading) ...[
                        const SizedBox(height: 12),
                        const LinearProgressIndicator(minHeight: 2, color: ProfileScreen._teal),
                      ],
                      if (_loadError != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          _loadError!,
                          style: const TextStyle(fontSize: 11, color: Colors.redAccent),
                        ),
                      ],
                      const SizedBox(height: 18),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                        decoration: BoxDecoration(
                          color: ProfileScreen._teal,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            _ProfileAvatarView(
                              radius: 18,
                              avatarBytes: profile.avatarBytes,
                              avatarPath: profile.avatarPath,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    profile.fullName,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      height: 1,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${profile.role} | ${profile.email}',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            OutlinedButton(
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const EditProfileScreen(),
                                  ),
                                ).then((_) => _refresh());
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: const BorderSide(color: Colors.white, width: 1),
                                minimumSize: const Size(0, 28),
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              child: const Text(
                                'EDIT PROFILE',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      _SettingsTile(
                        icon: Icons.notifications_none_outlined,
                        title: 'Notifications',
                        trailing: Switch(
                          value: profile.notificationsEnabled,
                          onChanged: (value) {
                            final updated = profile.copyWith(notificationsEnabled: value);
                            ProfileStore.update(updated);
                            ProfileStore.saveToApi(updated);
                          },
                          activeColor: Colors.white,
                          activeTrackColor: ProfileScreen._teal,
                          inactiveThumbColor: Colors.white,
                          inactiveTrackColor: const Color(0xFFE0E0E0),
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                      const _SettingsTile(
                        icon: Icons.language_outlined,
                        title: 'Languages',
                      ),
                      _SettingsTile(
                        icon: Icons.badge_outlined,
                        title: 'Date of Birth',
                        subtitle: profile.dateOfBirth,
                      ),
                      _SettingsTile(
                        icon: Icons.call_outlined,
                        title: 'Phone',
                        subtitle: profile.phone,
                      ),
                      _SettingsTile(
                        icon: Icons.location_on_outlined,
                        title: 'Location',
                        subtitle: '${profile.city}, ${profile.country}',
                      ),
                      const _SettingsTile(
                        icon: Icons.credit_card_outlined,
                        title: 'Payment',
                      ),
                      const _SettingsTile(
                        icon: Icons.shield_outlined,
                        title: 'Privacy & Policies',
                      ),
                      const _SettingsTile(
                        icon: Icons.chat_bubble_outline,
                        title: 'Feedback',
                      ),
                      const _SettingsTile(
                        icon: Icons.bar_chart_outlined,
                        title: 'Usage',
                      ),
                      const SizedBox(height: 34),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (_) => const SignInScreen(),
                            ),
                            (route) => false,
                          );
                        },
                        behavior: HitTestBehavior.opaque,
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          child: Text(
                            'Sign out',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final String? subtitle;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.trailing,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final Widget trailingWidget = trailing ??
        const Icon(
          Icons.chevron_right,
          size: 18,
          color: ProfileScreen._textBody,
        );

    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: ProfileScreen._line),
        ),
      ),
      child: ListTile(
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 2),
        minLeadingWidth: 28,
        leading: Icon(
          icon,
          size: 18,
          color: const Color(0xFF3C3C3C),
        ),
        title: subtitle != null && subtitle!.isNotEmpty
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: ProfileScreen._textTitle,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF8E8E8E),
                    ),
                  ),
                ],
              )
            : Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  color: ProfileScreen._textTitle,
                ),
              ),
        trailing: trailingWidget,
      ),
    );
  }
}

class _ProfileAvatarView extends StatelessWidget {
  final double radius;
  final Uint8List? avatarBytes;
  final String? avatarPath;

  const _ProfileAvatarView({
    required this.radius,
    required this.avatarBytes,
    required this.avatarPath,
  });

  @override
  Widget build(BuildContext context) {
    final size = radius * 2;
    if (avatarBytes != null) {
      return CircleAvatar(
        radius: radius,
        backgroundImage: MemoryImage(avatarBytes!),
      );
    }
    if (avatarPath != null && avatarPath!.isNotEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundImage: AssetImage(avatarPath!),
      );
    }
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.24),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.person,
        color: Colors.white,
        size: 20,
      ),
    );
  }
}
