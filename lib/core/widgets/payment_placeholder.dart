import 'package:flutter/material.dart';
import '../design_system/app_colors.dart';
import '../design_system/app_text_styles.dart';
import '../design_system/app_spacing.dart';

class PaymentPlaceholder extends StatelessWidget {
  final IconData icon;
  final String message;
  final double iconSize;

  const PaymentPlaceholder({
    super.key,
    required this.icon,
    required this.message,
    this.iconSize = 150,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.sm),
        border: Border.all(color: AppColors.textSecondary.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, size: iconSize, color: AppColors.primary),
          const SizedBox(height: AppSpacing.md),
          Text(
            message,
            style: AppTextStyles.body,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}