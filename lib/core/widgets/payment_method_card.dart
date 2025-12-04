import 'package:flutter/material.dart';
import '../design_system/app_spacing.dart';
import '../design_system/app_text_styles.dart';
import '../design_system/app_colors.dart';

class PaymentMethodCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback? onTap;

  const PaymentMethodCard({super.key, required this.icon, required this.title, this.isSelected = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.06) : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? AppColors.primary : Colors.transparent, width: 1.4),
        ),
        child: Row(
          children: [
            CircleAvatar(backgroundColor: isSelected ? AppColors.primary : Colors.grey.shade100, child: Icon(icon, color: isSelected ? AppColors.onPrimary : Colors.black54)),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: Text(title, style: AppTextStyles.title)),
            if (isSelected) Icon(Icons.check_circle, color: AppColors.primary) else const SizedBox(),
          ],
        ),
      ),
    );
  }
}