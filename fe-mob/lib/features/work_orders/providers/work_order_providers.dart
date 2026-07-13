import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/constants/hardcoded_worker.dart';
import '../../../repositories/worker_repository.dart';
import '../../../shared/providers/shared_providers.dart';
import '../../../models/worker.dart';

final workOrdersProvider =
    FutureProvider.autoDispose<List<WorkerAssignmentResponse>>((ref) async {
  final dio = ref.watch(dioClientProvider);
  final repo = WorkerRepository(dio);
  return repo.getAssignments(hardcodedWorkerId);
});
