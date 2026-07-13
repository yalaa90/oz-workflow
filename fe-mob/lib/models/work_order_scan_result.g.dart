// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_order_scan_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OCRConfidenceFieldImpl _$$OCRConfidenceFieldImplFromJson(
        Map<String, dynamic> json) =>
    _$OCRConfidenceFieldImpl(
      value: json['value'] as String,
      confidence: (json['confidence'] as num).toDouble(),
    );

Map<String, dynamic> _$$OCRConfidenceFieldImplToJson(
        _$OCRConfidenceFieldImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'confidence': instance.confidence,
    };

_$WorkOrderScanResultImpl _$$WorkOrderScanResultImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkOrderScanResultImpl(
      productionOrder: json['productionOrder'] as String?,
      productionOrderConfidence:
          (json['productionOrderConfidence'] as num?)?.toDouble(),
      materialNumber: json['materialNumber'] as String?,
      materialNumberConfidence:
          (json['materialNumberConfidence'] as num?)?.toDouble(),
      materialDescription: json['materialDescription'] as String?,
      materialDescriptionConfidence:
          (json['materialDescriptionConfidence'] as num?)?.toDouble(),
      quantity: (json['quantity'] as num?)?.toInt(),
      quantityConfidence: (json['quantityConfidence'] as num?)?.toDouble(),
      sequenceNumber: json['sequenceNumber'] as String?,
      sequenceNumberConfidence:
          (json['sequenceNumberConfidence'] as num?)?.toDouble(),
      startDate: json['startDate'] as String?,
      startDateConfidence: (json['startDateConfidence'] as num?)?.toDouble(),
      endDate: json['endDate'] as String?,
      endDateConfidence: (json['endDateConfidence'] as num?)?.toDouble(),
      size1: (json['size1'] as num?)?.toDouble(),
      size1Confidence: (json['size1Confidence'] as num?)?.toDouble(),
      size2: (json['size2'] as num?)?.toDouble(),
      size2Confidence: (json['size2Confidence'] as num?)?.toDouble(),
      bom: (json['bom'] as List<dynamic>?)
              ?.map((e) => MaterialBom.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      routing: (json['routing'] as List<dynamic>?)
              ?.map((e) => RoutingOperation.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      rawText: json['rawText'] as String? ?? '',
      materialBarcode: json['materialBarcode'] as String?,
      sequenceBarcode: json['sequenceBarcode'] as String?,
    );

Map<String, dynamic> _$$WorkOrderScanResultImplToJson(
        _$WorkOrderScanResultImpl instance) =>
    <String, dynamic>{
      'productionOrder': instance.productionOrder,
      'productionOrderConfidence': instance.productionOrderConfidence,
      'materialNumber': instance.materialNumber,
      'materialNumberConfidence': instance.materialNumberConfidence,
      'materialDescription': instance.materialDescription,
      'materialDescriptionConfidence': instance.materialDescriptionConfidence,
      'quantity': instance.quantity,
      'quantityConfidence': instance.quantityConfidence,
      'sequenceNumber': instance.sequenceNumber,
      'sequenceNumberConfidence': instance.sequenceNumberConfidence,
      'startDate': instance.startDate,
      'startDateConfidence': instance.startDateConfidence,
      'endDate': instance.endDate,
      'endDateConfidence': instance.endDateConfidence,
      'size1': instance.size1,
      'size1Confidence': instance.size1Confidence,
      'size2': instance.size2,
      'size2Confidence': instance.size2Confidence,
      'bom': instance.bom,
      'routing': instance.routing,
      'rawText': instance.rawText,
      'materialBarcode': instance.materialBarcode,
      'sequenceBarcode': instance.sequenceBarcode,
    };
