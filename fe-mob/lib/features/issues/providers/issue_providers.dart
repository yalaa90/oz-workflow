import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/constants/hardcoded_worker.dart';
import '../../../repositories/scanner_repository.dart';
import '../../../shared/providers/shared_providers.dart';
import '../../../models/issue.dart';
import '../../../models/enums.dart';

class IssueState {
  final bool isLoading;
  final String? error;
  final List<IssueResponse> issues;

  const IssueState({
    this.isLoading = false,
    this.error,
    this.issues = const [],
  });

  IssueState copyWith({
    bool? isLoading,
    String? error,
    List<IssueResponse>? issues,
  }) {
    return IssueState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      issues: issues ?? this.issues,
    );
  }
}

class IssueNotifier extends StateNotifier<IssueState> {
  final IssueRepository _repo;

  IssueNotifier(this._repo) : super(const IssueState());

  Future<void> reportIssue(
    String operationId, {
    required IssueType type,
    required IssuePriority priority,
    required String title,
    String? description,
    String? machineId,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await _repo.reportIssue(
        operationId,
        request: ReportIssueRequest(
          workerId: hardcodedWorkerId,
          operationId: operationId,
          type: type,
          priority: priority,
          title: title,
          description: description,
          machineId: machineId,
        ),
      );
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadIssues() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final issues = await _repo.getIssues();
      state = state.copyWith(isLoading: false, issues: issues);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

final issueProvider =
    StateNotifierProvider<IssueNotifier, IssueState>((ref) {
  final dio = ref.watch(dioClientProvider);
  return IssueNotifier(IssueRepository(dio));
});
