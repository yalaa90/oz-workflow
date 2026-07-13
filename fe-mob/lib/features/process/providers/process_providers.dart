import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/constants/hardcoded_worker.dart';
import '../../../repositories/work_order_repository.dart';
import '../../../shared/providers/shared_providers.dart';
import '../../../models/work_order.dart';

class ProcessState {
  final bool isLoading;
  final String? error;
  final OperationExecutionDetailResponse? result;

  const ProcessState({
    this.isLoading = false,
    this.error,
    this.result,
  });

  ProcessState copyWith({
    bool? isLoading,
    String? error,
    OperationExecutionDetailResponse? result,
  }) {
    return ProcessState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      result: result ?? this.result,
    );
  }
}

class ProcessNotifier extends StateNotifier<ProcessState> {
  final WorkOrderRepository _repo;

  ProcessNotifier(this._repo) : super(const ProcessState());

  Future<void> startOperation(
    String operationId, {
    String? machineId,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final result = await _repo.startOperation(
        operationId,
        workerId: hardcodedWorkerId,
        machineId: machineId,
      );
      state = state.copyWith(isLoading: false, result: result);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> holdOperation(
    String operationId, {
    String? reason,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final result = await _repo.pauseOperation(
        operationId,
        reason: reason,
      );
      state = state.copyWith(isLoading: false, result: result);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> resumeOperation(String operationId) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final result = await _repo.resumeOperation(
        operationId,
        workerId: hardcodedWorkerId,
      );
      state = state.copyWith(isLoading: false, result: result);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> finishOperation(
    String operationId, {
    double? quantityProduced,
    double? quantityScrapped,
    String? notes,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final result = await _repo.finishOperation(
        operationId,
        quantityProduced: quantityProduced,
        quantityScrapped: quantityScrapped,
        notes: notes,
      );
      state = state.copyWith(isLoading: false, result: result);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

final processProvider =
    StateNotifierProvider<ProcessNotifier, ProcessState>((ref) {
  final dio = ref.watch(dioClientProvider);
  return ProcessNotifier(WorkOrderRepository(dio));
});
