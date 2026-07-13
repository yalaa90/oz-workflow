import 'package:flutter/material.dart';
import '../../../core/constants/color_constants.dart';
import '../../../core/constants/app_constants.dart';
import '../../../models/work_order.dart';

class OperationCard extends StatelessWidget {
  final OperationResponse operation;

  const OperationCard({super.key, required this.operation});

  @override
  Widget build(BuildContext context) {
    final isCompleted = operation.status?.name == 'completed';
    final isCurrent = operation.status?.name == 'inProgress';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
        border: Border.all(
          color: isCurrent
              ? AppColors.primary.withValues(alpha: 0.5)
              : AppColors.divider,
          width: isCurrent ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          // Sequence Number
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isCompleted
                  ? AppColors.successSurface
                  : isCurrent
                      ? AppColors.primarySurface
                      : AppColors.divider.withValues(alpha: 0.3),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: isCompleted
                  ? const Icon(Icons.check, size: 16, color: AppColors.success)
                  : Text(
                      '${operation.sequenceNumber ?? '?'}',
                      style: TextStyle(
                        color: isCurrent
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
          const SizedBox(width: 12),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  operation.name ?? 'Operation',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    decoration:
                        isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    if (operation.operationType != null) ...[
                      Text(
                        operation.operationType!.displayName,
                        style: const TextStyle(
                          color: AppColors.textTertiary,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    if (operation.machineName != null) ...[
                      const Icon(Icons.settings_outlined,
                          size: 12, color: AppColors.textTertiary),
                      const SizedBox(width: 2),
                      Text(
                        operation.machineName!,
                        style: const TextStyle(
                          color: AppColors.textTertiary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),

          // Duration
          if (operation.plannedDurationMinutes != null)
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '${operation.plannedDurationMinutes} min',
                style: const TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: 11,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
