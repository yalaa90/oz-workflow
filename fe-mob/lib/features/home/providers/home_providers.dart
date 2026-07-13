import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/constants/hardcoded_worker.dart';
import '../../../repositories/worker_repository.dart';
import '../../../models/worker.dart';
import '../../../shared/providers/shared_providers.dart';

final workerRepositoryProvider = Provider<WorkerRepository>((ref) {
  return WorkerRepository(ref.watch(dioClientProvider));
});

final shiftInfoProvider =
    FutureProvider.autoDispose<ShiftInfoResponse>((ref) async {
  final repo = ref.watch(workerRepositoryProvider);
  return repo.getShiftInfo(hardcodedWorkerId);
});
