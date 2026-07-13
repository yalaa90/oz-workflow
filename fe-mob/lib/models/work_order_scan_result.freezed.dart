// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'work_order_scan_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

OCRConfidenceField _$OCRConfidenceFieldFromJson(Map<String, dynamic> json) {
  return _OCRConfidenceField.fromJson(json);
}

/// @nodoc
mixin _$OCRConfidenceField {
  String get value => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;

  /// Serializes this OCRConfidenceField to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OCRConfidenceField
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OCRConfidenceFieldCopyWith<OCRConfidenceField> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OCRConfidenceFieldCopyWith<$Res> {
  factory $OCRConfidenceFieldCopyWith(
          OCRConfidenceField value, $Res Function(OCRConfidenceField) then) =
      _$OCRConfidenceFieldCopyWithImpl<$Res, OCRConfidenceField>;
  @useResult
  $Res call({String value, double confidence});
}

/// @nodoc
class _$OCRConfidenceFieldCopyWithImpl<$Res, $Val extends OCRConfidenceField>
    implements $OCRConfidenceFieldCopyWith<$Res> {
  _$OCRConfidenceFieldCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OCRConfidenceField
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? confidence = null,
  }) {
    return _then(_value.copyWith(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OCRConfidenceFieldImplCopyWith<$Res>
    implements $OCRConfidenceFieldCopyWith<$Res> {
  factory _$$OCRConfidenceFieldImplCopyWith(_$OCRConfidenceFieldImpl value,
          $Res Function(_$OCRConfidenceFieldImpl) then) =
      __$$OCRConfidenceFieldImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String value, double confidence});
}

/// @nodoc
class __$$OCRConfidenceFieldImplCopyWithImpl<$Res>
    extends _$OCRConfidenceFieldCopyWithImpl<$Res, _$OCRConfidenceFieldImpl>
    implements _$$OCRConfidenceFieldImplCopyWith<$Res> {
  __$$OCRConfidenceFieldImplCopyWithImpl(_$OCRConfidenceFieldImpl _value,
      $Res Function(_$OCRConfidenceFieldImpl) _then)
      : super(_value, _then);

  /// Create a copy of OCRConfidenceField
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? confidence = null,
  }) {
    return _then(_$OCRConfidenceFieldImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OCRConfidenceFieldImpl extends _OCRConfidenceField {
  const _$OCRConfidenceFieldImpl(
      {required this.value, required this.confidence})
      : super._();

  factory _$OCRConfidenceFieldImpl.fromJson(Map<String, dynamic> json) =>
      _$$OCRConfidenceFieldImplFromJson(json);

  @override
  final String value;
  @override
  final double confidence;

  @override
  String toString() {
    return 'OCRConfidenceField(value: $value, confidence: $confidence)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OCRConfidenceFieldImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, confidence);

  /// Create a copy of OCRConfidenceField
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OCRConfidenceFieldImplCopyWith<_$OCRConfidenceFieldImpl> get copyWith =>
      __$$OCRConfidenceFieldImplCopyWithImpl<_$OCRConfidenceFieldImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OCRConfidenceFieldImplToJson(
      this,
    );
  }
}

abstract class _OCRConfidenceField extends OCRConfidenceField {
  const factory _OCRConfidenceField(
      {required final String value,
      required final double confidence}) = _$OCRConfidenceFieldImpl;
  const _OCRConfidenceField._() : super._();

  factory _OCRConfidenceField.fromJson(Map<String, dynamic> json) =
      _$OCRConfidenceFieldImpl.fromJson;

  @override
  String get value;
  @override
  double get confidence;

  /// Create a copy of OCRConfidenceField
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OCRConfidenceFieldImplCopyWith<_$OCRConfidenceFieldImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkOrderScanResult _$WorkOrderScanResultFromJson(Map<String, dynamic> json) {
  return _WorkOrderScanResult.fromJson(json);
}

/// @nodoc
mixin _$WorkOrderScanResult {
  String? get productionOrder => throw _privateConstructorUsedError;
  double? get productionOrderConfidence => throw _privateConstructorUsedError;
  String? get materialNumber => throw _privateConstructorUsedError;
  double? get materialNumberConfidence => throw _privateConstructorUsedError;
  String? get materialDescription => throw _privateConstructorUsedError;
  double? get materialDescriptionConfidence =>
      throw _privateConstructorUsedError;
  int? get quantity => throw _privateConstructorUsedError;
  double? get quantityConfidence => throw _privateConstructorUsedError;
  String? get sequenceNumber => throw _privateConstructorUsedError;
  double? get sequenceNumberConfidence => throw _privateConstructorUsedError;
  String? get startDate => throw _privateConstructorUsedError;
  double? get startDateConfidence => throw _privateConstructorUsedError;
  String? get endDate => throw _privateConstructorUsedError;
  double? get endDateConfidence => throw _privateConstructorUsedError;
  double? get size1 => throw _privateConstructorUsedError;
  double? get size1Confidence => throw _privateConstructorUsedError;
  double? get size2 => throw _privateConstructorUsedError;
  double? get size2Confidence => throw _privateConstructorUsedError;
  List<MaterialBom> get bom => throw _privateConstructorUsedError;
  List<RoutingOperation> get routing => throw _privateConstructorUsedError;
  String get rawText => throw _privateConstructorUsedError;
  String? get materialBarcode => throw _privateConstructorUsedError;
  String? get sequenceBarcode => throw _privateConstructorUsedError;

  /// Serializes this WorkOrderScanResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkOrderScanResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkOrderScanResultCopyWith<WorkOrderScanResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkOrderScanResultCopyWith<$Res> {
  factory $WorkOrderScanResultCopyWith(
          WorkOrderScanResult value, $Res Function(WorkOrderScanResult) then) =
      _$WorkOrderScanResultCopyWithImpl<$Res, WorkOrderScanResult>;
  @useResult
  $Res call(
      {String? productionOrder,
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
      List<MaterialBom> bom,
      List<RoutingOperation> routing,
      String rawText,
      String? materialBarcode,
      String? sequenceBarcode});
}

/// @nodoc
class _$WorkOrderScanResultCopyWithImpl<$Res, $Val extends WorkOrderScanResult>
    implements $WorkOrderScanResultCopyWith<$Res> {
  _$WorkOrderScanResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkOrderScanResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productionOrder = freezed,
    Object? productionOrderConfidence = freezed,
    Object? materialNumber = freezed,
    Object? materialNumberConfidence = freezed,
    Object? materialDescription = freezed,
    Object? materialDescriptionConfidence = freezed,
    Object? quantity = freezed,
    Object? quantityConfidence = freezed,
    Object? sequenceNumber = freezed,
    Object? sequenceNumberConfidence = freezed,
    Object? startDate = freezed,
    Object? startDateConfidence = freezed,
    Object? endDate = freezed,
    Object? endDateConfidence = freezed,
    Object? size1 = freezed,
    Object? size1Confidence = freezed,
    Object? size2 = freezed,
    Object? size2Confidence = freezed,
    Object? bom = null,
    Object? routing = null,
    Object? rawText = null,
    Object? materialBarcode = freezed,
    Object? sequenceBarcode = freezed,
  }) {
    return _then(_value.copyWith(
      productionOrder: freezed == productionOrder
          ? _value.productionOrder
          : productionOrder // ignore: cast_nullable_to_non_nullable
              as String?,
      productionOrderConfidence: freezed == productionOrderConfidence
          ? _value.productionOrderConfidence
          : productionOrderConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      materialNumber: freezed == materialNumber
          ? _value.materialNumber
          : materialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      materialNumberConfidence: freezed == materialNumberConfidence
          ? _value.materialNumberConfidence
          : materialNumberConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      materialDescription: freezed == materialDescription
          ? _value.materialDescription
          : materialDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      materialDescriptionConfidence: freezed == materialDescriptionConfidence
          ? _value.materialDescriptionConfidence
          : materialDescriptionConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int?,
      quantityConfidence: freezed == quantityConfidence
          ? _value.quantityConfidence
          : quantityConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      sequenceNumber: freezed == sequenceNumber
          ? _value.sequenceNumber
          : sequenceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      sequenceNumberConfidence: freezed == sequenceNumberConfidence
          ? _value.sequenceNumberConfidence
          : sequenceNumberConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String?,
      startDateConfidence: freezed == startDateConfidence
          ? _value.startDateConfidence
          : startDateConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String?,
      endDateConfidence: freezed == endDateConfidence
          ? _value.endDateConfidence
          : endDateConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      size1: freezed == size1
          ? _value.size1
          : size1 // ignore: cast_nullable_to_non_nullable
              as double?,
      size1Confidence: freezed == size1Confidence
          ? _value.size1Confidence
          : size1Confidence // ignore: cast_nullable_to_non_nullable
              as double?,
      size2: freezed == size2
          ? _value.size2
          : size2 // ignore: cast_nullable_to_non_nullable
              as double?,
      size2Confidence: freezed == size2Confidence
          ? _value.size2Confidence
          : size2Confidence // ignore: cast_nullable_to_non_nullable
              as double?,
      bom: null == bom
          ? _value.bom
          : bom // ignore: cast_nullable_to_non_nullable
              as List<MaterialBom>,
      routing: null == routing
          ? _value.routing
          : routing // ignore: cast_nullable_to_non_nullable
              as List<RoutingOperation>,
      rawText: null == rawText
          ? _value.rawText
          : rawText // ignore: cast_nullable_to_non_nullable
              as String,
      materialBarcode: freezed == materialBarcode
          ? _value.materialBarcode
          : materialBarcode // ignore: cast_nullable_to_non_nullable
              as String?,
      sequenceBarcode: freezed == sequenceBarcode
          ? _value.sequenceBarcode
          : sequenceBarcode // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkOrderScanResultImplCopyWith<$Res>
    implements $WorkOrderScanResultCopyWith<$Res> {
  factory _$$WorkOrderScanResultImplCopyWith(_$WorkOrderScanResultImpl value,
          $Res Function(_$WorkOrderScanResultImpl) then) =
      __$$WorkOrderScanResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? productionOrder,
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
      List<MaterialBom> bom,
      List<RoutingOperation> routing,
      String rawText,
      String? materialBarcode,
      String? sequenceBarcode});
}

/// @nodoc
class __$$WorkOrderScanResultImplCopyWithImpl<$Res>
    extends _$WorkOrderScanResultCopyWithImpl<$Res, _$WorkOrderScanResultImpl>
    implements _$$WorkOrderScanResultImplCopyWith<$Res> {
  __$$WorkOrderScanResultImplCopyWithImpl(_$WorkOrderScanResultImpl _value,
      $Res Function(_$WorkOrderScanResultImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkOrderScanResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? productionOrder = freezed,
    Object? productionOrderConfidence = freezed,
    Object? materialNumber = freezed,
    Object? materialNumberConfidence = freezed,
    Object? materialDescription = freezed,
    Object? materialDescriptionConfidence = freezed,
    Object? quantity = freezed,
    Object? quantityConfidence = freezed,
    Object? sequenceNumber = freezed,
    Object? sequenceNumberConfidence = freezed,
    Object? startDate = freezed,
    Object? startDateConfidence = freezed,
    Object? endDate = freezed,
    Object? endDateConfidence = freezed,
    Object? size1 = freezed,
    Object? size1Confidence = freezed,
    Object? size2 = freezed,
    Object? size2Confidence = freezed,
    Object? bom = null,
    Object? routing = null,
    Object? rawText = null,
    Object? materialBarcode = freezed,
    Object? sequenceBarcode = freezed,
  }) {
    return _then(_$WorkOrderScanResultImpl(
      productionOrder: freezed == productionOrder
          ? _value.productionOrder
          : productionOrder // ignore: cast_nullable_to_non_nullable
              as String?,
      productionOrderConfidence: freezed == productionOrderConfidence
          ? _value.productionOrderConfidence
          : productionOrderConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      materialNumber: freezed == materialNumber
          ? _value.materialNumber
          : materialNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      materialNumberConfidence: freezed == materialNumberConfidence
          ? _value.materialNumberConfidence
          : materialNumberConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      materialDescription: freezed == materialDescription
          ? _value.materialDescription
          : materialDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      materialDescriptionConfidence: freezed == materialDescriptionConfidence
          ? _value.materialDescriptionConfidence
          : materialDescriptionConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int?,
      quantityConfidence: freezed == quantityConfidence
          ? _value.quantityConfidence
          : quantityConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      sequenceNumber: freezed == sequenceNumber
          ? _value.sequenceNumber
          : sequenceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      sequenceNumberConfidence: freezed == sequenceNumberConfidence
          ? _value.sequenceNumberConfidence
          : sequenceNumberConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String?,
      startDateConfidence: freezed == startDateConfidence
          ? _value.startDateConfidence
          : startDateConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String?,
      endDateConfidence: freezed == endDateConfidence
          ? _value.endDateConfidence
          : endDateConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      size1: freezed == size1
          ? _value.size1
          : size1 // ignore: cast_nullable_to_non_nullable
              as double?,
      size1Confidence: freezed == size1Confidence
          ? _value.size1Confidence
          : size1Confidence // ignore: cast_nullable_to_non_nullable
              as double?,
      size2: freezed == size2
          ? _value.size2
          : size2 // ignore: cast_nullable_to_non_nullable
              as double?,
      size2Confidence: freezed == size2Confidence
          ? _value.size2Confidence
          : size2Confidence // ignore: cast_nullable_to_non_nullable
              as double?,
      bom: null == bom
          ? _value._bom
          : bom // ignore: cast_nullable_to_non_nullable
              as List<MaterialBom>,
      routing: null == routing
          ? _value._routing
          : routing // ignore: cast_nullable_to_non_nullable
              as List<RoutingOperation>,
      rawText: null == rawText
          ? _value.rawText
          : rawText // ignore: cast_nullable_to_non_nullable
              as String,
      materialBarcode: freezed == materialBarcode
          ? _value.materialBarcode
          : materialBarcode // ignore: cast_nullable_to_non_nullable
              as String?,
      sequenceBarcode: freezed == sequenceBarcode
          ? _value.sequenceBarcode
          : sequenceBarcode // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkOrderScanResultImpl extends _WorkOrderScanResult {
  const _$WorkOrderScanResultImpl(
      {this.productionOrder,
      this.productionOrderConfidence,
      this.materialNumber,
      this.materialNumberConfidence,
      this.materialDescription,
      this.materialDescriptionConfidence,
      this.quantity,
      this.quantityConfidence,
      this.sequenceNumber,
      this.sequenceNumberConfidence,
      this.startDate,
      this.startDateConfidence,
      this.endDate,
      this.endDateConfidence,
      this.size1,
      this.size1Confidence,
      this.size2,
      this.size2Confidence,
      final List<MaterialBom> bom = const [],
      final List<RoutingOperation> routing = const [],
      this.rawText = '',
      this.materialBarcode,
      this.sequenceBarcode})
      : _bom = bom,
        _routing = routing,
        super._();

  factory _$WorkOrderScanResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkOrderScanResultImplFromJson(json);

  @override
  final String? productionOrder;
  @override
  final double? productionOrderConfidence;
  @override
  final String? materialNumber;
  @override
  final double? materialNumberConfidence;
  @override
  final String? materialDescription;
  @override
  final double? materialDescriptionConfidence;
  @override
  final int? quantity;
  @override
  final double? quantityConfidence;
  @override
  final String? sequenceNumber;
  @override
  final double? sequenceNumberConfidence;
  @override
  final String? startDate;
  @override
  final double? startDateConfidence;
  @override
  final String? endDate;
  @override
  final double? endDateConfidence;
  @override
  final double? size1;
  @override
  final double? size1Confidence;
  @override
  final double? size2;
  @override
  final double? size2Confidence;
  final List<MaterialBom> _bom;
  @override
  @JsonKey()
  List<MaterialBom> get bom {
    if (_bom is EqualUnmodifiableListView) return _bom;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_bom);
  }

  final List<RoutingOperation> _routing;
  @override
  @JsonKey()
  List<RoutingOperation> get routing {
    if (_routing is EqualUnmodifiableListView) return _routing;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_routing);
  }

  @override
  @JsonKey()
  final String rawText;
  @override
  final String? materialBarcode;
  @override
  final String? sequenceBarcode;

  @override
  String toString() {
    return 'WorkOrderScanResult(productionOrder: $productionOrder, productionOrderConfidence: $productionOrderConfidence, materialNumber: $materialNumber, materialNumberConfidence: $materialNumberConfidence, materialDescription: $materialDescription, materialDescriptionConfidence: $materialDescriptionConfidence, quantity: $quantity, quantityConfidence: $quantityConfidence, sequenceNumber: $sequenceNumber, sequenceNumberConfidence: $sequenceNumberConfidence, startDate: $startDate, startDateConfidence: $startDateConfidence, endDate: $endDate, endDateConfidence: $endDateConfidence, size1: $size1, size1Confidence: $size1Confidence, size2: $size2, size2Confidence: $size2Confidence, bom: $bom, routing: $routing, rawText: $rawText, materialBarcode: $materialBarcode, sequenceBarcode: $sequenceBarcode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkOrderScanResultImpl &&
            (identical(other.productionOrder, productionOrder) ||
                other.productionOrder == productionOrder) &&
            (identical(other.productionOrderConfidence,
                    productionOrderConfidence) ||
                other.productionOrderConfidence == productionOrderConfidence) &&
            (identical(other.materialNumber, materialNumber) ||
                other.materialNumber == materialNumber) &&
            (identical(other.materialNumberConfidence, materialNumberConfidence) ||
                other.materialNumberConfidence == materialNumberConfidence) &&
            (identical(other.materialDescription, materialDescription) ||
                other.materialDescription == materialDescription) &&
            (identical(other.materialDescriptionConfidence,
                    materialDescriptionConfidence) ||
                other.materialDescriptionConfidence ==
                    materialDescriptionConfidence) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.quantityConfidence, quantityConfidence) ||
                other.quantityConfidence == quantityConfidence) &&
            (identical(other.sequenceNumber, sequenceNumber) ||
                other.sequenceNumber == sequenceNumber) &&
            (identical(other.sequenceNumberConfidence, sequenceNumberConfidence) ||
                other.sequenceNumberConfidence == sequenceNumberConfidence) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.startDateConfidence, startDateConfidence) ||
                other.startDateConfidence == startDateConfidence) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.endDateConfidence, endDateConfidence) ||
                other.endDateConfidence == endDateConfidence) &&
            (identical(other.size1, size1) || other.size1 == size1) &&
            (identical(other.size1Confidence, size1Confidence) ||
                other.size1Confidence == size1Confidence) &&
            (identical(other.size2, size2) || other.size2 == size2) &&
            (identical(other.size2Confidence, size2Confidence) ||
                other.size2Confidence == size2Confidence) &&
            const DeepCollectionEquality().equals(other._bom, _bom) &&
            const DeepCollectionEquality().equals(other._routing, _routing) &&
            (identical(other.rawText, rawText) || other.rawText == rawText) &&
            (identical(other.materialBarcode, materialBarcode) ||
                other.materialBarcode == materialBarcode) &&
            (identical(other.sequenceBarcode, sequenceBarcode) ||
                other.sequenceBarcode == sequenceBarcode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        productionOrder,
        productionOrderConfidence,
        materialNumber,
        materialNumberConfidence,
        materialDescription,
        materialDescriptionConfidence,
        quantity,
        quantityConfidence,
        sequenceNumber,
        sequenceNumberConfidence,
        startDate,
        startDateConfidence,
        endDate,
        endDateConfidence,
        size1,
        size1Confidence,
        size2,
        size2Confidence,
        const DeepCollectionEquality().hash(_bom),
        const DeepCollectionEquality().hash(_routing),
        rawText,
        materialBarcode,
        sequenceBarcode
      ]);

  /// Create a copy of WorkOrderScanResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkOrderScanResultImplCopyWith<_$WorkOrderScanResultImpl> get copyWith =>
      __$$WorkOrderScanResultImplCopyWithImpl<_$WorkOrderScanResultImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkOrderScanResultImplToJson(
      this,
    );
  }
}

