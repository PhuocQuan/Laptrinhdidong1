import 'package:flutter/material.dart';

import 'profile_store.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  static const Color _teal = Color(0xFF15CDB2);
  static const Color _textTitle = Color(0xFF212121);
  static const Color _textMuted = Color(0xFF9E9E9E);

  late final TextEditingController _currentController;
  final TextEditingController _newController = TextEditingController();
  final TextEditingController _retypeController = TextEditingController();

  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _currentController = TextEditingController(text: ProfileStore.notifier.value.password);
  }

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _retypeController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _save() async {
    if (_saving) return;

    final profile = ProfileStore.notifier.value;
    final current = _currentController.text.trim();
    final next = _newController.text.trim();
    final retype = _retypeController.text.trim();

    if (current != profile.password) {
      _showMessage('Current password is incorrect');
      return;
    }
    if (next.length < 6) {
      _showMessage('New password must be at least 6 characters');
      return;
    }
    if (next != retype) {
      _showMessage('Retype password does not match');
      return;
    }

    setState(() => _saving = true);
    try {
      await ProfileStore.saveToApi(profile.copyWith(password: next));
    } catch (error) {
      if (!mounted) return;
      _showMessage('Failed to update password: $error');
      setState(() => _saving = false);
      return;
    }
    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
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
                        'Change Password',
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
              const SizedBox(height: 36),
              _PasswordField(
                label: 'Current Password',
                controller: _currentController,
              ),
              const SizedBox(height: 22),
              _PasswordField(
                label: 'New Password',
                controller: _newController,
              ),
              const SizedBox(height: 22),
              _PasswordField(
                label: 'Retype New Password',
                controller: _retypeController,
              ),
              const SizedBox(height: 8),
              const Text(
                'Password is updated through the API and stored in SQL Server.',
                style: TextStyle(
                  fontSize: 11,
                  color: _textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PasswordField extends StatelessWidget {
  final String label;
  final TextEditingController controller;

  const _PasswordField({
    required this.label,
    required this.controller,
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
            color: Color(0xFF212121),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          obscureText: true,
          style: const TextStyle(
            fontSize: 16,
            color: Color(0xFF212121),
            fontWeight: FontWeight.w600,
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
