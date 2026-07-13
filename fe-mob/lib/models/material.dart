import 'package:freezed_annotation/freezed_annotation.dart';

part 'material.freezed.dart';
part 'material.g.dart';

@freezed
class Material with _$Material {
  const factory Material({
    String? id,
    String? name,
    String? code,
    String? description,
    String? unitOfMeasure,
    double? unitCost,
    double? minStockLevel,
    double? currentStock,
    String? supplierName,
    String? sapMaterialNumber,
  }) = _Material;

  factory Material.fromJson(Map<String, dynamic> json) =>
      _$MaterialFromJson(json);
}

@freezed
class MaterialBom with _$MaterialBom {
  const factory MaterialBom({
    String? materialCode,
    String? description,
    double? quantity,
    String? unit,
  }) = _MaterialBom;

  factory MaterialBom.fromJson(Map<String, dynamic> json) =>
      _$MaterialBomFromJson(json);
}

@freezed
class ConfirmMaterialRequest with _$ConfirmMaterialRequest {
  const factory ConfirmMaterialRequest({
    required String materialId,
    required double quantity,
    required String operationId,
  }) = _ConfirmMaterialRequest;

  factory ConfirmMaterialRequest.fromJson(Map<String, dynamic> json) =>
      _$ConfirmMaterialRequestFromJson(json);
}

@freezed
class MaterialConfirmationResponse with _$MaterialConfirmationResponse {
  const factory MaterialConfirmationResponse({
    String? operationId,
    String? materialId,
    String? materialName,
    double? quantity,
    bool? confirmed,
    String? confirmedAt,
  }) = _MaterialConfirmationResponse;

  factory MaterialConfirmationResponse.fromJson(Map<String, dynamic> json) =>
      _$MaterialConfirmationResponseFromJson(json);
}

@freezed
class InventoryResponse with _$InventoryResponse {
  const factory InventoryResponse({
    String? id,
    String? materialId,
    String? materialName,
    String? warehouseLocation,
    double? quantity,
    double? reservedQuantity,
    double? availableQuantity,
    String? lastUpdated,
  }) = _InventoryResponse;

  factory InventoryResponse.fromJson(Map<String, dynamic> json) =>
      _$InventoryResponseFromJson(json);
}
