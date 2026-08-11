import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';
import '../widgets/quick_action_button.dart';
import '../widgets/subject_card.dart';
import '../models/subject.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Study Buddy', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hello, Suhas!', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('You have a 5-day study streak! Keep it up.', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(child: StatCard(title: 'Streak', value: '5 Days', icon: Icons.local_fire_department, color: Colors.orange)),
                const SizedBox(width: 16),
                Expanded(child: StatCard(title: 'Study Time', value: '12h 30m', icon: Icons.timer, color: Colors.blue)),
              ],
            ),
            const SizedBox(height: 24),
            Text('Quick Actions', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                QuickActionButton(label: 'Ask AI', icon: Icons.psychology, onTap: () {}),
                QuickActionButton(label: 'Upload', icon: Icons.upload_file, onTap: () {}),
                QuickActionButton(label: 'Quiz', icon: Icons.quiz, onTap: () {}),
                QuickActionButton(label: 'Flashcards', icon: Icons.style, onTap: () {}),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Continue Learning', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                TextButton(onPressed: () {}, child: const Text('View All')),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 180,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: mockSubjects.length,
                separatorBuilder: (context, index) => const SizedBox(width: 16),
                itemBuilder: (context, index) => SizedBox(width: 160, child: SubjectCard(subject: mockSubjects[index])),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
