import 'package:flutter/material.dart';
import '../../models/subject.dart';
import '../../theme/app_theme.dart';
import '../common/premium_card.dart';

class SubjectCard extends StatelessWidget {
  final Subject subject;

  const SubjectCard({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return PremiumCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(_getIcon(subject.icon), color: AppTheme.secondary, size: 28),
          const SizedBox(height: 16),
          Text(
            subject.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(
            '${subject.topicCount} Topics',
            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${(subject.progress * 100).toInt()}%',
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.primary),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: LinearProgressIndicator(
                    value: subject.progress,
                    backgroundColor: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(4),
                    minHeight: 4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'math': return Icons.calculate_rounded;
      case 'science': return Icons.science_rounded;
      case 'book': return Icons.menu_book_rounded;
      case 'computer': return Icons.computer_rounded;
      default: return Icons.school_rounded;
    }
  }
}
