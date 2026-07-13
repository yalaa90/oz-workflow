// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routing_operation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoutingOperationImpl _$$RoutingOperationImplFromJson(
        Map<String, dynamic> json) =>
    _$RoutingOperationImpl(
      workCenter: json['workCenter'] as String?,
      description: json['description'] as String?,
      setupTime: (json['setupTime'] as num?)?.toDouble(),
      machineTime: (json['machineTime'] as num?)?.toDouble(),
      laborTime: (json['laborTime'] as num?)?.toDouble(),
      sequenceNumber: (json['sequenceNumber'] as num?)?.toInt(),
      status: json['status'] as String?,
    );

Map<String, dynamic> _$$RoutingOperationImplToJson(
        _$RoutingOperationImpl instance) =>
    <String, dynamic>{
      'workCenter': instance.workCenter,
      'description': instance.description,
      'setupTime': instance.setupTime,
      'machineTime': instance.machineTime,
      'laborTime': instance.laborTime,
      'sequenceNumber': instance.sequenceNumber,
      'status': instance.status,
    };
