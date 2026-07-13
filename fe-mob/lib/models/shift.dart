import 'package:freezed_annotation/freezed_annotation.dart';

part 'shift.freezed.dart';
part 'shift.g.dart';

@freezed
class Shift with _$Shift {
  const factory Shift({
    String? id,
    String? name,
    String? startTime,
    String? endTime,
    @Default(true) bool isActive,
  }) = _Shift;

  factory Shift.fromJson(Map<String, dynamic> json) => _$ShiftFromJson(json);
}

@freezed
class CreateAttendanceRequest with _$CreateAttendanceRequest {
  const factory CreateAttendanceRequest({
    required String workerId,
    String? status,
    String? notes,
  }) = _CreateAttendanceRequest;

  factory CreateAttendanceRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateAttendanceRequestFromJson(json);
}
