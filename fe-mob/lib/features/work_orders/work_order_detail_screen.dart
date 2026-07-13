import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/color_constants.dart';
import '../../core/constants/app_constants.dart';
import '../../shared/providers/shared_providers.dart';
import '../../repositories/work_order_repository.dart';
import '../../models/work_order.dart';
import '../../models/enums.dart';
import '../../core/utils/snackbar_helper.dart';
import '../../core/utils/dialog_helper.dart';
import './widgets/status_chip.dart';
import './widgets/progress_card.dart';
import './widgets/operation_card.dart';
import './widgets/material_card.dart';
import './widgets/timeline_widget.dart';
import '../process/providers/process_providers.dart';

final workOrderDetailProvider =
    FutureProvider.autoDispose.family<WorkOrder?, String>((ref, id) async {
  final dio = ref.watch(dioClientProvider);
  final repo = WorkOrderRepository(dio);
  return repo.getWorkOrder(id);
});

final workOrderHistoryProvider =
    FutureProvider.autoDispose.family<List<WorkOrderHistoryResponse>, String>(
        (ref, id) async {
  final dio = ref.watch(dioClientProvider);
  final repo = WorkOrderRepository(dio);
  return repo.getWorkOrderHistory(id);
});

final workOrderCommentsProvider =
    FutureProvider.autoDispose.family<List<CommentResponse>, String>(
        (ref, id) async {
  final dio = ref.watch(dioClientProvider);
  final repo = WorkOrderRepository(dio);
  return repo.getComments(id);
});

class WorkOrderDetailScreen extends ConsumerWidget {
  final String workOrderId;

  const WorkOrderDetailScreen({super.key, required this.workOrderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(workOrderDetailProvider(workOrderId));
    final historyAsync = ref.watch(workOrderHistoryProvider(workOrderId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Work Order Details'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.pop(),
        ),
      ),
      body: detailAsync.when(
        data: (workOrder) {
          if (workOrder == null) {
            return const Center(
              child: Text(
                'Work order not found',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _StatusHeader(workOrder: workOrder),
                const SizedBox(height: 16),

                _ProgressSection(workOrder: workOrder),
                const SizedBox(height: 16),

                if (workOrder.materialId != null) ...[
                  MaterialCard(
                    materialId: workOrder.materialId,
                    materialName: workOrder.productName,
                    description: workOrder.description,
                    quantity: workOrder.requiredMaterialQuantity,
                    allocated: workOrder.allocatedMaterialQuantity,
                    unit: workOrder.unitOfMeasure,
                  ),
                  const SizedBox(height: 16),
                ],

                if (workOrder.operations.isNotEmpty) ...[
                  const Text(
                    'Operations',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...workOrder.operations.map((op) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: OperationCard(operation: op),
                      )),
                  const SizedBox(height: 16),
                ],

                historyAsync.when(
                  data: (history) {
                    if (history.isEmpty) return const SizedBox.shrink();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Activity Log',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TimelineWidget(history: history),
                        const SizedBox(height: 16),
                      ],
                    );
                  },
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                ),

                const SizedBox(height: 80),
              ],
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline,
                  color: AppColors.danger, size: 48),
              const SizedBox(height: 16),
              Text('Error: $e'),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () =>
                    ref.invalidate(workOrderDetailProvider(workOrderId)),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: detailAsync.when(
        data: (wo) {
          if (wo == null || wo.operations.isEmpty) {
            return const SizedBox.shrink();
          }

          final currentOp = wo.operations.firstWhere(
            (o) => o.status == OperationStatus.inProgress,
            orElse: () => wo.operations.first,
          );

          return _BottomActions(
            operationId: currentOp.id,
            workOrderId: workOrderId,
            status: currentOp.status,
          );
        },
        loading: () => const SizedBox.shrink(),
        error: (_, __) => const SizedBox.shrink(),
      ),
    );
  }
}

class _StatusHeader extends StatelessWidget {
  final WorkOrder workOrder;

