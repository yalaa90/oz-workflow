import '../core/network/dio_client.dart';
import '../core/constants/api_paths.dart';
import '../models/work_order.dart';
import '../models/process.dart';

class WorkOrderRepository {
  final DioClient _dio;

  WorkOrderRepository(this._dio);

  Future<CreateWorkOrderResponse> createWorkOrder(
    CreateWorkOrderRequest request,
  ) async {
    final response = await _dio.post(
      ApiPaths.workOrders,
      data: request.toJson(),
    );
    return CreateWorkOrderResponse.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  Future<WorkOrder?> getWorkOrder(String id) async {
    try {
      final response = await _dio.get(ApiPaths.workOrderDetail(id));
      return WorkOrder.fromJson(response.data as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<OperationExecutionDetailResponse> startOperation(
    String operationId, {
    required String workerId,
    String? machineId,
  }) async {
    final response = await _dio.post(
      ApiPaths.startOperation(operationId),
      data: StartOperationRequest(
        workerId: workerId,
        machineId: machineId,
      ).toJson(),
    );
    return OperationExecutionDetailResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<OperationExecutionDetailResponse> pauseOperation(
    String operationId, {
    String? reason,
  }) async {
    final response = await _dio.post(
      ApiPaths.pauseOperation(operationId),
      data: PauseOperationRequest(reason: reason).toJson(),
    );
    return OperationExecutionDetailResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<OperationExecutionDetailResponse> resumeOperation(
    String operationId, {
    required String workerId,
  }) async {
    final response = await _dio.post(
      ApiPaths.resumeOperation(operationId),
      queryParameters: {'workerId': workerId},
    );
    return OperationExecutionDetailResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<OperationExecutionDetailResponse> finishOperation(
    String operationId, {
    double? quantityProduced,
    double? quantityScrapped,
    String? notes,
  }) async {
    final response = await _dio.post(
      ApiPaths.finishOperation(operationId),
      data: FinishOperationRequest(
        quantityProduced: quantityProduced,
        quantityScrapped: quantityScrapped,
        notes: notes,
      ).toJson(),
    );
    return OperationExecutionDetailResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<ScanResultResponse> scanBarcode(
    String operationId, {
    required String workerId,
    required String barcode,
  }) async {
    final response = await _dio.post(
      ApiPaths.scanBarcode(operationId),
      data: ScanBarcodeRequest(
        workerId: workerId,
        barcode: barcode,
        operationId: operationId,
      ).toJson(),
    );
    return ScanResultResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<WorkInstructionResponse> getInstructions(String operationId) async {
    final response = await _dio.get(
      ApiPaths.operationInstructions(operationId),
    );
    return WorkInstructionResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<List<OperationExecutionDetailResponse>> getHistory(
      String operationId) async {
    final response = await _dio.get(
      ApiPaths.operationHistory(operationId),
    );
    final data = response.data;
    if (data is List) {
      return data
          .map((e) => OperationExecutionDetailResponse.fromJson(
              e as Map<String, dynamic>))
          .toList();
    }
    return [];
  }

  Future<List<WorkOrderHistoryResponse>> getWorkOrderHistory(
      String workOrderId) async {
    try {
      final response = await _dio.get(
        '${ApiPaths.workOrders}/$workOrderId/history',
      );
      final data = response.data;
      if (data is List) {
        return data
            .map((e) => WorkOrderHistoryResponse.fromJson(
                e as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  Future<List<CommentResponse>> getComments(String workOrderId) async {
    try {
      final response = await _dio.get(
        '${ApiPaths.workOrders}/$workOrderId/comments',
      );
      final data = response.data;
      if (data is List) {
        return data
            .map(
                (e) => CommentResponse.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  Future<CommentResponse> addComment(
    String workOrderId, {
    required String content,
  }) async {
    final response = await _dio.post(
      '${ApiPaths.workOrders}/$workOrderId/comments',
      data: {'workOrderId': workOrderId, 'content': content},
    );
    return CommentResponse.fromJson(
        response.data as Map<String, dynamic>);
  }
}
