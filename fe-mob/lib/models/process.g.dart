// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'process.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StartOperationRequestImpl _$$StartOperationRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$StartOperationRequestImpl(
      workerId: json['workerId'] as String,
      machineId: json['machineId'] as String?,
    );

Map<String, dynamic> _$$StartOperationRequestImplToJson(
        _$StartOperationRequestImpl instance) =>
    <String, dynamic>{
      'workerId': instance.workerId,
      'machineId': instance.machineId,
    };

_$PauseOperationRequestImpl _$$PauseOperationRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$PauseOperationRequestImpl(
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$$PauseOperationRequestImplToJson(
        _$PauseOperationRequestImpl instance) =>
    <String, dynamic>{
      'reason': instance.reason,
    };

_$FinishOperationRequestImpl _$$FinishOperationRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$FinishOperationRequestImpl(
      quantityProduced: (json['quantityProduced'] as num?)?.toDouble(),
      quantityScrapped: (json['quantityScrapped'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$FinishOperationRequestImplToJson(
        _$FinishOperationRequestImpl instance) =>
    <String, dynamic>{
      'quantityProduced': instance.quantityProduced,
      'quantityScrapped': instance.quantityScrapped,
      'notes': instance.notes,
    };

_$ScanBarcodeRequestImpl _$$ScanBarcodeRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$ScanBarcodeRequestImpl(
      workerId: json['workerId'] as String,
      barcode: json['barcode'] as String,
      operationId: json['operationId'] as String?,
    );

Map<String, dynamic> _$$ScanBarcodeRequestImplToJson(
        _$ScanBarcodeRequestImpl instance) =>
    <String, dynamic>{
      'workerId': instance.workerId,
      'barcode': instance.barcode,
      'operationId': instance.operationId,
    };

_$ScanQrRequestImpl _$$ScanQrRequestImplFromJson(Map<String, dynamic> json) =>
    _$ScanQrRequestImpl(
      workerId: json['workerId'] as String,
      qrData: json['qrData'] as String,
      operationId: json['operationId'] as String?,
    );

Map<String, dynamic> _$$ScanQrRequestImplToJson(_$ScanQrRequestImpl instance) =>
    <String, dynamic>{
      'workerId': instance.workerId,
      'qrData': instance.qrData,
      'operationId': instance.operationId,
    };

_$ScanResultResponseImpl _$$ScanResultResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ScanResultResponseImpl(
      valid: json['valid'] as bool? ?? false,
      operationId: json['operationId'] as String?,
      operationName: json['operationName'] as String?,
      workOrderNumber: json['workOrderNumber'] as String?,
      productName: json['productName'] as String?,
      message: json['message'] as String?,
      scannedAt: json['scannedAt'] as String?,
    );

Map<String, dynamic> _$$ScanResultResponseImplToJson(
        _$ScanResultResponseImpl instance) =>
    <String, dynamic>{
      'valid': instance.valid,
      'operationId': instance.operationId,
      'operationName': instance.operationName,
      'workOrderNumber': instance.workOrderNumber,
      'productName': instance.productName,
      'message': instance.message,
      'scannedAt': instance.scannedAt,
    };

_$WorkInstructionResponseImpl _$$WorkInstructionResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkInstructionResponseImpl(
      operationId: json['operationId'] as String?,
      operationName: json['operationName'] as String?,
      operationType: json['operationType'] as String?,
      description: json['description'] as String?,
      steps:
          (json['steps'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      safetyNotes: json['safetyNotes'] as String?,
      qualityRequirements: json['qualityRequirements'] as String?,
      attachments: (json['attachments'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$WorkInstructionResponseImplToJson(
        _$WorkInstructionResponseImpl instance) =>
    <String, dynamic>{
      'operationId': instance.operationId,
      'operationName': instance.operationName,
      'operationType': instance.operationType,
      'description': instance.description,
      'steps': instance.steps,
      'safetyNotes': instance.safetyNotes,
      'qualityRequirements': instance.qualityRequirements,
      'attachments': instance.attachments,
    };

_$SubmitOperatorNoteRequestImpl _$$SubmitOperatorNoteRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$SubmitOperatorNoteRequestImpl(
      operationId: json['operationId'] as String,
      content: json['content'] as String,
    );

Map<String, dynamic> _$$SubmitOperatorNoteRequestImplToJson(
        _$SubmitOperatorNoteRequestImpl instance) =>
    <String, dynamic>{
      'operationId': instance.operationId,
      'content': instance.content,
    };
