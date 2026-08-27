import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class StatusChip extends StatelessWidget {
  final String label;
  final Color? color;
  final Color? backgroundColor;

  const StatusChip({
    super.key,
    required this.label,
    this.color,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    Color textColor = color ?? Colors.blue;
    Color bgColor = backgroundColor ?? Colors.blue.withOpacity(0.1);

    final normalized = label.toLowerCase();
    if (normalized.contains('approve') ||
        normalized.contains('present') ||
        normalized.contains('verified') ||
        normalized.contains('paid') ||
        normalized.contains('selected') ||
        normalized.contains('active')) {
      textColor = AppColors.success;
      bgColor = AppColors.success.withOpacity(0.15);
    } else if (normalized.contains('pending') ||
        normalized.contains('in progress') ||
        normalized.contains('late') ||
        normalized.contains('interview') ||
        normalized.contains('shortlist')) {
      textColor = AppColors.warning;
      bgColor = AppColors.warning.withOpacity(0.15);
    } else if (normalized.contains('reject') ||
        normalized.contains('absent') ||
        normalized.contains('expired')) {
      textColor = AppColors.error;
      bgColor = AppColors.error.withOpacity(0.15);
    } else if (normalized.contains('wfh') || normalized.contains('leave')) {
      textColor = AppColors.secondary;
      bgColor = AppColors.secondary.withOpacity(0.15);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: textColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
