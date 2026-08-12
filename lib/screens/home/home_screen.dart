import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common/premium_card.dart';
import '../../widgets/home/stat_card.dart';
import '../../widgets/home/quick_action_button.dart';
import '../vtop/vtop_login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Study Buddy', style: TextStyle(letterSpacing: 1.2)),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: AppTheme.textSecondary),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Good evening, Suhas 👋',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
            ),
            const SizedBox(height: 4),
            const Text(
              'Ready to continue learning?',
              style: TextStyle(color: AppTheme.textSecondary, fontSize: 16),
            ),
            const SizedBox(height: 28),
            
            _buildStreakHighlight(),
            
            const SizedBox(height: 32),
            _buildSectionHeader('CONTINUE LEARNING', () {}),
            const SizedBox(height: 16),
            _buildLearningProgress(context),
            
            const SizedBox(height: 32),
            _buildSectionHeader('QUICK ACTIONS', null),
            const SizedBox(height: 16),
            _buildQuickActions(context),
            
            const SizedBox(height: 32),
            _buildSectionHeader('TODAY\'S PROGRESS', null),
            const SizedBox(height: 16),
            Row(
              children: [
                const Expanded(child: StatCard(title: 'Study Time', value: '2.5h', icon: Icons.timer_outlined, color: AppTheme.primary)),
                const SizedBox(width: 12),
                Expanded(child: StatCard(title: 'Topics', value: '4/6', icon: Icons.check_circle_outline, color: AppTheme.secondary)),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStreakHighlight() {
    return PremiumCard(
      hasGlow: true,
      child: Row(
        children: [
          const Icon(Icons.local_fire_department, color: AppTheme.primary, size: 40),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'STUDY STREAK',
                style: TextStyle(color: AppTheme.primary.withValues(alpha: 0.8), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
              ),
              const Text(
                '12 Days',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.chevron_right, color: AppTheme.textSecondary),
        ],
      ),
    );
  }

  Widget _buildLearningProgress(BuildContext context) {
    return PremiumCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.code, color: AppTheme.secondary),
                ),
                const SizedBox(width: 16),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Data Structures', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text('Arrays & Hashing', style: TextStyle(color: AppTheme.textSecondary, fontSize: 14)),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Colors.white10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Progress: 78%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                      SizedBox(height: 8),
                      LinearProgressIndicator(value: 0.78, minHeight: 6, borderRadius: BorderRadius.all(Radius.circular(3))),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(100, 40),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Continue'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback? onAction) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5),
        ),
        if (onAction != null)
          TextButton(
            onPressed: onAction,
            child: const Text('View All', style: TextStyle(color: AppTheme.primary, fontSize: 12)),
          ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        QuickActionButton(label: 'Ask AI', icon: Icons.auto_awesome, onTap: () {}),
        QuickActionButton(
          label: 'VIT-AP',
          icon: Icons.school,
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (_) => const VtopLoginScreen()));
          },
        ),
        QuickActionButton(label: 'Materials', icon: Icons.folder, onTap: () {}),
        QuickActionButton(label: 'Stats', icon: Icons.analytics, onTap: () {}),
      ],
    );
  }
}
