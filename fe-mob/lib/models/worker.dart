import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';

part 'worker.freezed.dart';
part 'worker.g.dart';

@freezed
class Worker with _$Worker {
  const factory Worker({
    required String id,
    required String employeeId,
    required String firstName,
    required String lastName,
    String? email,
    String? departmentId,
    String? departmentName,
    required WorkerRole role,
    String? shiftId,
    String? shiftName,
    @Default([]) List<String> skills,
    @Default(true) bool isActive,
  }) = _Worker;

  factory Worker.fromJson(Map<String, dynamic> json) => _$WorkerFromJson(json);

  const Worker._();

  String get fullName => '$firstName $lastName';

  String get initials {
    final f = firstName.isNotEmpty ? firstName[0] : '';
    final l = lastName.isNotEmpty ? lastName[0] : '';
    return '$f$l'.toUpperCase();
  }
}

@freezed
class WorkerAssignmentResponse with _$WorkerAssignmentResponse {
  const factory WorkerAssignmentResponse({
    required String id,
    required String workerId,
    String? workerName,
    required String workOrderId,
    String? workOrderNumber,
    String? productName,
    String? operationId,
    String? operationName,
    required String status,
    String? assignedAt,
    String? startedAt,
    String? completedAt,
    String? notes,
  }) = _WorkerAssignmentResponse;

  factory WorkerAssignmentResponse.fromJson(Map<String, dynamic> json) =>
      _$WorkerAssignmentResponseFromJson(json);
}

@freezed
class WorkerDashboardResponse with _$WorkerDashboardResponse {
  const factory WorkerDashboardResponse({
    required String workerId,
    String? workerName,
    String? currentShift,
    CurrentWorkOrderInfo? currentWorkOrder,
    CurrentOperationInfo? currentOperation,
    @Default([]) List<WorkerAssignmentResponse> assignedWorkOrders,
    DailyPerformanceInfo? dailyPerformance,
    @Default(0) int openIssues,
    @Default(0) int todayCompletedOperations,
  }) = _WorkerDashboardResponse;

  factory WorkerDashboardResponse.fromJson(Map<String, dynamic> json) =>
      _$WorkerDashboardResponseFromJson(json);
}

@freezed
class CurrentWorkOrderInfo with _$CurrentWorkOrderInfo {
  const factory CurrentWorkOrderInfo({
    String? workOrderId,
    String? orderNumber,
    String? productName,
    String? status,
    @Default(0) int totalOperations,
    @Default(0) int completedOperations,
  }) = _CurrentWorkOrderInfo;

  factory CurrentWorkOrderInfo.fromJson(Map<String, dynamic> json) =>
      _$CurrentWorkOrderInfoFromJson(json);
}

@freezed
class CurrentOperationInfo with _$CurrentOperationInfo {
  const factory CurrentOperationInfo({
    String? operationId,
    String? name,
    String? workOrderNumber,
    String? machineName,
    int? plannedDurationMinutes,
    String? startedAt,
    String? executionStatus,
  }) = _CurrentOperationInfo;

  factory CurrentOperationInfo.fromJson(Map<String, dynamic> json) =>
      _$CurrentOperationInfoFromJson(json);
}

@freezed
class DailyPerformanceInfo with _$DailyPerformanceInfo {
  const factory DailyPerformanceInfo({
    @Default(0) int operationsCompleted,
    @Default(0) int totalQuantityProduced,
    @Default(0.0) double efficiency,
    @Default(0) int totalActiveMinutes,
  }) = _DailyPerformanceInfo;

  factory DailyPerformanceInfo.fromJson(Map<String, dynamic> json) =>
      _$DailyPerformanceInfoFromJson(json);
}

@freezed
class ShiftInfoResponse with _$ShiftInfoResponse {
  const factory ShiftInfoResponse({
    String? shiftId,
    String? shiftName,
    String? startTime,
    String? endTime,
    @Default(false) bool isCurrentlyWorking,
    String? workerShiftId,
  }) = _ShiftInfoResponse;

  factory ShiftInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$ShiftInfoResponseFromJson(json);
}

@freezed
class DailyPerformanceResponse with _$DailyPerformanceResponse {
  const factory DailyPerformanceResponse({
    String? workerId,
    String? workerName,
    String? date,
    @Default(0) int operationsStarted,
    @Default(0) int operationsCompleted,
    @Default(0) int operationsPaused,
    @Default(0) int totalQuantityProduced,
    @Default(0) int totalQuantityScrapped,
    @Default(0.0) double efficiency,
    @Default(0) int totalActiveMinutes,
    @Default(0) int totalIdleMinutes,
    @Default(0) int issuesReported,
  }) = _DailyPerformanceResponse;

  factory DailyPerformanceResponse.fromJson(Map<String, dynamic> json) =>
      _$DailyPerformanceResponseFromJson(json);
}

@freezed
class AttendanceResponse with _$AttendanceResponse {
  const factory AttendanceResponse({
    String? id,
    String? workerId,
    String? date,
    String? shiftId,
    String? shiftName,
    String? status,
    String? clockIn,
    String? clockOut,
    String? notes,
  }) = _AttendanceResponse;

  factory AttendanceResponse.fromJson(Map<String, dynamic> json) =>
      _$AttendanceResponseFromJson(json);
}
