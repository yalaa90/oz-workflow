import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/color_constants.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/snackbar_helper.dart';
import '../../models/work_order_scan_result.dart';
import '../../models/work_order.dart';
import '../../repositories/work_order_repository.dart';
import '../../shared/providers/shared_providers.dart';
import 'providers/scanner_providers.dart';

class OcrReviewScreen extends ConsumerStatefulWidget {
  const OcrReviewScreen({super.key});

  @override
  ConsumerState<OcrReviewScreen> createState() => _OcrReviewScreenState();
}

class _OcrReviewScreenState extends ConsumerState<OcrReviewScreen> {
  late WorkOrderScanResult _result;
  bool _isSubmitting = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = GoRouterState.of(context).extra;
    if (args is WorkOrderScanResult) {
      _result = args;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Review Scan Result'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _EditableSection(
              title: 'Raw OCR Text',
              icon: Icons.text_snippet_outlined,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: SelectableText(
                    _result.rawText,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      fontFamily: 'monospace',
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ref.read(scannerProvider.notifier).reset();
                      context.pop();
                    },
                    icon: const Icon(Icons.close, size: 18),
                    label: const Text('Cancel'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.danger,
                      side: const BorderSide(color: AppColors.danger),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isSubmitting ? null : _onSave,
                    icon: _isSubmitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.check, size: 18),
                    label: Text(_isSubmitting ? 'Submitting...' : 'Submit'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Future<void> _onSave() async {
    setState(() => _isSubmitting = true);

    try {
      final dio = ref.read(dioClientProvider);
      final repo = WorkOrderRepository(dio);

      final request = CreateWorkOrderRequest(
        productName: _result.materialDescription ?? 'Unknown Product',
        description: _result.materialDescription,
        quantity: _result.quantity?.toDouble(),
        unitOfMeasure: 'EA',
        priority: 'LOW',
        plannedStartDate: _parseToIsoDate(_result.startDate ?? ''),
        plannedEndDate: _parseToIsoDate(_result.endDate ?? ''),
        departmentId: '3fa85f64-5717-4562-b3fc-2c963f66afa6',
        stationId: '3fa85f64-5717-4562-b3fc-2c963f66afa6',
        supervisorId: '3fa85f64-5717-4562-b3fc-2c963f66afa6',
        materialId: '3fa85f64-5717-4562-b3fc-2c963f66afa6',
        requiredMaterialQuantity: _result.quantity?.toDouble(),
        sapOrderReference: _result.productionOrder,
      );

      debugPrint('=== CREATE WORK ORDER REQUEST ===');
      debugPrint(request.toJson().toString());
      debugPrint('=== END REQUEST ===');

      await repo.createWorkOrder(request);

      ref.read(scannerProvider.notifier).reset();

      if (mounted) {
        SnackbarHelper.show(
          context,
          message: 'Work order created successfully',
          type: SnackBarType.success,
        );
        context.go('/');
      }
    } catch (e) {
      if (mounted) {
        SnackbarHelper.show(
          context,
          message: 'Failed to create work order: $e',
          type: SnackBarType.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  String? _parseToIsoDate(String dateStr) {
    if (dateStr.isEmpty) return null;
    final date = DateTime.tryParse(dateStr);
    if (date != null) return date.toUtc().toIso8601String();
    final parts = dateStr.split(RegExp(r'[/\-\.]'));
    if (parts.length == 3) {
      final day = int.tryParse(parts[0]);
      final month = int.tryParse(parts[1]);
      var year = int.tryParse(parts[2]);
      if (day != null && month != null && year != null) {
        if (year < 100) year += 2000;
        final d = DateTime(year, month, day);
        return d.toUtc().toIso8601String();
      }
    }
    return null;
  }
}

class _EditableSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _EditableSection({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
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
                Icon(icon, color: AppColors.primary, size: 18),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}
