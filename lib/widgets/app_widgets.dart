import 'package:flutter/material.dart';
import '../../core/constants/constants.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? AppColors.primaryColor : Colors.grey[300],
        foregroundColor: isPrimary
            ? AppColors.surfaceColor
            : AppColors.textColor,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.p24,
          vertical: AppSizes.p12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.r8),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: AppTextStyles.body.copyWith(
          color: isPrimary ? AppColors.surfaceColor : AppColors.textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class AppCard extends StatelessWidget {
  final Widget child;

  const AppCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(padding: const EdgeInsets.all(AppSizes.p16), child: child),
    );
  }
}
