import 'dart:io';
import 'dart:convert';
import 'package:path/path.dart' as p;
import '../core/network/dio_client.dart';
import '../core/constants/api_paths.dart';
import '../models/issue.dart';
import '../models/work_order.dart';
import '../models/work_order_scan_result.dart';
import '../services/document/document_scanner_service.dart';
import '../services/document/image_processor.dart';
import '../services/work_order_parser.dart';

class ScannerRepository {
  final DocumentScannerService _documentScanner;
  final ImageProcessor _imageProcessor;
  final WorkOrderParser _parser;

  ScannerRepository({
    DocumentScannerService? documentScanner,
    ImageProcessor? imageProcessor,
    WorkOrderParser? parser,
  })  : _documentScanner = documentScanner ?? DocumentScannerService(),
        _imageProcessor = imageProcessor ?? ImageProcessor(),
        _parser = parser ?? WorkOrderParser();

  DocumentScannerService get documentScanner => _documentScanner;
  ImageProcessor get imageProcessor => _imageProcessor;

  Future<String?> detectEdges(String imagePath) {
    return _documentScanner.detectDocumentEdges(imagePath);
  }

  Future<File> enhanceImage(File imageFile) {
    return _imageProcessor.enhanceImage(imageFile);
  }

  Future<WorkOrderScanResult> processAndParse(File imageFile) {
    return _parser.processImage(imageFile);
  }

  void dispose() {
    _parser.dispose();
  }
}

class IssueRepository {
  final DioClient _dio;

  IssueRepository(this._dio);

  Future<IssueResponse> reportIssue(
    String operationId, {
    required ReportIssueRequest request,
  }) async {
    final response = await _dio.post(
      ApiPaths.reportIssue(operationId),
      data: request.toJson(),
    );
    return IssueResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<void> reportMachineBreakdown(
    String operationId, {
    required ReportMachineBreakdownRequest request,
  }) async {
    await _dio.post(
      ApiPaths.reportMachineBreakdown(operationId),
      data: request.toJson(),
    );
  }

  Future<QualityIssueResponse> reportQualityIssue(
    String operationId, {
    required ReportQualityIssueRequest request,
  }) async {
    final response = await _dio.post(
      ApiPaths.reportQualityIssue(operationId),
      data: request.toJson(),
    );
    return QualityIssueResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<List<IssueResponse>> getIssues() async {
    final response = await _dio.get(ApiPaths.issues);
    final data = response.data;
    if (data is List) {
      return data
          .map((e) => IssueResponse.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return [];
  }

  Future<IssueResponse> resolveIssue(
    String issueId, {
    required String resolution,
  }) async {
    final response = await _dio.put(
      ApiPaths.resolveIssue(issueId),
      queryParameters: {'resolution': resolution},
    );
    return IssueResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  Future<AttachmentResponse> uploadAttachment(
    String operationId, {
    required File file,
  }) async {
    final bytes = await file.readAsBytes();
    final base64Data = base64Encode(bytes);
    final fileName = p.basename(file.path);
    final extension = p.extension(file.path).replaceFirst('.', '');

    final response = await _dio.post(
      ApiPaths.uploadAttachment(operationId),
      data: UploadImageRequest(
        operationId: operationId,
        fileName: fileName,
        fileType: extension,
        fileSize: bytes.length,
        base64Data: base64Data,
      ).toJson(),
    );
    return AttachmentResponse.fromJson(
        response.data as Map<String, dynamic>);
  }
}
