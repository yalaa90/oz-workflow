import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/color_constants.dart';
import '../../core/constants/app_constants.dart';
import '../../models/worker.dart';
import 'providers/work_order_providers.dart';

class WorkOrdersScreen extends ConsumerStatefulWidget {
  const WorkOrdersScreen({super.key});

  @override
  ConsumerState<WorkOrdersScreen> createState() => _WorkOrdersScreenState();
}

class _WorkOrdersScreenState extends ConsumerState<WorkOrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ordersAsync = ref.watch(workOrdersProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Work Orders'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => context.pop(),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: TextField(
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: InputDecoration(
                    hintText: 'Search work orders...',
                    prefixIcon: const Icon(Icons.search, size: 20),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide:
                          const BorderSide(color: AppColors.divider),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide:
                          const BorderSide(color: AppColors.divider),
                    ),
                    filled: true,
                    fillColor: AppColors.card,
                  ),
                ),
              ),
              TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Assigned'),
                  Tab(text: 'Running'),
                  Tab(text: 'Completed'),
                ],
              ),
            ],
          ),
        ),
      ),
      body: ordersAsync.when(
        data: (orders) {
          final filtered = orders.where((o) {
            if (_searchQuery.isNotEmpty) {
              final q = _searchQuery.toLowerCase();
              return (o.workOrderNumber?.toLowerCase().contains(q) ?? false) ||
                  (o.productName?.toLowerCase().contains(q) ?? false);
            }
            return true;
          }).toList();

          final assigned =
              filtered.where((o) => o.status == 'ASSIGNED').toList();
          final running =
              filtered.where((o) => o.status == 'IN_PROGRESS').toList();
          final completed =
              filtered.where((o) => o.status == 'COMPLETED').toList();

          return TabBarView(
            controller: _tabController,
            children: [
              _OrderList(orders: assigned, emptyMessage: 'No assigned orders'),
              _OrderList(orders: running, emptyMessage: 'No running orders'),
              _OrderList(
                  orders: completed, emptyMessage: 'No completed orders'),
            ],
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
              const Text('Failed to load work orders'),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () => ref.invalidate(workOrdersProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderList extends StatelessWidget {
  final List<WorkerAssignmentResponse> orders;
  final String emptyMessage;

  const _OrderList({required this.orders, required this.emptyMessage});

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined,
                color: AppColors.textTertiary.withValues(alpha: 0.5),
                size: 64),
            const SizedBox(height: 16),
            Text(
              emptyMessage,
              style: const TextStyle(
                color: AppColors.textTertiary,
                fontSize: 14,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final order = orders[index];
        return _OrderCard(
          assignment: order,
          onTap: () {
            context.push('/work-orders/${order.workOrderId}');
          },
        );
      },
    );
  }
}

class _OrderCard extends StatelessWidget {
  final WorkerAssignmentResponse assignment;
  final VoidCallback onTap;

  const _OrderCard({required this.assignment, required this.onTap});

  Color get _statusColor {
    return switch (assignment.status) {
      'ASSIGNED' => AppColors.primary,
      'IN_PROGRESS' => AppColors.warning,
      'COMPLETED' => AppColors.success,
      _ => AppColors.textTertiary,
    };
  }

  String get _statusLabel {
    return switch (assignment.status) {
      'ASSIGNED' => 'Assigned',
      'IN_PROGRESS' => 'Running',
      'COMPLETED' => 'Completed',
      _ => assignment.status,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
      child: InkWell(
        borderRadius:
            BorderRadius.circular(AppConstants.cardBorderRadius),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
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
                      assignment.workOrderNumber ?? 'WO-???',
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _statusColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      _statusLabel,
                      style: TextStyle(
                        color: _statusColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                assignment.productName ?? 'Unknown Product',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (assignment.operationName != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.settings_outlined,
                        size: 14, color: AppColors.textTertiary),
                    const SizedBox(width: 4),
                    Text(
                      assignment.operationName!,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
