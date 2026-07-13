import 'package:freezed_annotation/freezed_annotation.dart';

part 'routing_operation.freezed.dart';
part 'routing_operation.g.dart';

@freezed
class RoutingOperation with _$RoutingOperation {
  const factory RoutingOperation({
    String? workCenter,
    String? description,
    double? setupTime,
    double? machineTime,
    double? laborTime,
    int? sequenceNumber,
    String? status,
  }) = _RoutingOperation;

  factory RoutingOperation.fromJson(Map<String, dynamic> json) =>
      _$RoutingOperationFromJson(json);

  const RoutingOperation._();

  double get totalTime => (setupTime ?? 0) + (machineTime ?? 0) + (laborTime ?? 0);
}
