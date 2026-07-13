import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';

part 'issue.freezed.dart';
part 'issue.g.dart';

@freezed
class Issue with _$Issue {
  const factory Issue({
    String? id,
    String? workerId,
    String? workerName,
    String? operationId,
    String? operationName,
    String? workOrderId,
    String? machineId,
    String? machineName,
    IssueType? type,
    IssuePriority? priority,
    IssueStatus? status,
    String? title,
    String? description,
    String? resolution,
    String? reportedAt,
    String? resolvedAt,
    String? assignedToId,
    String? assignedToName,
    String? createdAt,
  }) = _Issue;

  factory Issue.fromJson(Map<String, dynamic> json) => _$IssueFromJson(json);
}

@freezed
class IssueResponse with _$IssueResponse {
  const factory IssueResponse({
    String? id,
    String? workerId,
    String? workerName,
    String? operationId,
    String? operationName,
    String? workOrderId,
    String? machineId,
    String? machineName,
    IssueType? type,
    IssuePriority? priority,
    IssueStatus? status,
    String? title,
    String? description,
    String? resolution,
    String? reportedAt,
    String? resolvedAt,
    String? assignedToId,
    String? assignedToName,
    String? createdAt,
  }) = _IssueResponse;

  factory IssueResponse.fromJson(Map<String, dynamic> json) =>
      _$IssueResponseFromJson(json);
}

@freezed
class ReportIssueRequest with _$ReportIssueRequest {
  const factory ReportIssueRequest({
    required String workerId,
    String? operationId,
    required IssueType type,
    required IssuePriority priority,
    required String title,
    String? description,
    String? machineId,
  }) = _ReportIssueRequest;

  factory ReportIssueRequest.fromJson(Map<String, dynamic> json) =>
      _$ReportIssueRequestFromJson(json);
}

@freezed
class ReportMachineBreakdownRequest with _$ReportMachineBreakdownRequest {
  const factory ReportMachineBreakdownRequest({
    required String workerId,
    required String machineId,
    String? operationId,
    String? description,
    String? severity,
  }) = _ReportMachineBreakdownRequest;

  factory ReportMachineBreakdownRequest.fromJson(Map<String, dynamic> json) =>
      _$ReportMachineBreakdownRequestFromJson(json);
}

@freezed
class ReportQualityIssueRequest with _$ReportQualityIssueRequest {
  const factory ReportQualityIssueRequest({
    required String workerId,
    String? operationId,
    String? defectType,
    String? description,
    double? quantityAffected,
    String? severity,
    String? machineId,
  }) = _ReportQualityIssueRequest;

  factory ReportQualityIssueRequest.fromJson(Map<String, dynamic> json) =>
      _$ReportQualityIssueRequestFromJson(json);
}

@freezed
class QualityIssueResponse with _$QualityIssueResponse {
  const factory QualityIssueResponse({
    String? id,
    String? workerId,
    String? workerName,
    String? operationId,
    String? operationName,
    String? workOrderId,
    String? machineId,
    String? machineName,
    String? defectType,
    String? description,
    double? quantityAffected,
    String? severity,
    String? status,
    String? correctiveAction,
    String? reportedAt,
    String? resolvedAt,
    String? createdAt,
  }) = _QualityIssueResponse;

  factory QualityIssueResponse.fromJson(Map<String, dynamic> json) =>
      _$QualityIssueResponseFromJson(json);
}

@freezed
class UploadImageRequest with _$UploadImageRequest {
  const factory UploadImageRequest({
    required String operationId,
    required String fileName,
    required String fileType,
    int? fileSize,
    String? base64Data,
  }) = _UploadImageRequest;

  factory UploadImageRequest.fromJson(Map<String, dynamic> json) =>
      _$UploadImageRequestFromJson(json);
}
