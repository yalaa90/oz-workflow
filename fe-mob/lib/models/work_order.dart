import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';

part 'work_order.freezed.dart';
part 'work_order.g.dart';

@freezed
class WorkOrder with _$WorkOrder {
  const factory WorkOrder({
    required String id,
    String? orderNumber,
    String? productName,
    String? description,
    double? quantity,
    String? unitOfMeasure,
    WorkOrderStatus? status,
    Priority? priority,
    String? plannedStartDate,
    String? plannedEndDate,
    String? actualStartDate,
    String? actualEndDate,
    String? departmentId,
    String? departmentName,
    String? stationId,
    String? stationName,
    String? supervisorId,
    String? supervisorName,
    String? materialId,
    double? requiredMaterialQuantity,
    double? allocatedMaterialQuantity,
    String? sapOrderReference,
    @Default(0) int version,
    @Default([]) List<OperationResponse> operations,
    String? createdAt,
    String? updatedAt,
  }) = _WorkOrder;

  factory WorkOrder.fromJson(Map<String, dynamic> json) =>
      _$WorkOrderFromJson(json);

  const WorkOrder._();

  double get progress {
    if (operations.isEmpty) return 0;
    final completed =
        operations.where((o) => o.status == OperationStatus.completed).length;
    return completed / operations.length;
  }

  bool get isDelayed {
    if (status == WorkOrderStatus.completed ||
        status == WorkOrderStatus.cancelled) {
      return false;
    }
    if (plannedEndDate == null) return false;
    final endDate = DateTime.tryParse(plannedEndDate!);
    if (endDate == null) return false;
    return DateTime.now().isAfter(endDate);
  }
}

@freezed
class WorkOrderListResponse with _$WorkOrderListResponse {
  const factory WorkOrderListResponse({
    required String id,
    String? orderNumber,
    String? productName,
    WorkOrderStatus? status,
    Priority? priority,
    String? plannedStartDate,
    String? plannedEndDate,
    double? quantity,
  }) = _WorkOrderListResponse;

  factory WorkOrderListResponse.fromJson(Map<String, dynamic> json) =>
      _$WorkOrderListResponseFromJson(json);
}

@freezed
class OperationResponse with _$OperationResponse {
  const factory OperationResponse({
    required String id,
    String? workOrderId,
    String? name,
    String? description,
    int? sequenceNumber,
    OperationType? operationType,
    int? plannedDurationMinutes,
    int? actualDurationMinutes,
    OperationStatus? status,
    String? machineId,
    String? machineName,
    String? workerId,
    String? workerName,
    double? quantity,
    double? defectQuantity,
    @Default(false) bool isBottleneck,
  }) = _OperationResponse;

  factory OperationResponse.fromJson(Map<String, dynamic> json) =>
      _$OperationResponseFromJson(json);
}

@freezed
class OperationExecutionDetailResponse with _$OperationExecutionDetailResponse {
  const factory OperationExecutionDetailResponse({
    String? id,
    String? operationId,
    String? workerId,
    String? workerName,
    String? machineId,
    String? machineName,
    String? startTime,
    String? endTime,
    double? quantityProduced,
    double? quantityScrapped,
    OperationExecutionStatus? status,
    String? notes,
    int? durationMinutes,
  }) = _OperationExecutionDetailResponse;

  factory OperationExecutionDetailResponse.fromJson(
          Map<String, dynamic> json) =>
      _$OperationExecutionDetailResponseFromJson(json);
}

@freezed
class WorkOrderHistoryResponse with _$WorkOrderHistoryResponse {
  const factory WorkOrderHistoryResponse({
    String? id,
    String? workOrderId,
    String? action,
    String? previousStatus,
    String? newStatus,
    String? changedBy,
    String? changedAt,
    String? comments,
  }) = _WorkOrderHistoryResponse;

  factory WorkOrderHistoryResponse.fromJson(Map<String, dynamic> json) =>
      _$WorkOrderHistoryResponseFromJson(json);
}

@freezed
class CommentResponse with _$CommentResponse {
  const factory CommentResponse({
    String? id,
    String? workOrderId,
    String? content,
    String? authorId,
    String? authorName,
    String? createdAt,
  }) = _CommentResponse;

  factory CommentResponse.fromJson(Map<String, dynamic> json) =>
      _$CommentResponseFromJson(json);
}

@freezed
class AttachmentResponse with _$AttachmentResponse {
  const factory AttachmentResponse({
    String? id,
    String? workOrderId,
    String? fileName,
    String? fileUrl,
    String? fileType,
    int? fileSize,
    String? uploadedById,
    String? uploadedByName,
    String? uploadedAt,
  }) = _AttachmentResponse;

  factory AttachmentResponse.fromJson(Map<String, dynamic> json) =>
      _$AttachmentResponseFromJson(json);
}

class CreateWorkOrderRequest {
  final String productName;
  final String? description;
  final double? quantity;
  final String? unitOfMeasure;
  final String? priority;
  final String? plannedStartDate;
  final String? plannedEndDate;
  final String? departmentId;
  final String? stationId;
  final String? supervisorId;
  final String? materialId;
  final double? requiredMaterialQuantity;
  final String? sapOrderReference;

  const CreateWorkOrderRequest({
    required this.productName,
    this.description,
    this.quantity,
    this.unitOfMeasure,
    this.priority,
    this.plannedStartDate,
    this.plannedEndDate,
    this.departmentId,
    this.stationId,
    this.supervisorId,
    this.materialId,
    this.requiredMaterialQuantity,
    this.sapOrderReference,
  });

  Map<String, dynamic> toJson() => {
        'productName': productName,
        if (description != null) 'description': description,
        if (quantity != null) 'quantity': quantity,
        if (unitOfMeasure != null) 'unitOfMeasure': unitOfMeasure,
        if (priority != null) 'priority': priority,
        if (plannedStartDate != null) 'plannedStartDate': plannedStartDate,
        if (plannedEndDate != null) 'plannedEndDate': plannedEndDate,
        if (departmentId != null) 'departmentId': departmentId,
        if (stationId != null) 'stationId': stationId,
        if (supervisorId != null) 'supervisorId': supervisorId,
        if (materialId != null) 'materialId': materialId,
        if (requiredMaterialQuantity != null)
          'requiredMaterialQuantity': requiredMaterialQuantity,
        if (sapOrderReference != null) 'sapOrderReference': sapOrderReference,
      };
}

class CreateWorkOrderResponse {
  final String id;
  final String? orderNumber;
  final String? productName;

  const CreateWorkOrderResponse({
    required this.id,
    this.orderNumber,
    this.productName,
  });

  factory CreateWorkOrderResponse.fromJson(Map<String, dynamic> json) {
    return CreateWorkOrderResponse(
      id: json['id'] as String,
      orderNumber: json['orderNumber'] as String?,
      productName: json['productName'] as String?,
    );
  }
}
