// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WorkOrderImpl _$$WorkOrderImplFromJson(Map<String, dynamic> json) =>
    _$WorkOrderImpl(
      id: json['id'] as String,
      orderNumber: json['orderNumber'] as String?,
      productName: json['productName'] as String?,
      description: json['description'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
      unitOfMeasure: json['unitOfMeasure'] as String?,
      status: $enumDecodeNullable(_$WorkOrderStatusEnumMap, json['status']),
      priority: $enumDecodeNullable(_$PriorityEnumMap, json['priority']),
      plannedStartDate: json['plannedStartDate'] as String?,
      plannedEndDate: json['plannedEndDate'] as String?,
      actualStartDate: json['actualStartDate'] as String?,
      actualEndDate: json['actualEndDate'] as String?,
      departmentId: json['departmentId'] as String?,
      departmentName: json['departmentName'] as String?,
      stationId: json['stationId'] as String?,
      stationName: json['stationName'] as String?,
      supervisorId: json['supervisorId'] as String?,
      supervisorName: json['supervisorName'] as String?,
      materialId: json['materialId'] as String?,
      requiredMaterialQuantity:
          (json['requiredMaterialQuantity'] as num?)?.toDouble(),
      allocatedMaterialQuantity:
          (json['allocatedMaterialQuantity'] as num?)?.toDouble(),
      sapOrderReference: json['sapOrderReference'] as String?,
      version: (json['version'] as num?)?.toInt() ?? 0,
      operations: (json['operations'] as List<dynamic>?)
              ?.map(
                  (e) => OperationResponse.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$$WorkOrderImplToJson(_$WorkOrderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderNumber': instance.orderNumber,
      'productName': instance.productName,
      'description': instance.description,
      'quantity': instance.quantity,
      'unitOfMeasure': instance.unitOfMeasure,
      'status': _$WorkOrderStatusEnumMap[instance.status],
      'priority': _$PriorityEnumMap[instance.priority],
      'plannedStartDate': instance.plannedStartDate,
      'plannedEndDate': instance.plannedEndDate,
      'actualStartDate': instance.actualStartDate,
      'actualEndDate': instance.actualEndDate,
      'departmentId': instance.departmentId,
      'departmentName': instance.departmentName,
      'stationId': instance.stationId,
      'stationName': instance.stationName,
      'supervisorId': instance.supervisorId,
      'supervisorName': instance.supervisorName,
      'materialId': instance.materialId,
      'requiredMaterialQuantity': instance.requiredMaterialQuantity,
      'allocatedMaterialQuantity': instance.allocatedMaterialQuantity,
      'sapOrderReference': instance.sapOrderReference,
      'version': instance.version,
      'operations': instance.operations,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };

const _$WorkOrderStatusEnumMap = {
  WorkOrderStatus.draft: 'DRAFT',
  WorkOrderStatus.planned: 'PLANNED',
  WorkOrderStatus.scheduled: 'SCHEDULED',
  WorkOrderStatus.inProgress: 'IN_PROGRESS',
  WorkOrderStatus.onHold: 'ON_HOLD',
  WorkOrderStatus.completed: 'COMPLETED',
  WorkOrderStatus.cancelled: 'CANCELLED',
};

const _$PriorityEnumMap = {
  Priority.low: 'LOW',
  Priority.medium: 'MEDIUM',
  Priority.high: 'HIGH',
  Priority.critical: 'CRITICAL',
};

_$WorkOrderListResponseImpl _$$WorkOrderListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkOrderListResponseImpl(
      id: json['id'] as String,
      orderNumber: json['orderNumber'] as String?,
      productName: json['productName'] as String?,
      status: $enumDecodeNullable(_$WorkOrderStatusEnumMap, json['status']),
      priority: $enumDecodeNullable(_$PriorityEnumMap, json['priority']),
      plannedStartDate: json['plannedStartDate'] as String?,
      plannedEndDate: json['plannedEndDate'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$WorkOrderListResponseImplToJson(
        _$WorkOrderListResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderNumber': instance.orderNumber,
      'productName': instance.productName,
      'status': _$WorkOrderStatusEnumMap[instance.status],
      'priority': _$PriorityEnumMap[instance.priority],
      'plannedStartDate': instance.plannedStartDate,
      'plannedEndDate': instance.plannedEndDate,
      'quantity': instance.quantity,
    };

_$OperationResponseImpl _$$OperationResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$OperationResponseImpl(
      id: json['id'] as String,
      workOrderId: json['workOrderId'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      sequenceNumber: (json['sequenceNumber'] as num?)?.toInt(),
      operationType:
          $enumDecodeNullable(_$OperationTypeEnumMap, json['operationType']),
      plannedDurationMinutes: (json['plannedDurationMinutes'] as num?)?.toInt(),
      actualDurationMinutes: (json['actualDurationMinutes'] as num?)?.toInt(),
      status: $enumDecodeNullable(_$OperationStatusEnumMap, json['status']),
      machineId: json['machineId'] as String?,
      machineName: json['machineName'] as String?,
      workerId: json['workerId'] as String?,
      workerName: json['workerName'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
      defectQuantity: (json['defectQuantity'] as num?)?.toDouble(),
      isBottleneck: json['isBottleneck'] as bool? ?? false,
    );

Map<String, dynamic> _$$OperationResponseImplToJson(
        _$OperationResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workOrderId': instance.workOrderId,
      'name': instance.name,
      'description': instance.description,
      'sequenceNumber': instance.sequenceNumber,
      'operationType': _$OperationTypeEnumMap[instance.operationType],
      'plannedDurationMinutes': instance.plannedDurationMinutes,
      'actualDurationMinutes': instance.actualDurationMinutes,
      'status': _$OperationStatusEnumMap[instance.status],
      'machineId': instance.machineId,
      'machineName': instance.machineName,
      'workerId': instance.workerId,
      'workerName': instance.workerName,
      'quantity': instance.quantity,
      'defectQuantity': instance.defectQuantity,
      'isBottleneck': instance.isBottleneck,
    };

const _$OperationTypeEnumMap = {
  OperationType.cutting: 'CUTTING',
  OperationType.assembling: 'ASSEMBLING',
  OperationType.machining: 'MACHINING',
  OperationType.welding: 'WELDING',
  OperationType.painting: 'PAINTING',
  OperationType.packaging: 'PACKAGING',
  OperationType.qualityCheck: 'QUALITY_CHECK',
  OperationType.other: 'OTHER',
};

const _$OperationStatusEnumMap = {
  OperationStatus.pending: 'PENDING',
  OperationStatus.inProgress: 'IN_PROGRESS',
  OperationStatus.completed: 'COMPLETED',
  OperationStatus.onHold: 'ON_HOLD',
  OperationStatus.cancelled: 'CANCELLED',
};

_$OperationExecutionDetailResponseImpl
    _$$OperationExecutionDetailResponseImplFromJson(
            Map<String, dynamic> json) =>
        _$OperationExecutionDetailResponseImpl(
          id: json['id'] as String?,
          operationId: json['operationId'] as String?,
          workerId: json['workerId'] as String?,
          workerName: json['workerName'] as String?,
          machineId: json['machineId'] as String?,
          machineName: json['machineName'] as String?,
          startTime: json['startTime'] as String?,
          endTime: json['endTime'] as String?,
          quantityProduced: (json['quantityProduced'] as num?)?.toDouble(),
          quantityScrapped: (json['quantityScrapped'] as num?)?.toDouble(),
          status: $enumDecodeNullable(
              _$OperationExecutionStatusEnumMap, json['status']),
          notes: json['notes'] as String?,
          durationMinutes: (json['durationMinutes'] as num?)?.toInt(),
        );

Map<String, dynamic> _$$OperationExecutionDetailResponseImplToJson(
        _$OperationExecutionDetailResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'operationId': instance.operationId,
      'workerId': instance.workerId,
      'workerName': instance.workerName,
      'machineId': instance.machineId,
      'machineName': instance.machineName,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'quantityProduced': instance.quantityProduced,
      'quantityScrapped': instance.quantityScrapped,
      'status': _$OperationExecutionStatusEnumMap[instance.status],
      'notes': instance.notes,
      'durationMinutes': instance.durationMinutes,
    };

const _$OperationExecutionStatusEnumMap = {
  OperationExecutionStatus.started: 'STARTED',
  OperationExecutionStatus.paused: 'PAUSED',
  OperationExecutionStatus.completed: 'COMPLETED',
  OperationExecutionStatus.aborted: 'ABORTED',
};

_$WorkOrderHistoryResponseImpl _$$WorkOrderHistoryResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkOrderHistoryResponseImpl(
      id: json['id'] as String?,
      workOrderId: json['workOrderId'] as String?,
      action: json['action'] as String?,
      previousStatus: json['previousStatus'] as String?,
      newStatus: json['newStatus'] as String?,
      changedBy: json['changedBy'] as String?,
      changedAt: json['changedAt'] as String?,
      comments: json['comments'] as String?,
    );

Map<String, dynamic> _$$WorkOrderHistoryResponseImplToJson(
        _$WorkOrderHistoryResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workOrderId': instance.workOrderId,
      'action': instance.action,
      'previousStatus': instance.previousStatus,
      'newStatus': instance.newStatus,
      'changedBy': instance.changedBy,
      'changedAt': instance.changedAt,
      'comments': instance.comments,
    };

_$CommentResponseImpl _$$CommentResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$CommentResponseImpl(
      id: json['id'] as String?,
      workOrderId: json['workOrderId'] as String?,
      content: json['content'] as String?,
      authorId: json['authorId'] as String?,
      authorName: json['authorName'] as String?,
      createdAt: json['createdAt'] as String?,
    );

Map<String, dynamic> _$$CommentResponseImplToJson(
        _$CommentResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workOrderId': instance.workOrderId,
      'content': instance.content,
      'authorId': instance.authorId,
      'authorName': instance.authorName,
      'createdAt': instance.createdAt,
    };

_$AttachmentResponseImpl _$$AttachmentResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$AttachmentResponseImpl(
      id: json['id'] as String?,
      workOrderId: json['workOrderId'] as String?,
      fileName: json['fileName'] as String?,
      fileUrl: json['fileUrl'] as String?,
      fileType: json['fileType'] as String?,
      fileSize: (json['fileSize'] as num?)?.toInt(),
      uploadedById: json['uploadedById'] as String?,
      uploadedByName: json['uploadedByName'] as String?,
      uploadedAt: json['uploadedAt'] as String?,
    );

Map<String, dynamic> _$$AttachmentResponseImplToJson(
        _$AttachmentResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workOrderId': instance.workOrderId,
      'fileName': instance.fileName,
      'fileUrl': instance.fileUrl,
      'fileType': instance.fileType,
      'fileSize': instance.fileSize,
      'uploadedById': instance.uploadedById,
      'uploadedByName': instance.uploadedByName,
      'uploadedAt': instance.uploadedAt,
    };
