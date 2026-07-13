import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/env_config.dart';

const String hardcodedWorkerId = 'c98c147e-686e-4194-9d0c-53ece2f0a848';
const String hardcodedWorkerEmployeeId = 'EMP004';
const String hardcodedStationId = 'CUTTING';
const String hardcodedStationName = 'Cutting Station';
const String hardcodedWorkerName = 'Ahmed Operator';
const String hardcodedShiftName = 'Morning Shift';

final envConfigProvider = Provider<EnvConfig>((ref) {
  return EnvConfig.dev;
});

final currentWorkerIdProvider = Provider<String>((ref) {
  return hardcodedWorkerId;
});