  const _StatusHeader({required this.workOrder});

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  workOrder.orderNumber ?? 'WO-???',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (workOrder.status != null)
                StatusChip(status: workOrder.status!.displayName),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            workOrder.productName ?? 'Unknown Product',
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (workOrder.description != null) ...[
            const SizedBox(height: 2),
            Text(
              workOrder.description!,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              if (workOrder.priority != null) ...[
                _InfoChip(
                  icon: Icons.flag_outlined,
                  label: workOrder.priority!.displayName,
                  color: _priorityColor(workOrder.priority!.name),
                ),
                const SizedBox(width: 8),
              ],
              if (workOrder.quantity != null)
                _InfoChip(
                  icon: Icons.numbers,
                  label: '${workOrder.quantity?.toInt()} ${workOrder.unitOfMeasure ?? ''}',
                  color: AppColors.textSecondary,
                ),
            ],
          ),
        ],
      ),
    );
  }

  Color _priorityColor(String priority) {
    return switch (priority) {
      'critical' => AppColors.priorityCritical,
      'high' => AppColors.priorityHigh,
      'medium' => AppColors.priorityMedium,
      _ => AppColors.priorityLow,
    };
  }
}

class _ProgressSection extends StatelessWidget {
  final WorkOrder workOrder;

  const _ProgressSection({required this.workOrder});

  @override
  Widget build(BuildContext context) {
    return ProgressCard(
      progress: workOrder.progress,
      completedOps: workOrder.operations
          .where((o) => o.status == OperationStatus.completed)
          .length,
      totalOps: workOrder.operations.length,
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _InfoChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomActions extends ConsumerWidget {
  final String operationId;
  final String workOrderId;
  final OperationStatus? status;

  const _BottomActions({
    required this.operationId,
    required this.workOrderId,
    required this.status,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final processState = ref.watch(processProvider);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: processState.isLoading
                    ? null
                    : () => _showHoldDialog(context, ref),
                icon: const Icon(Icons.pause_outlined, size: 18),
                label: const Text('Hold'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.warning,
                  side: const BorderSide(color: AppColors.warning),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: processState.isLoading
                    ? null
                    : () => _showFinishDialog(context, ref),
                icon: const Icon(Icons.check_circle_outline, size: 18),
                label: const Text('Finish'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showHoldDialog(BuildContext context, WidgetRef ref) {
    final reasonController = TextEditingController();
    final commentsController = TextEditingController();

    DialogHelper.showCustomDialog(
      context,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.pause_circle_outlined,
                    color: AppColors.warning, size: 24),
                SizedBox(width: 8),
                Text(
                  'Hold Process',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              decoration: const InputDecoration(
                labelText: 'Reason',
                hintText: 'Enter reason for hold',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: commentsController,
              decoration: const InputDecoration(
                labelText: 'Comments',
                hintText: 'Additional comments (optional)',
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.warning,
                    ),
                    onPressed: () async {
                      Navigator.pop(context);
                      await ref.read(processProvider.notifier).holdOperation(
                            operationId,
                            reason: reasonController.text,
                          );
                      if (context.mounted) {
                        ref.invalidate(
                            workOrderDetailProvider(workOrderId));
                        SnackbarHelper.show(
                          context,
                          message: 'Process held',
                          type: SnackBarType.warning,
                        );
                      }
                    },
                    child: const Text('Hold'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showFinishDialog(BuildContext context, WidgetRef ref) {
    final qtyController = TextEditingController(text: '0');
    final rejectedController = TextEditingController(text: '0');
    final notesController = TextEditingController();

    DialogHelper.showCustomDialog(
      context,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.check_circle_outline,
                    color: AppColors.success, size: 24),
                SizedBox(width: 8),
                Text(
                  'Finish Process',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: qtyController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Completed Quantity',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: rejectedController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Rejected Quantity',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: notesController,
              decoration: const InputDecoration(
                labelText: 'Comments',
                hintText: 'Notes (optional)',
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      Navigator.pop(context);
                      await ref
                          .read(processProvider.notifier)
                          .finishOperation(
                            operationId,
                            quantityProduced:
                                double.tryParse(qtyController.text),
                            quantityScrapped:
                                double.tryParse(rejectedController.text),
                            notes: notesController.text,
                          );
                      if (context.mounted) {
                        ref.invalidate(
                            workOrderDetailProvider(workOrderId));
                        SnackbarHelper.show(
                          context,
                          message: 'Process completed',
                          type: SnackBarType.success,
                        );
                        context.go('/');
                      }
                    },
                    child: const Text('Finish'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
