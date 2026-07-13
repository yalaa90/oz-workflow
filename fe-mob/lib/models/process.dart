import 'package:freezed_annotation/freezed_annotation.dart';

part 'process.freezed.dart';
part 'process.g.dart';

@freezed
class StartOperationRequest with _$StartOperationRequest {
  const factory StartOperationRequest({
    required String workerId,
    String? machineId,
  }) = _StartOperationRequest;

  factory StartOperationRequest.fromJson(Map<String, dynamic> json) =>
      _$StartOperationRequestFromJson(json);
}

@freezed
class PauseOperationRequest with _$PauseOperationRequest {
  const factory PauseOperationRequest({
    String? reason,
  }) = _PauseOperationRequest;

  factory PauseOperationRequest.fromJson(Map<String, dynamic> json) =>
      _$PauseOperationRequestFromJson(json);
}

@freezed
class FinishOperationRequest with _$FinishOperationRequest {
  const factory FinishOperationRequest({
    double? quantityProduced,
    double? quantityScrapped,
    String? notes,
  }) = _FinishOperationRequest;

  factory FinishOperationRequest.fromJson(Map<String, dynamic> json) =>
      _$FinishOperationRequestFromJson(json);
}

@freezed
class ScanBarcodeRequest with _$ScanBarcodeRequest {
  const factory ScanBarcodeRequest({
    required String workerId,
    required String barcode,
    String? operationId,
  }) = _ScanBarcodeRequest;

  factory ScanBarcodeRequest.fromJson(Map<String, dynamic> json) =>
      _$ScanBarcodeRequestFromJson(json);
}

@freezed
class ScanQrRequest with _$ScanQrRequest {
  const factory ScanQrRequest({
    required String workerId,
    required String qrData,
    String? operationId,
  }) = _ScanQrRequest;

  factory ScanQrRequest.fromJson(Map<String, dynamic> json) =>
      _$ScanQrRequestFromJson(json);
}

@freezed
class ScanResultResponse with _$ScanResultResponse {
  const factory ScanResultResponse({
    @Default(false) bool valid,
    String? operationId,
    String? operationName,
    String? workOrderNumber,
    String? productName,
    String? message,
    String? scannedAt,
  }) = _ScanResultResponse;

  factory ScanResultResponse.fromJson(Map<String, dynamic> json) =>
      _$ScanResultResponseFromJson(json);
}

@freezed
class WorkInstructionResponse with _$WorkInstructionResponse {
  const factory WorkInstructionResponse({
    String? operationId,
    String? operationName,
    String? operationType,
    String? description,
    @Default([]) List<String> steps,
    String? safetyNotes,
    String? qualityRequirements,
    @Default([]) List<String> attachments,
  }) = _WorkInstructionResponse;

  factory WorkInstructionResponse.fromJson(Map<String, dynamic> json) =>
      _$WorkInstructionResponseFromJson(json);
}

@freezed
class SubmitOperatorNoteRequest with _$SubmitOperatorNoteRequest {
  const factory SubmitOperatorNoteRequest({
    required String operationId,
    required String content,
  }) = _SubmitOperatorNoteRequest;

  factory SubmitOperatorNoteRequest.fromJson(Map<String, dynamic> json) =>
      _$SubmitOperatorNoteRequestFromJson(json);
}
