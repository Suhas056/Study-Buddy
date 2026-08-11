import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.indigo,
                  child: Icon(Icons.person, size: 50, color: Colors.white),
                ),
                SizedBox(height: 16),
                Text('Suhas', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text('suhas@example.com', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const SizedBox(height: 32),
          const Divider(),
          _buildSettingsTile(Icons.notifications_outlined, 'Notifications', true),
          _buildSettingsTile(Icons.dark_mode_outlined, 'Dark Mode', false),
          _buildSettingsTile(Icons.language_outlined, 'Language', null),
          _buildSettingsTile(Icons.security_outlined, 'Privacy & Security', null),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title, bool? isSwitch) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: isSwitch != null ? Switch(value: isSwitch, onChanged: (v) {}) : const Icon(Icons.chevron_right),
      onTap: () {},
    );
  }
}
