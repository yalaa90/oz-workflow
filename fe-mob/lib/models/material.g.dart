// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MaterialImpl _$$MaterialImplFromJson(Map<String, dynamic> json) =>
    _$MaterialImpl(
      id: json['id'] as String?,
      name: json['name'] as String?,
      code: json['code'] as String?,
      description: json['description'] as String?,
      unitOfMeasure: json['unitOfMeasure'] as String?,
      unitCost: (json['unitCost'] as num?)?.toDouble(),
      minStockLevel: (json['minStockLevel'] as num?)?.toDouble(),
      currentStock: (json['currentStock'] as num?)?.toDouble(),
      supplierName: json['supplierName'] as String?,
      sapMaterialNumber: json['sapMaterialNumber'] as String?,
    );

Map<String, dynamic> _$$MaterialImplToJson(_$MaterialImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'description': instance.description,
      'unitOfMeasure': instance.unitOfMeasure,
      'unitCost': instance.unitCost,
      'minStockLevel': instance.minStockLevel,
      'currentStock': instance.currentStock,
      'supplierName': instance.supplierName,
      'sapMaterialNumber': instance.sapMaterialNumber,
    };

_$MaterialBomImpl _$$MaterialBomImplFromJson(Map<String, dynamic> json) =>
    _$MaterialBomImpl(
      materialCode: json['materialCode'] as String?,
      description: json['description'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
      unit: json['unit'] as String?,
    );

Map<String, dynamic> _$$MaterialBomImplToJson(_$MaterialBomImpl instance) =>
    <String, dynamic>{
      'materialCode': instance.materialCode,
      'description': instance.description,
      'quantity': instance.quantity,
      'unit': instance.unit,
    };

_$ConfirmMaterialRequestImpl _$$ConfirmMaterialRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$ConfirmMaterialRequestImpl(
      materialId: json['materialId'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      operationId: json['operationId'] as String,
    );

Map<String, dynamic> _$$ConfirmMaterialRequestImplToJson(
        _$ConfirmMaterialRequestImpl instance) =>
    <String, dynamic>{
      'materialId': instance.materialId,
      'quantity': instance.quantity,
      'operationId': instance.operationId,
    };

_$MaterialConfirmationResponseImpl _$$MaterialConfirmationResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$MaterialConfirmationResponseImpl(
      operationId: json['operationId'] as String?,
      materialId: json['materialId'] as String?,
      materialName: json['materialName'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
      confirmed: json['confirmed'] as bool?,
      confirmedAt: json['confirmedAt'] as String?,
    );

Map<String, dynamic> _$$MaterialConfirmationResponseImplToJson(
        _$MaterialConfirmationResponseImpl instance) =>
    <String, dynamic>{
      'operationId': instance.operationId,
      'materialId': instance.materialId,
      'materialName': instance.materialName,
      'quantity': instance.quantity,
      'confirmed': instance.confirmed,
      'confirmedAt': instance.confirmedAt,
    };

_$InventoryResponseImpl _$$InventoryResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$InventoryResponseImpl(
      id: json['id'] as String?,
      materialId: json['materialId'] as String?,
      materialName: json['materialName'] as String?,
      warehouseLocation: json['warehouseLocation'] as String?,
      quantity: (json['quantity'] as num?)?.toDouble(),
      reservedQuantity: (json['reservedQuantity'] as num?)?.toDouble(),
      availableQuantity: (json['availableQuantity'] as num?)?.toDouble(),
      lastUpdated: json['lastUpdated'] as String?,
    );

Map<String, dynamic> _$$InventoryResponseImplToJson(
        _$InventoryResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'materialId': instance.materialId,
      'materialName': instance.materialName,
      'warehouseLocation': instance.warehouseLocation,
      'quantity': instance.quantity,
      'reservedQuantity': instance.reservedQuantity,
      'availableQuantity': instance.availableQuantity,
      'lastUpdated': instance.lastUpdated,
    };
