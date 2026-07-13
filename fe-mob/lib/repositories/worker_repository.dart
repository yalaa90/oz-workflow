import '../core/network/dio_client.dart';
import '../core/constants/api_paths.dart';
import '../models/worker.dart';
import '../models/work_order.dart';

class WorkerRepository {
  final DioClient _dio;

  WorkerRepository(this._dio);

  Future<WorkerDashboardResponse> getDashboard(String workerId) async {
    final response = await _dio.get(
      ApiPaths.workerDashboard(workerId),
    );
    return WorkerDashboardResponse.fromJson(response.data as Map<String, dynamic>);
  }

  Future<List<WorkerAssignmentResponse>> getAssignments(String workerId) async {
    final response = await _dio.get(
      ApiPaths.workerAssignments(workerId),
    );
    final data = response.data;
    if (data is List) {
      return data
          .map((e) => WorkerAssignmentResponse.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return [];
  }

  Future<OperationExecutionDetailResponse?> getCurrentOperation(
      String workerId) async {
    final response = await _dio.get(
      ApiPaths.workerCurrentOperation(workerId),
    );
    if (response.data == null || response.data is! Map<String, dynamic>) {
      return null;
    }
    return OperationExecutionDetailResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<DailyPerformanceResponse> getPerformance(
    String workerId, {
    String? date,
  }) async {
    final response = await _dio.get(
      ApiPaths.workerPerformance(workerId),
      queryParameters: date != null ? {'date': date} : null,
    );
    return DailyPerformanceResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<ShiftInfoResponse> getShiftInfo(String workerId) async {
    final response = await _dio.get(
      ApiPaths.workerShiftInfo(workerId),
    );
    return ShiftInfoResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<AttendanceResponse> clockIn(
    String workerId, {
    String status = 'PRESENT',
    String? notes,
  }) async {
    final response = await _dio.post(
      ApiPaths.workerAttendance(workerId),
      data: {
        'workerId': workerId,
        'status': status,
        if (notes != null) 'notes': notes,
      },
    );
    return AttendanceResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<AttendanceResponse> clockOut(String workerId) async {
    final response = await _dio.post(
      ApiPaths.workerClockOut(workerId),
    );
    return AttendanceResponse.fromJson(
        response.data as Map<String, dynamic>);
  }
}
