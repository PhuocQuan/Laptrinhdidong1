import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'change_password_screen.dart';
import 'profile_data.dart';
import 'profile_store.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  static const Color _teal = Color(0xFF15CDB2);
  static const Color _textTitle = Color(0xFF212121);

  final ImagePicker _imagePicker = ImagePicker();
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _genderController;
  late final TextEditingController _dateOfBirthController;
  late final TextEditingController _countryController;
  late final TextEditingController _cityController;
  late final TextEditingController _addressController;
  late final TextEditingController _bioController;
  late final TextEditingController _passwordController;
  Uint8List? _selectedAvatarBytes;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final profile = ProfileStore.notifier.value;
    _firstNameController = TextEditingController(text: profile.firstName);
    _lastNameController = TextEditingController(text: profile.lastName);
    _emailController = TextEditingController(text: profile.email);
    _phoneController = TextEditingController(text: profile.phone);
    _genderController = TextEditingController(text: profile.gender);
    _dateOfBirthController = TextEditingController(text: profile.dateOfBirth);
    _countryController = TextEditingController(text: profile.country);
    _cityController = TextEditingController(text: profile.city);
    _addressController = TextEditingController(text: profile.address);
    _bioController = TextEditingController(text: profile.bio);
    _passwordController = TextEditingController(text: profile.password);
    _selectedAvatarBytes = profile.avatarBytes;
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _genderController.dispose();
    _dateOfBirthController.dispose();
    _countryController.dispose();
    _cityController.dispose();
    _addressController.dispose();
    _bioController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;

    final firstName = _firstNameController.text.trim();
    final lastName = _lastNameController.text.trim();
    final email = _emailController.text.trim();
    if (firstName.isEmpty || lastName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in both first name and last name'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    if (email.isEmpty || !email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid email'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _saving = true);
    final profile = ProfileStore.notifier.value;
    try {
      await ProfileStore.saveToApi(
        profile.copyWith(
        firstName: firstName,
        lastName: lastName,
        email: email,
        phone: _phoneController.text.trim(),
        gender: _genderController.text.trim(),
        dateOfBirth: _dateOfBirthController.text.trim(),
        country: _countryController.text.trim(),
        city: _cityController.text.trim(),
        address: _addressController.text.trim(),
        bio: _bioController.text.trim(),
        avatarBytes: _selectedAvatarBytes,
        avatarPath: _selectedAvatarBytes != null ? null : profile.avatarPath,
      ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to save profile: $error'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      setState(() => _saving = false);
      return;
    }

    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  Future<void> _openChangePassword() async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => const ChangePasswordScreen(),
      ),
    );

    if (changed == true && mounted) {
      _passwordController.text = ProfileStore.notifier.value.password;
      setState(() {});
    }
  }

  Future<void> _pickAvatar() async {
    final picked = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 1200,
    );
    if (picked == null) return;

    final bytes = await picked.readAsBytes();
    if (!mounted) return;

    setState(() {
      _selectedAvatarBytes = bytes;
    });
  }

  Future<void> _pickDateOfBirth() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime(2005, 9, 1),
      firstDate: DateTime(1950),
      lastDate: DateTime(now.year, now.month, now.day),
    );
    if (selected == null) return;

    final month = selected.month.toString().padLeft(2, '0');
    final day = selected.day.toString().padLeft(2, '0');
    _dateOfBirthController.text = '${selected.year}-$month-$day';
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ProfileData>(
      valueListenable: ProfileStore.notifier,
      builder: (context, profile, _) {
        if (_passwordController.text != profile.password) {
          _passwordController.text = profile.password;
        }

        final avatarBytes = _selectedAvatarBytes ?? profile.avatarBytes;

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          behavior: HitTestBehavior.opaque,
                          child: const SizedBox(
                            width: 28,
                            height: 28,
                            child: Icon(Icons.close, size: 22, color: Colors.black87),
                          ),
                        ),
                        const Expanded(
                          child: Center(
                            child: Text(
                              'Edit Profile',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: _textTitle,
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: _save,
                          behavior: HitTestBehavior.opaque,
                          child: SizedBox(
                            width: 40,
                            child: Text(
                              _saving ? '...' : 'SAVE',
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: _teal,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          GestureDetector(
                            onTap: _pickAvatar,
                            child: _ProfileAvatar(
                              radius: 30,
                              avatarBytes: avatarBytes,
                              avatarPath: profile.avatarPath,
                            ),
                          ),
                          Positioned(
                            right: -2,
                            top: -2,
                            child: Container(
                              width: 18,
                              height: 18,
                              decoration: BoxDecoration(
                                color: _teal,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 1.5),
                              ),
                              child: const Icon(
                                Icons.photo_camera_outlined,
                                size: 10,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    Row(
                      children: [
                        Expanded(
                          child: _EditField(
                            label: 'First Name',
                            controller: _firstNameController,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _EditField(
                            label: 'Last Name',
                            controller: _lastNameController,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    _EditField(
                      label: 'Email',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 22),
                    _EditField(
                      label: 'Phone Number',
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: _EditField(
                            label: 'Gender',
                            controller: _genderController,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _EditField(
                            label: 'Date of Birth',
                            controller: _dateOfBirthController,
                            readOnly: true,
                            onTap: _pickDateOfBirth,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: _EditField(
                            label: 'Country',
                            controller: _countryController,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _EditField(
                            label: 'City',
                            controller: _cityController,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    _EditField(
                      label: 'Address',
                      controller: _addressController,
                    ),
                    const SizedBox(height: 22),
                    _EditField(
                      label: 'Bio',
                      controller: _bioController,
                      maxLines: 3,
                    ),
                    const SizedBox(height: 22),
                    _EditField(
                      label: 'Password',
                      controller: _passwordController,
                      obscureText: true,
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: _openChangePassword,
                      behavior: HitTestBehavior.opaque,
                      child: const Text(
                        'Change Password',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: _teal,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  final double radius;
  final Uint8List? avatarBytes;
  final String? avatarPath;

  const _ProfileAvatar({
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
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFF1F1F1),
      ),
      child: Icon(
        Icons.person,
        size: radius,
        color: const Color(0xFFBDBDBD),
      ),
    );
  }
}

class _EditField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool obscureText;
  final bool readOnly;
  final VoidCallback? onTap;
  final int maxLines;
  final TextInputType? keyboardType;

  const _EditField({
    required this.label,
    required this.controller,
    this.obscureText = false,
    this.readOnly = false,
    this.onTap,
    this.maxLines = 1,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF212121),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscureText,
          readOnly: readOnly,
          onTap: onTap,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: const TextStyle(
            fontSize: 15,
            color: Color(0xFF212121),
          ),
          decoration: const InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.symmetric(vertical: 8),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFD7D7D7)),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFD7D7D7)),
            ),
          ),
        ),
      ],
    );
  }
}
