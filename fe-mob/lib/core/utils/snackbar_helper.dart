import 'package:flutter/material.dart';
import '../constants/color_constants.dart';

class SnackbarHelper {
  SnackbarHelper._();

  static void show(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 3),
    SnackBarType type = SnackBarType.info,
  }) {
    final color = switch (type) {
      SnackBarType.success => AppColors.success,
      SnackBarType.error => AppColors.danger,
      SnackBarType.warning => AppColors.warning,
      SnackBarType.info => AppColors.primary,
    };

    final icon = switch (type) {
      SnackBarType.success => Icons.check_circle_outline,
      SnackBarType.error => Icons.error_outline,
      SnackBarType.warning => Icons.warning_amber_outlined,
      SnackBarType.info => Icons.info_outline,
    };

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.cardElevated,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: color.withValues(alpha: 0.3)),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }
}

enum SnackBarType { success, error, warning, info }
