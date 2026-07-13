import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/color_constants.dart';
import '../../core/constants/app_constants.dart';
import '../../shared/constants/hardcoded_worker.dart';
import '../../shared/providers/shared_providers.dart';
import '../../repositories/worker_repository.dart';
import '../../models/worker.dart';

final profileProvider =
    FutureProvider.autoDispose<WorkerDashboardResponse>((ref) async {
  final repo = WorkerRepository(ref.watch(dioClientProvider));
  return repo.getDashboard(hardcodedWorkerId);
});

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.pop(),
        ),
      ),
      body: profileAsync.when(
        data: (profile) => SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor:
                    AppColors.primary.withValues(alpha: 0.15),
                child: Text(
                  (profile.workerName ?? 'W')
                      .split(' ')
                      .map((e) => e.isNotEmpty ? e[0] : '')
                      .join(),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                profile.workerName ?? hardcodedWorkerName,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Worker ID: $hardcodedWorkerId',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
              ),
              if (profile.currentShift != null) ...[
                const SizedBox(height: 4),
                Text(
                  'Shift: ${profile.currentShift}',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ],
              const SizedBox(height: 24),
              _StatCard(
                title: 'Operations Completed',
                value: '${profile.dailyPerformance?.operationsCompleted ?? 0}',
                icon: Icons.check_circle_outline,
                color: AppColors.success,
              ),
              const SizedBox(height: 8),
              _StatCard(
                title: 'Quantity Produced',
                value:
                    '${profile.dailyPerformance?.totalQuantityProduced ?? 0}',
                icon: Icons.inventory_outlined,
                color: AppColors.primary,
              ),
              const SizedBox(height: 8),
              _StatCard(
                title: 'Efficiency',
                value:
                    '${((profile.dailyPerformance?.efficiency ?? 0) * 100).toInt()}%',
                icon: Icons.speed_outlined,
                color: AppColors.warning,
              ),
              const SizedBox(height: 8),
              _StatCard(
                title: 'Active Time',
                value:
                    '${profile.dailyPerformance?.totalActiveMinutes ?? 0} min',
                icon: Icons.timer_outlined,
                color: AppColors.info,
              ),
              const SizedBox(height: 8),
              _StatCard(
                title: 'Open Issues',
                value: '${profile.openIssues}',
                icon: Icons.warning_amber_outlined,
                color: AppColors.danger,
              ),
            ],
          ),
        ),
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
        error: (e, _) => Center(
          child: Text('Error: $e'),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius:
            BorderRadius.circular(AppConstants.cardBorderRadius),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
