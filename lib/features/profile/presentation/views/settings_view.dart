import 'package:flutter/material.dart';
import 'package:graduation_project/core/theme/color_manager.dart';
import 'package:graduation_project/features/profile/presentation/views/change_password_view.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,

      appBar: AppBar(
        backgroundColor: ColorManager.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Settings',
          style: TextStyle(
            color: ColorManager.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _sectionTitle('Account'),

          _settingsItem(
            icon: Icons.lock_outline,
            title: 'Change Password',
            subtitle: 'Update your account password',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ChangePasswordView(),
                ),
              );
            },
          ),

          const SizedBox(height: 24),

          _sectionTitle('Preferences'),

          _notificationItem(),

          const SizedBox(height: 24),

          _sectionTitle('About'),

          _settingsItem(
            icon: Icons.info_outline,
            title: 'About GiftMind',
            subtitle: 'Learn more about the app',
            onTap: () {
              _showAboutDialog();
            },
          ),

          _settingsItem(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            subtitle: 'How we protect your data',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: ColorManager.textSecondary,
        ),
      ),
    );
  }

  Widget _settingsItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      color: ColorManager.white,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              ColorManager.primary.withOpacity(0.1),
          child: Icon(
            icon,
            color: ColorManager.primary,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _notificationItem() {
    return Card(
      elevation: 0,
      color: ColorManager.white,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              ColorManager.primary.withOpacity(0.1),
          child: const Icon(
            Icons.notifications_outlined,
            color: ColorManager.primary,
          ),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: const Text(
          'Receive gift recommendations and updates',
        ),
        trailing: Switch(
          value: notificationsEnabled,
          activeColor: ColorManager.primary,
          onChanged: (value) {
            setState(() {
              notificationsEnabled = value;
            });
          },
        ),
      ),
    );
  }

  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: 'GiftMind',
      applicationVersion: '1.0.0',
      applicationLegalese:
          '© 2026 GiftMind. All rights reserved.',
    );
  }
}