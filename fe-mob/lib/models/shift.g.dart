// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shift.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ShiftImpl _$$ShiftImplFromJson(Map<String, dynamic> json) => _$ShiftImpl(
      id: json['id'] as String?,
      name: json['name'] as String?,
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$$ShiftImplToJson(_$ShiftImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'isActive': instance.isActive,
    };

_$CreateAttendanceRequestImpl _$$CreateAttendanceRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$CreateAttendanceRequestImpl(
      workerId: json['workerId'] as String,
      status: json['status'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$CreateAttendanceRequestImplToJson(
        _$CreateAttendanceRequestImpl instance) =>
    <String, dynamic>{
      'workerId': instance.workerId,
      'status': instance.status,
      'notes': instance.notes,
    };
