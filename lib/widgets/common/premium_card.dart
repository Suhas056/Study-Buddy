import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class PremiumCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final bool hasGlow;

  const PremiumCard({
    super.key,
    required this.child,
    this.padding,
    this.hasGlow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(20),
      decoration: AppTheme.premiumCardDecoration.copyWith(
        boxShadow: hasGlow
            ? [
                BoxShadow(
                  color: AppTheme.primary.withValues(alpha: 0.15),
                  blurRadius: 20,
                  spreadRadius: -5,
                ),
              ]
            : AppTheme.premiumCardDecoration.boxShadow,
      ),
      child: child,
    );
  }
}