abstract class _WorkOrderScanResult extends WorkOrderScanResult {
  const factory _WorkOrderScanResult(
      {final String? productionOrder,
      final double? productionOrderConfidence,
      final String? materialNumber,
      final double? materialNumberConfidence,
      final String? materialDescription,
      final double? materialDescriptionConfidence,
      final int? quantity,
      final double? quantityConfidence,
      final String? sequenceNumber,
      final double? sequenceNumberConfidence,
      final String? startDate,
      final double? startDateConfidence,
      final String? endDate,
      final double? endDateConfidence,
      final double? size1,
      final double? size1Confidence,
      final double? size2,
      final double? size2Confidence,
      final List<MaterialBom> bom,
      final List<RoutingOperation> routing,
      final String rawText,
      final String? materialBarcode,
      final String? sequenceBarcode}) = _$WorkOrderScanResultImpl;
  const _WorkOrderScanResult._() : super._();

  factory _WorkOrderScanResult.fromJson(Map<String, dynamic> json) =
      _$WorkOrderScanResultImpl.fromJson;

  @override
  String? get productionOrder;
  @override
  double? get productionOrderConfidence;
  @override
  String? get materialNumber;
  @override
  double? get materialNumberConfidence;
  @override
  String? get materialDescription;
  @override
  double? get materialDescriptionConfidence;
  @override
  int? get quantity;
  @override
  double? get quantityConfidence;
  @override
  String? get sequenceNumber;
  @override
  double? get sequenceNumberConfidence;
  @override
  String? get startDate;
  @override
  double? get startDateConfidence;
  @override
  String? get endDate;
  @override
  double? get endDateConfidence;
  @override
  double? get size1;
  @override
  double? get size1Confidence;
  @override
  double? get size2;
  @override
  double? get size2Confidence;
  @override
  List<MaterialBom> get bom;
  @override
  List<RoutingOperation> get routing;
  @override
  String get rawText;
  @override
  String? get materialBarcode;
  @override
  String? get sequenceBarcode;

  /// Create a copy of WorkOrderScanResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkOrderScanResultImplCopyWith<_$WorkOrderScanResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
