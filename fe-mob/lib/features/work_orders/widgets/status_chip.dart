import 'package:flutter/material.dart';
import '../../../core/constants/color_constants.dart';

class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static Color _statusColor(String status) {
    return switch (status.toLowerCase()) {
      'draft' => AppColors.statusDraft,
      'planned' => AppColors.statusPlanned,
      'scheduled' => AppColors.statusScheduled,
      'in progress' || 'inprogress' => AppColors.statusInProgress,
      'on hold' || 'onhold' => AppColors.statusOnHold,
      'completed' => AppColors.statusCompleted,
      'cancelled' => AppColors.statusCancelled,
      _ => AppColors.textTertiary,
    };
  }
}
