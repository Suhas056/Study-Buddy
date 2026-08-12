import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class AiMaterialActions extends StatelessWidget {
  final Function(String task) onActionSelected;
  final bool isLoading;

  const AiMaterialActions({
    super.key,
    required this.onActionSelected,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'STUDY WITH AI',
          style: TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        _buildActionTile(
          context,
          'Summarize',
          Icons.summarize_rounded,
          () => onActionSelected('SUMMARIZE'),
        ),
        _buildActionTile(
          context,
          'Explain Simply',
          Icons.psychology_rounded,
          () => onActionSelected('EXPLAIN_SIMPLY'),
        ),
        _buildActionTile(
          context,
          'Generate Questions',
          Icons.quiz_rounded,
          () => onActionSelected('QUESTIONS'),
        ),
        _buildActionTile(
          context,
          'Generate Flashcards',
          Icons.style_rounded,
          () => onActionSelected('FLASHCARDS'),
        ),
        _buildActionTile(
          context,
          'Ask AI Tutor',
          Icons.chat_bubble_rounded,
          () => onActionSelected('ASK_AI'),
          isHighlight: true,
        ),
      ],
    );
  }

  Widget _buildActionTile(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap, {
    bool isHighlight = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isHighlight ? AppTheme.primary.withValues(alpha: 0.1) : AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isHighlight ? AppTheme.primary.withValues(alpha: 0.3) : Colors.white.withValues(alpha: 0.05),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        leading: Icon(icon, color: isHighlight ? AppTheme.primary : AppTheme.textPrimary, size: 22),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isHighlight ? FontWeight.bold : FontWeight.w500,
            color: isHighlight ? AppTheme.primary : AppTheme.textPrimary,
          ),
        ),
        trailing: isLoading
            ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.primary))
            : Icon(Icons.auto_awesome, size: 16, color: isHighlight ? AppTheme.primary : Colors.amber.withValues(alpha: 0.5)),
        onTap: isLoading ? null : onTap,
      ),
    );
  }
}
