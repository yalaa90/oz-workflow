// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worker.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkerImpl _$$WorkerImplFromJson(Map<String, dynamic> json) => _$WorkerImpl(
      id: json['id'] as String,
      employeeId: json['employeeId'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String?,
      departmentId: json['departmentId'] as String?,
      departmentName: json['departmentName'] as String?,
      role: $enumDecode(_$WorkerRoleEnumMap, json['role']),
      shiftId: json['shiftId'] as String?,
      shiftName: json['shiftName'] as String?,
      skills: (json['skills'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$$WorkerImplToJson(_$WorkerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'departmentId': instance.departmentId,
      'departmentName': instance.departmentName,
      'role': _$WorkerRoleEnumMap[instance.role]!,
      'shiftId': instance.shiftId,
      'shiftName': instance.shiftName,
      'skills': instance.skills,
      'isActive': instance.isActive,
    };

const _$WorkerRoleEnumMap = {
  WorkerRole.operator: 'OPERATOR',
  WorkerRole.supervisor: 'SUPERVISOR',
  WorkerRole.technician: 'TECHNICIAN',
  WorkerRole.qualityInspector: 'QUALITY_INSPECTOR',
  WorkerRole.maintenanceEngineer: 'MAINTENANCE_ENGINEER',
};

_$WorkerAssignmentResponseImpl _$$WorkerAssignmentResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkerAssignmentResponseImpl(
      id: json['id'] as String,
      workerId: json['workerId'] as String,
      workerName: json['workerName'] as String?,
      workOrderId: json['workOrderId'] as String,
      workOrderNumber: json['workOrderNumber'] as String?,
      productName: json['productName'] as String?,
      operationId: json['operationId'] as String?,
      operationName: json['operationName'] as String?,
      status: json['status'] as String,
      assignedAt: json['assignedAt'] as String?,
      startedAt: json['startedAt'] as String?,
      completedAt: json['completedAt'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$WorkerAssignmentResponseImplToJson(
        _$WorkerAssignmentResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workerId': instance.workerId,
      'workerName': instance.workerName,
      'workOrderId': instance.workOrderId,
      'workOrderNumber': instance.workOrderNumber,
      'productName': instance.productName,
      'operationId': instance.operationId,
      'operationName': instance.operationName,
      'status': instance.status,
      'assignedAt': instance.assignedAt,
      'startedAt': instance.startedAt,
      'completedAt': instance.completedAt,
      'notes': instance.notes,
    };

_$WorkerDashboardResponseImpl _$$WorkerDashboardResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkerDashboardResponseImpl(
      workerId: json['workerId'] as String,
      workerName: json['workerName'] as String?,
      currentShift: json['currentShift'] as String?,
      currentWorkOrder: json['currentWorkOrder'] == null
          ? null
          : CurrentWorkOrderInfo.fromJson(
              json['currentWorkOrder'] as Map<String, dynamic>),
      currentOperation: json['currentOperation'] == null
          ? null
          : CurrentOperationInfo.fromJson(
              json['currentOperation'] as Map<String, dynamic>),
      assignedWorkOrders: (json['assignedWorkOrders'] as List<dynamic>?)
              ?.map((e) =>
                  WorkerAssignmentResponse.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      dailyPerformance: json['dailyPerformance'] == null
          ? null
          : DailyPerformanceInfo.fromJson(
              json['dailyPerformance'] as Map<String, dynamic>),
      openIssues: (json['openIssues'] as num?)?.toInt() ?? 0,
      todayCompletedOperations:
          (json['todayCompletedOperations'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$WorkerDashboardResponseImplToJson(
        _$WorkerDashboardResponseImpl instance) =>
    <String, dynamic>{
      'workerId': instance.workerId,
      'workerName': instance.workerName,
      'currentShift': instance.currentShift,
      'currentWorkOrder': instance.currentWorkOrder,
      'currentOperation': instance.currentOperation,
      'assignedWorkOrders': instance.assignedWorkOrders,
      'dailyPerformance': instance.dailyPerformance,
      'openIssues': instance.openIssues,
      'todayCompletedOperations': instance.todayCompletedOperations,
    };

_$CurrentWorkOrderInfoImpl _$$CurrentWorkOrderInfoImplFromJson(
        Map<String, dynamic> json) =>
    _$CurrentWorkOrderInfoImpl(
      workOrderId: json['workOrderId'] as String?,
      orderNumber: json['orderNumber'] as String?,
      productName: json['productName'] as String?,
      status: json['status'] as String?,
      totalOperations: (json['totalOperations'] as num?)?.toInt() ?? 0,
      completedOperations: (json['completedOperations'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CurrentWorkOrderInfoImplToJson(
        _$CurrentWorkOrderInfoImpl instance) =>
    <String, dynamic>{
      'workOrderId': instance.workOrderId,
      'orderNumber': instance.orderNumber,
      'productName': instance.productName,
      'status': instance.status,
      'totalOperations': instance.totalOperations,
      'completedOperations': instance.completedOperations,
    };

_$CurrentOperationInfoImpl _$$CurrentOperationInfoImplFromJson(
        Map<String, dynamic> json) =>
    _$CurrentOperationInfoImpl(
      operationId: json['operationId'] as String?,
      name: json['name'] as String?,
      workOrderNumber: json['workOrderNumber'] as String?,
      machineName: json['machineName'] as String?,
      plannedDurationMinutes: (json['plannedDurationMinutes'] as num?)?.toInt(),
      startedAt: json['startedAt'] as String?,
      executionStatus: json['executionStatus'] as String?,
    );

Map<String, dynamic> _$$CurrentOperationInfoImplToJson(
        _$CurrentOperationInfoImpl instance) =>
    <String, dynamic>{
      'operationId': instance.operationId,
      'name': instance.name,
      'workOrderNumber': instance.workOrderNumber,
      'machineName': instance.machineName,
      'plannedDurationMinutes': instance.plannedDurationMinutes,
      'startedAt': instance.startedAt,
      'executionStatus': instance.executionStatus,
    };

_$DailyPerformanceInfoImpl _$$DailyPerformanceInfoImplFromJson(
        Map<String, dynamic> json) =>
    _$DailyPerformanceInfoImpl(
      operationsCompleted: (json['operationsCompleted'] as num?)?.toInt() ?? 0,
      totalQuantityProduced:
          (json['totalQuantityProduced'] as num?)?.toInt() ?? 0,
      efficiency: (json['efficiency'] as num?)?.toDouble() ?? 0.0,
      totalActiveMinutes: (json['totalActiveMinutes'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$DailyPerformanceInfoImplToJson(
        _$DailyPerformanceInfoImpl instance) =>
    <String, dynamic>{
      'operationsCompleted': instance.operationsCompleted,
      'totalQuantityProduced': instance.totalQuantityProduced,
      'efficiency': instance.efficiency,
      'totalActiveMinutes': instance.totalActiveMinutes,
    };

_$ShiftInfoResponseImpl _$$ShiftInfoResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ShiftInfoResponseImpl(
      shiftId: json['shiftId'] as String?,
      shiftName: json['shiftName'] as String?,
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
      isCurrentlyWorking: json['isCurrentlyWorking'] as bool? ?? false,
      workerShiftId: json['workerShiftId'] as String?,
    );

Map<String, dynamic> _$$ShiftInfoResponseImplToJson(
        _$ShiftInfoResponseImpl instance) =>
    <String, dynamic>{
      'shiftId': instance.shiftId,
      'shiftName': instance.shiftName,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'isCurrentlyWorking': instance.isCurrentlyWorking,
      'workerShiftId': instance.workerShiftId,
    };

_$DailyPerformanceResponseImpl _$$DailyPerformanceResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$DailyPerformanceResponseImpl(
      workerId: json['workerId'] as String?,
      workerName: json['workerName'] as String?,
      date: json['date'] as String?,
      operationsStarted: (json['operationsStarted'] as num?)?.toInt() ?? 0,
      operationsCompleted: (json['operationsCompleted'] as num?)?.toInt() ?? 0,
      operationsPaused: (json['operationsPaused'] as num?)?.toInt() ?? 0,
      totalQuantityProduced:
          (json['totalQuantityProduced'] as num?)?.toInt() ?? 0,
      totalQuantityScrapped:
          (json['totalQuantityScrapped'] as num?)?.toInt() ?? 0,
      efficiency: (json['efficiency'] as num?)?.toDouble() ?? 0.0,
      totalActiveMinutes: (json['totalActiveMinutes'] as num?)?.toInt() ?? 0,
      totalIdleMinutes: (json['totalIdleMinutes'] as num?)?.toInt() ?? 0,
      issuesReported: (json['issuesReported'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$DailyPerformanceResponseImplToJson(
        _$DailyPerformanceResponseImpl instance) =>
    <String, dynamic>{
      'workerId': instance.workerId,
      'workerName': instance.workerName,
      'date': instance.date,
      'operationsStarted': instance.operationsStarted,
      'operationsCompleted': instance.operationsCompleted,
      'operationsPaused': instance.operationsPaused,
      'totalQuantityProduced': instance.totalQuantityProduced,
      'totalQuantityScrapped': instance.totalQuantityScrapped,
      'efficiency': instance.efficiency,
      'totalActiveMinutes': instance.totalActiveMinutes,
      'totalIdleMinutes': instance.totalIdleMinutes,
      'issuesReported': instance.issuesReported,
    };

_$AttendanceResponseImpl _$$AttendanceResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$AttendanceResponseImpl(
      id: json['id'] as String?,
      workerId: json['workerId'] as String?,
      date: json['date'] as String?,
      shiftId: json['shiftId'] as String?,
      shiftName: json['shiftName'] as String?,
      status: json['status'] as String?,
      clockIn: json['clockIn'] as String?,
      clockOut: json['clockOut'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$AttendanceResponseImplToJson(
        _$AttendanceResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workerId': instance.workerId,
      'date': instance.date,
      'shiftId': instance.shiftId,
      'shiftName': instance.shiftName,
      'status': instance.status,
      'clockIn': instance.clockIn,
      'clockOut': instance.clockOut,
      'notes': instance.notes,
    };
