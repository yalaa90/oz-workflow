// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issue.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IssueImpl _$$IssueImplFromJson(Map<String, dynamic> json) => _$IssueImpl(
      id: json['id'] as String?,
      workerId: json['workerId'] as String?,
      workerName: json['workerName'] as String?,
      operationId: json['operationId'] as String?,
      operationName: json['operationName'] as String?,
      workOrderId: json['workOrderId'] as String?,
      machineId: json['machineId'] as String?,
      machineName: json['machineName'] as String?,
      type: $enumDecodeNullable(_$IssueTypeEnumMap, json['type']),
      priority: $enumDecodeNullable(_$IssuePriorityEnumMap, json['priority']),
      status: $enumDecodeNullable(_$IssueStatusEnumMap, json['status']),
      title: json['title'] as String?,
      description: json['description'] as String?,
      resolution: json['resolution'] as String?,
      reportedAt: json['reportedAt'] as String?,
      resolvedAt: json['resolvedAt'] as String?,
      assignedToId: json['assignedToId'] as String?,
      assignedToName: json['assignedToName'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$$IssueImplToJson(_$IssueImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workerId': instance.workerId,
      'workerName': instance.workerName,
      'operationId': instance.operationId,
      'operationName': instance.operationName,
      'workOrderId': instance.workOrderId,
      'machineId': instance.machineId,
      'machineName': instance.machineName,
      'type': _$IssueTypeEnumMap[instance.type],
      'priority': _$IssuePriorityEnumMap[instance.priority],
      'status': _$IssueStatusEnumMap[instance.status],
      'title': instance.title,
      'description': instance.description,
      'resolution': instance.resolution,
      'reportedAt': instance.reportedAt,
      'resolvedAt': instance.resolvedAt,
      'assignedToId': instance.assignedToId,
      'assignedToName': instance.assignedToName,
      'createdAt': instance.createdAt,
    };

const _$IssueTypeEnumMap = {
  IssueType.equipment: 'EQUIPMENT',
  IssueType.material: 'MATERIAL',
  IssueType.safety: 'SAFETY',
  IssueType.process: 'PROCESS',
  IssueType.quality: 'QUALITY',
  IssueType.environment: 'ENVIRONMENT',
  IssueType.other: 'OTHER',
};

const _$IssuePriorityEnumMap = {
  IssuePriority.low: 'LOW',
  IssuePriority.medium: 'MEDIUM',
  IssuePriority.high: 'HIGH',
  IssuePriority.critical: 'CRITICAL',
};

const _$IssueStatusEnumMap = {
  IssueStatus.open: 'OPEN',
  IssueStatus.inProgress: 'IN_PROGRESS',
  IssueStatus.resolved: 'RESOLVED',
  IssueStatus.closed: 'CLOSED',
};

_$IssueResponseImpl _$$IssueResponseImplFromJson(Map<String, dynamic> json) =>
    _$IssueResponseImpl(
      id: json['id'] as String?,
      workerId: json['workerId'] as String?,
      workerName: json['workerName'] as String?,
      operationId: json['operationId'] as String?,
      operationName: json['operationName'] as String?,
      workOrderId: json['workOrderId'] as String?,
      machineId: json['machineId'] as String?,
      machineName: json['machineName'] as String?,
      type: $enumDecodeNullable(_$IssueTypeEnumMap, json['type']),
      priority: $enumDecodeNullable(_$IssuePriorityEnumMap, json['priority']),
      status: $enumDecodeNullable(_$IssueStatusEnumMap, json['status']),
      title: json['title'] as String?,
      description: json['description'] as String?,
      resolution: json['resolution'] as String?,
      reportedAt: json['reportedAt'] as String?,
      resolvedAt: json['resolvedAt'] as String?,
      assignedToId: json['assignedToId'] as String?,
      assignedToName: json['assignedToName'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$$IssueResponseImplToJson(_$IssueResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workerId': instance.workerId,
      'workerName': instance.workerName,
      'operationId': instance.operationId,
      'operationName': instance.operationName,
      'workOrderId': instance.workOrderId,
      'machineId': instance.machineId,
      'machineName': instance.machineName,
      'type': _$IssueTypeEnumMap[instance.type],
      'priority': _$IssuePriorityEnumMap[instance.priority],
      'status': _$IssueStatusEnumMap[instance.status],
      'title': instance.title,
      'description': instance.description,
      'resolution': instance.resolution,
      'reportedAt': instance.reportedAt,
      'resolvedAt': instance.resolvedAt,
      'assignedToId': instance.assignedToId,
      'assignedToName': instance.assignedToName,
      'createdAt': instance.createdAt,
    };

_$ReportIssueRequestImpl _$$ReportIssueRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$ReportIssueRequestImpl(
      workerId: json['workerId'] as String,
      operationId: json['operationId'] as String?,
      type: $enumDecode(_$IssueTypeEnumMap, json['type']),
      priority: $enumDecode(_$IssuePriorityEnumMap, json['priority']),
      title: json['title'] as String,
      description: json['description'] as String?,
      machineId: json['machineId'] as String?,
    );

Map<String, dynamic> _$$ReportIssueRequestImplToJson(
        _$ReportIssueRequestImpl instance) =>
    <String, dynamic>{
      'workerId': instance.workerId,
      'operationId': instance.operationId,
      'type': _$IssueTypeEnumMap[instance.type]!,
      'priority': _$IssuePriorityEnumMap[instance.priority]!,
      'title': instance.title,
      'description': instance.description,
      'machineId': instance.machineId,
    };

_$ReportMachineBreakdownRequestImpl
    _$$ReportMachineBreakdownRequestImplFromJson(Map<String, dynamic> json) =>
        _$ReportMachineBreakdownRequestImpl(
          workerId: json['workerId'] as String,
          machineId: json['machineId'] as String,
          operationId: json['operationId'] as String?,
          description: json['description'] as String?,
          severity: json['severity'] as String?,
        );

Map<String, dynamic> _$$ReportMachineBreakdownRequestImplToJson(
        _$ReportMachineBreakdownRequestImpl instance) =>
    <String, dynamic>{
      'workerId': instance.workerId,
      'machineId': instance.machineId,
      'operationId': instance.operationId,
      'description': instance.description,
      'severity': instance.severity,
    };

_$ReportQualityIssueRequestImpl _$$ReportQualityIssueRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$ReportQualityIssueRequestImpl(
      workerId: json['workerId'] as String,
      operationId: json['operationId'] as String?,
      defectType: json['defectType'] as String?,
      description: json['description'] as String?,
      quantityAffected: (json['quantityAffected'] as num?)?.toDouble(),
      severity: json['severity'] as String?,
      machineId: json['machineId'] as String?,
    );

Map<String, dynamic> _$$ReportQualityIssueRequestImplToJson(
        _$ReportQualityIssueRequestImpl instance) =>
    <String, dynamic>{
      'workerId': instance.workerId,
      'operationId': instance.operationId,
      'defectType': instance.defectType,
      'description': instance.description,
      'quantityAffected': instance.quantityAffected,
      'severity': instance.severity,
      'machineId': instance.machineId,
    };

_$QualityIssueResponseImpl _$$QualityIssueResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$QualityIssueResponseImpl(
      id: json['id'] as String?,
      workerId: json['workerId'] as String?,
      workerName: json['workerName'] as String?,
      operationId: json['operationId'] as String?,
      operationName: json['operationName'] as String?,
      workOrderId: json['workOrderId'] as String?,
      machineId: json['machineId'] as String?,
      machineName: json['machineName'] as String?,
      defectType: json['defectType'] as String?,
      description: json['description'] as String?,
      quantityAffected: (json['quantityAffected'] as num?)?.toDouble(),
      severity: json['severity'] as String?,
      status: json['status'] as String?,
      correctiveAction: json['correctiveAction'] as String?,
      reportedAt: json['reportedAt'] as String?,
      resolvedAt: json['resolvedAt'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$$QualityIssueResponseImplToJson(
        _$QualityIssueResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workerId': instance.workerId,
      'workerName': instance.workerName,
      'operationId': instance.operationId,
      'operationName': instance.operationName,
      'workOrderId': instance.workOrderId,
      'machineId': instance.machineId,
      'machineName': instance.machineName,
      'defectType': instance.defectType,
      'description': instance.description,
      'quantityAffected': instance.quantityAffected,
      'severity': instance.severity,
      'status': instance.status,
      'correctiveAction': instance.correctiveAction,
      'reportedAt': instance.reportedAt,
      'resolvedAt': instance.resolvedAt,
      'createdAt': instance.createdAt,
    };

_$UploadImageRequestImpl _$$UploadImageRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$UploadImageRequestImpl(
      operationId: json['operationId'] as String,
      fileName: json['fileName'] as String,
      fileType: json['fileType'] as String,
      fileSize: (json['fileSize'] as num?)?.toInt(),
      base64Data: json['base64Data'] as String?,
    );

Map<String, dynamic> _$$UploadImageRequestImplToJson(
        _$UploadImageRequestImpl instance) =>
    <String, dynamic>{
      'operationId': instance.operationId,
      'fileName': instance.fileName,
      'fileType': instance.fileType,
      'fileSize': instance.fileSize,
      'base64Data': instance.base64Data,
    };
