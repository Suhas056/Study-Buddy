import 'package:flutter/material.dart';
import '../../../services/auth_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common/premium_card.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final user = authService.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('PROFILE', style: TextStyle(letterSpacing: 1.5)),
        backgroundColor: AppTheme.background,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        children: [
          _buildProfileHeader(user?.email),
          const SizedBox(height: 32),
          _buildSectionHeader('STUDY STATISTICS'),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildStatItem('LEVEL', '12', Icons.trending_up),
              const SizedBox(width: 12),
              _buildStatItem('XP', '2.4k', Icons.bolt),
              const SizedBox(width: 12),
              _buildStatItem('BADGES', '8', Icons.emoji_events),
            ],
          ),
          const SizedBox(height: 32),
          _buildSectionHeader('SETTINGS'),
          const SizedBox(height: 16),
          PremiumCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _buildSettingsTile(Icons.notifications_none_rounded, 'Notifications', true),
                const Divider(height: 1, indent: 60, color: Colors.white10),
                _buildSettingsTile(Icons.dark_mode_outlined, 'Dark Mode', true),
                const Divider(height: 1, indent: 60, color: Colors.white10),
                _buildSettingsTile(Icons.language_rounded, 'Language', null, subtitle: 'English'),
                const Divider(height: 1, indent: 60, color: Colors.white10),
                _buildSettingsTile(Icons.security_rounded, 'Privacy', null),
              ],
            ),
          ),
          const SizedBox(height: 32),
          _buildLogoutButton(context, authService),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(String? email) {
    return Center(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              gradient: AppTheme.orangeGradient,
              shape: BoxShape.circle,
            ),
            child: const CircleAvatar(
              radius: 50,
              backgroundColor: AppTheme.surface,
              child: Icon(Icons.person_rounded, size: 60, color: AppTheme.primary),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Suhas',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
          ),
          Text(
            email ?? 'Not Logged In',
            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Expanded(
      child: PremiumCard(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Icon(icon, color: AppTheme.secondary, size: 20),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary, letterSpacing: 1.0)),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title, bool? isSwitch, {String? subtitle}) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.textSecondary, size: 22),
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)) : null,
      trailing: isSwitch != null
          ? Switch(
              value: true,
              onChanged: (v) {},
              activeThumbColor: AppTheme.primary,
              activeTrackColor: AppTheme.primary.withValues(alpha: 0.2),
            )
          : const Icon(Icons.chevron_right_rounded, size: 20, color: AppTheme.textSecondary),
      onTap: () {},
    );
  }

  Widget _buildLogoutButton(BuildContext context, AuthService authService) {
    return TextButton.icon(
      onPressed: () async {
        await authService.logout();
        if (context.mounted) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
          );
        }
      },
      icon: const Icon(Icons.logout_rounded, color: Colors.redAccent, size: 20),
      label: const Text('Logout Account', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.redAccent.withValues(alpha: 0.2)),
        ),
      ),
    );
  }
}
