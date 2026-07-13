import 'package:freezed_annotation/freezed_annotation.dart';
import 'routing_operation.dart';
import 'material.dart';

part 'work_order_scan_result.freezed.dart';
part 'work_order_scan_result.g.dart';

@freezed
class OCRConfidenceField with _$OCRConfidenceField {
  const factory OCRConfidenceField({
    required String value,
    required double confidence,
  }) = _OCRConfidenceField;

  factory OCRConfidenceField.fromJson(Map<String, dynamic> json) =>
      _$OCRConfidenceFieldFromJson(json);

  const OCRConfidenceField._();

  bool get isLowConfidence => confidence < 0.80;
  bool get isHighConfidence => confidence >= 0.80;
}

@freezed
class WorkOrderScanResult with _$WorkOrderScanResult {
  const factory WorkOrderScanResult({
    String? productionOrder,
    double? productionOrderConfidence,
    String? materialNumber,
    double? materialNumberConfidence,
    String? materialDescription,
    double? materialDescriptionConfidence,
    int? quantity,
    double? quantityConfidence,
    String? sequenceNumber,
    double? sequenceNumberConfidence,
    String? startDate,
    double? startDateConfidence,
    String? endDate,
    double? endDateConfidence,
    double? size1,
    double? size1Confidence,
    double? size2,
    double? size2Confidence,
    @Default([]) List<MaterialBom> bom,
    @Default([]) List<RoutingOperation> routing,
    @Default('') String rawText,
    String? materialBarcode,
    String? sequenceBarcode,
  }) = _WorkOrderScanResult;

  factory WorkOrderScanResult.fromJson(Map<String, dynamic> json) =>
      _$WorkOrderScanResultFromJson(json);

  const WorkOrderScanResult._();

  double get averageConfidence {
    final confidences = [
      productionOrderConfidence,
      materialNumberConfidence,
      materialDescriptionConfidence,
      quantityConfidence,
      sequenceNumberConfidence,
    ].whereType<double>();

    if (confidences.isEmpty) return 0;
    return confidences.reduce((a, b) => a + b) / confidences.length;
  }

  int get lowConfidenceFieldCount {
    return [
      productionOrderConfidence,
      materialNumberConfidence,
      materialDescriptionConfidence,
      quantityConfidence,
      sequenceNumberConfidence,
    ].where((c) => c != null && c < 0.80).length;
  }
}
