// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'work_order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WorkOrder _$WorkOrderFromJson(Map<String, dynamic> json) {
  return _WorkOrder.fromJson(json);
}

/// @nodoc
mixin _$WorkOrder {
  String get id => throw _privateConstructorUsedError;
  String? get orderNumber => throw _privateConstructorUsedError;
  String? get productName => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  double? get quantity => throw _privateConstructorUsedError;
  String? get unitOfMeasure => throw _privateConstructorUsedError;
  WorkOrderStatus? get status => throw _privateConstructorUsedError;
  Priority? get priority => throw _privateConstructorUsedError;
  String? get plannedStartDate => throw _privateConstructorUsedError;
  String? get plannedEndDate => throw _privateConstructorUsedError;
  String? get actualStartDate => throw _privateConstructorUsedError;
  String? get actualEndDate => throw _privateConstructorUsedError;
  String? get departmentId => throw _privateConstructorUsedError;
  String? get departmentName => throw _privateConstructorUsedError;
  String? get stationId => throw _privateConstructorUsedError;
  String? get stationName => throw _privateConstructorUsedError;
  String? get supervisorId => throw _privateConstructorUsedError;
  String? get supervisorName => throw _privateConstructorUsedError;
  String? get materialId => throw _privateConstructorUsedError;
  double? get requiredMaterialQuantity => throw _privateConstructorUsedError;
  double? get allocatedMaterialQuantity => throw _privateConstructorUsedError;
  String? get sapOrderReference => throw _privateConstructorUsedError;
  int get version => throw _privateConstructorUsedError;
  List<OperationResponse> get operations => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this WorkOrder to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkOrderCopyWith<WorkOrder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkOrderCopyWith<$Res> {
  factory $WorkOrderCopyWith(WorkOrder value, $Res Function(WorkOrder) then) =
      _$WorkOrderCopyWithImpl<$Res, WorkOrder>;
  @useResult
  $Res call(
      {String id,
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
      int version,
      List<OperationResponse> operations,
      String? createdAt,
      String? updatedAt});
}

/// @nodoc
class _$WorkOrderCopyWithImpl<$Res, $Val extends WorkOrder>
    implements $WorkOrderCopyWith<$Res> {
  _$WorkOrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderNumber = freezed,
    Object? productName = freezed,
    Object? description = freezed,
    Object? quantity = freezed,
    Object? unitOfMeasure = freezed,
    Object? status = freezed,
    Object? priority = freezed,
    Object? plannedStartDate = freezed,
    Object? plannedEndDate = freezed,
    Object? actualStartDate = freezed,
    Object? actualEndDate = freezed,
    Object? departmentId = freezed,
    Object? departmentName = freezed,
    Object? stationId = freezed,
    Object? stationName = freezed,
    Object? supervisorId = freezed,
    Object? supervisorName = freezed,
    Object? materialId = freezed,
    Object? requiredMaterialQuantity = freezed,
    Object? allocatedMaterialQuantity = freezed,
    Object? sapOrderReference = freezed,
    Object? version = null,
    Object? operations = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      orderNumber: freezed == orderNumber
          ? _value.orderNumber
          : orderNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double?,
      unitOfMeasure: freezed == unitOfMeasure
          ? _value.unitOfMeasure
          : unitOfMeasure // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as WorkOrderStatus?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as Priority?,
      plannedStartDate: freezed == plannedStartDate
          ? _value.plannedStartDate
          : plannedStartDate // ignore: cast_nullable_to_non_nullable
              as String?,
      plannedEndDate: freezed == plannedEndDate
          ? _value.plannedEndDate
          : plannedEndDate // ignore: cast_nullable_to_non_nullable
              as String?,
      actualStartDate: freezed == actualStartDate
          ? _value.actualStartDate
          : actualStartDate // ignore: cast_nullable_to_non_nullable
              as String?,
      actualEndDate: freezed == actualEndDate
          ? _value.actualEndDate
          : actualEndDate // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentId: freezed == departmentId
          ? _value.departmentId
          : departmentId // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentName: freezed == departmentName
          ? _value.departmentName
          : departmentName // ignore: cast_nullable_to_non_nullable
              as String?,
      stationId: freezed == stationId
          ? _value.stationId
          : stationId // ignore: cast_nullable_to_non_nullable
              as String?,
      stationName: freezed == stationName
          ? _value.stationName
          : stationName // ignore: cast_nullable_to_non_nullable
              as String?,
      supervisorId: freezed == supervisorId
          ? _value.supervisorId
          : supervisorId // ignore: cast_nullable_to_non_nullable
              as String?,
      supervisorName: freezed == supervisorName
          ? _value.supervisorName
          : supervisorName // ignore: cast_nullable_to_non_nullable
              as String?,
      materialId: freezed == materialId
          ? _value.materialId
          : materialId // ignore: cast_nullable_to_non_nullable
              as String?,
      requiredMaterialQuantity: freezed == requiredMaterialQuantity
          ? _value.requiredMaterialQuantity
          : requiredMaterialQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      allocatedMaterialQuantity: freezed == allocatedMaterialQuantity
          ? _value.allocatedMaterialQuantity
          : allocatedMaterialQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      sapOrderReference: freezed == sapOrderReference
          ? _value.sapOrderReference
          : sapOrderReference // ignore: cast_nullable_to_non_nullable
              as String?,
      version: null == version
          ? _value.version
          : version // ignore: cast_nullable_to_non_nullable
              as int,
      operations: null == operations
          ? _value.operations
          : operations // ignore: cast_nullable_to_non_nullable
              as List<OperationResponse>,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkOrderImplCopyWith<$Res>
    implements $WorkOrderCopyWith<$Res> {
  factory _$$WorkOrderImplCopyWith(
          _$WorkOrderImpl value, $Res Function(_$WorkOrderImpl) then) =
      __$$WorkOrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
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
      int version,
      List<OperationResponse> operations,
      String? createdAt,
      String? updatedAt});
}

/// @nodoc
class __$$WorkOrderImplCopyWithImpl<$Res>
    extends _$WorkOrderCopyWithImpl<$Res, _$WorkOrderImpl>
    implements _$$WorkOrderImplCopyWith<$Res> {
  __$$WorkOrderImplCopyWithImpl(
      _$WorkOrderImpl _value, $Res Function(_$WorkOrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderNumber = freezed,
    Object? productName = freezed,
    Object? description = freezed,
    Object? quantity = freezed,
    Object? unitOfMeasure = freezed,
    Object? status = freezed,
    Object? priority = freezed,
    Object? plannedStartDate = freezed,
    Object? plannedEndDate = freezed,
    Object? actualStartDate = freezed,
    Object? actualEndDate = freezed,
    Object? departmentId = freezed,
    Object? departmentName = freezed,
    Object? stationId = freezed,
    Object? stationName = freezed,
    Object? supervisorId = freezed,
    Object? supervisorName = freezed,
    Object? materialId = freezed,
    Object? requiredMaterialQuantity = freezed,
    Object? allocatedMaterialQuantity = freezed,
    Object? sapOrderReference = freezed,
    Object? version = null,
    Object? operations = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$WorkOrderImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      orderNumber: freezed == orderNumber
          ? _value.orderNumber
          : orderNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double?,
      unitOfMeasure: freezed == unitOfMeasure
          ? _value.unitOfMeasure
          : unitOfMeasure // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as WorkOrderStatus?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as Priority?,
      plannedStartDate: freezed == plannedStartDate
          ? _value.plannedStartDate
          : plannedStartDate // ignore: cast_nullable_to_non_nullable
              as String?,
      plannedEndDate: freezed == plannedEndDate
          ? _value.plannedEndDate
          : plannedEndDate // ignore: cast_nullable_to_non_nullable
              as String?,
      actualStartDate: freezed == actualStartDate
          ? _value.actualStartDate
          : actualStartDate // ignore: cast_nullable_to_non_nullable
              as String?,
      actualEndDate: freezed == actualEndDate
          ? _value.actualEndDate
          : actualEndDate // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentId: freezed == departmentId
          ? _value.departmentId
          : departmentId // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentName: freezed == departmentName
          ? _value.departmentName
          : departmentName // ignore: cast_nullable_to_non_nullable
              as String?,
      stationId: freezed == stationId
          ? _value.stationId
          : stationId // ignore: cast_nullable_to_non_nullable
              as String?,
      stationName: freezed == stationName
          ? _value.stationName
          : stationName // ignore: cast_nullable_to_non_nullable
              as String?,
      supervisorId: freezed == supervisorId
          ? _value.supervisorId
          : supervisorId // ignore: cast_nullable_to_non_nullable
              as String?,
      supervisorName: freezed == supervisorName
          ? _value.supervisorName
          : supervisorName // ignore: cast_nullable_to_non_nullable
              as String?,
      materialId: freezed == materialId
          ? _value.materialId
          : materialId // ignore: cast_nullable_to_non_nullable
              as String?,
      requiredMaterialQuantity: freezed == requiredMaterialQuantity
          ? _value.requiredMaterialQuantity
          : requiredMaterialQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      allocatedMaterialQuantity: freezed == allocatedMaterialQuantity
          ? _value.allocatedMaterialQuantity
          : allocatedMaterialQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      sapOrderReference: freezed == sapOrderReference
          ? _value.sapOrderReference
          : sapOrderReference // ignore: cast_nullable_to_non_nullable
              as String?,
      version: null == version
          ? _value.version
          : version // ignore: cast_nullable_to_non_nullable
              as int,
      operations: null == operations
          ? _value._operations
          : operations // ignore: cast_nullable_to_non_nullable
              as List<OperationResponse>,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkOrderImpl extends _WorkOrder {
  const _$WorkOrderImpl(
      {required this.id,
      this.orderNumber,
      this.productName,
      this.description,
      this.quantity,
      this.unitOfMeasure,
      this.status,
      this.priority,
      this.plannedStartDate,
      this.plannedEndDate,
      this.actualStartDate,
      this.actualEndDate,
      this.departmentId,
      this.departmentName,
      this.stationId,
      this.stationName,
      this.supervisorId,
      this.supervisorName,
      this.materialId,
      this.requiredMaterialQuantity,
      this.allocatedMaterialQuantity,
      this.sapOrderReference,
      this.version = 0,
      final List<OperationResponse> operations = const [],
      this.createdAt,
      this.updatedAt})
      : _operations = operations,
        super._();

  factory _$WorkOrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkOrderImplFromJson(json);

  @override
  final String id;
  @override
  final String? orderNumber;
  @override
  final String? productName;
  @override
  final String? description;
  @override
  final double? quantity;
  @override
  final String? unitOfMeasure;
  @override
  final WorkOrderStatus? status;
  @override
  final Priority? priority;
  @override
  final String? plannedStartDate;
  @override
  final String? plannedEndDate;
  @override
  final String? actualStartDate;
  @override
  final String? actualEndDate;
  @override
  final String? departmentId;
  @override
  final String? departmentName;
  @override
  final String? stationId;
  @override
  final String? stationName;
  @override
  final String? supervisorId;
  @override
  final String? supervisorName;
  @override
  final String? materialId;
  @override
  final double? requiredMaterialQuantity;
  @override
  final double? allocatedMaterialQuantity;
  @override
  final String? sapOrderReference;
  @override
  @JsonKey()
  final int version;
  final List<OperationResponse> _operations;
  @override
  @JsonKey()
  List<OperationResponse> get operations {
    if (_operations is EqualUnmodifiableListView) return _operations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_operations);
  }

  @override
  final String? createdAt;
  @override
  final String? updatedAt;

  @override
  String toString() {
    return 'WorkOrder(id: $id, orderNumber: $orderNumber, productName: $productName, description: $description, quantity: $quantity, unitOfMeasure: $unitOfMeasure, status: $status, priority: $priority, plannedStartDate: $plannedStartDate, plannedEndDate: $plannedEndDate, actualStartDate: $actualStartDate, actualEndDate: $actualEndDate, departmentId: $departmentId, departmentName: $departmentName, stationId: $stationId, stationName: $stationName, supervisorId: $supervisorId, supervisorName: $supervisorName, materialId: $materialId, requiredMaterialQuantity: $requiredMaterialQuantity, allocatedMaterialQuantity: $allocatedMaterialQuantity, sapOrderReference: $sapOrderReference, version: $version, operations: $operations, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkOrderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.orderNumber, orderNumber) ||
                other.orderNumber == orderNumber) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unitOfMeasure, unitOfMeasure) ||
                other.unitOfMeasure == unitOfMeasure) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.plannedStartDate, plannedStartDate) ||
                other.plannedStartDate == plannedStartDate) &&
            (identical(other.plannedEndDate, plannedEndDate) ||
                other.plannedEndDate == plannedEndDate) &&
            (identical(other.actualStartDate, actualStartDate) ||
                other.actualStartDate == actualStartDate) &&
            (identical(other.actualEndDate, actualEndDate) ||
                other.actualEndDate == actualEndDate) &&
            (identical(other.departmentId, departmentId) ||
                other.departmentId == departmentId) &&
            (identical(other.departmentName, departmentName) ||
                other.departmentName == departmentName) &&
            (identical(other.stationId, stationId) ||
                other.stationId == stationId) &&
            (identical(other.stationName, stationName) ||
                other.stationName == stationName) &&
            (identical(other.supervisorId, supervisorId) ||
                other.supervisorId == supervisorId) &&
            (identical(other.supervisorName, supervisorName) ||
                other.supervisorName == supervisorName) &&
            (identical(other.materialId, materialId) ||
                other.materialId == materialId) &&
            (identical(
                    other.requiredMaterialQuantity, requiredMaterialQuantity) ||
                other.requiredMaterialQuantity == requiredMaterialQuantity) &&
            (identical(other.allocatedMaterialQuantity,
                    allocatedMaterialQuantity) ||
                other.allocatedMaterialQuantity == allocatedMaterialQuantity) &&
            (identical(other.sapOrderReference, sapOrderReference) ||
                other.sapOrderReference == sapOrderReference) &&
            (identical(other.version, version) || other.version == version) &&
            const DeepCollectionEquality()
                .equals(other._operations, _operations) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        orderNumber,
        productName,
        description,
        quantity,
        unitOfMeasure,
        status,
        priority,
        plannedStartDate,
        plannedEndDate,
        actualStartDate,
        actualEndDate,
        departmentId,
        departmentName,
        stationId,
        stationName,
        supervisorId,
        supervisorName,
        materialId,
        requiredMaterialQuantity,
        allocatedMaterialQuantity,
        sapOrderReference,
        version,
        const DeepCollectionEquality().hash(_operations),
        createdAt,
        updatedAt
      ]);

  /// Create a copy of WorkOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkOrderImplCopyWith<_$WorkOrderImpl> get copyWith =>
      __$$WorkOrderImplCopyWithImpl<_$WorkOrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkOrderImplToJson(
      this,
    );
  }
}

abstract class _WorkOrder extends WorkOrder {
  const factory _WorkOrder(
      {required final String id,
      final String? orderNumber,
      final String? productName,
      final String? description,
      final double? quantity,
      final String? unitOfMeasure,
      final WorkOrderStatus? status,
      final Priority? priority,
      final String? plannedStartDate,
      final String? plannedEndDate,
      final String? actualStartDate,
      final String? actualEndDate,
      final String? departmentId,
      final String? departmentName,
      final String? stationId,
      final String? stationName,
      final String? supervisorId,
      final String? supervisorName,
      final String? materialId,
      final double? requiredMaterialQuantity,
      final double? allocatedMaterialQuantity,
      final String? sapOrderReference,
      final int version,
      final List<OperationResponse> operations,
      final String? createdAt,
      final String? updatedAt}) = _$WorkOrderImpl;
  const _WorkOrder._() : super._();

  factory _WorkOrder.fromJson(Map<String, dynamic> json) =
      _$WorkOrderImpl.fromJson;

  @override
  String get id;
  @override
  String? get orderNumber;
  @override
  String? get productName;
  @override
  String? get description;
  @override
  double? get quantity;
  @override
  String? get unitOfMeasure;
  @override
  WorkOrderStatus? get status;
  @override
  Priority? get priority;
  @override
  String? get plannedStartDate;
  @override
  String? get plannedEndDate;
  @override
  String? get actualStartDate;
  @override
  String? get actualEndDate;
  @override
  String? get departmentId;
  @override
  String? get departmentName;
  @override
  String? get stationId;
  @override
  String? get stationName;
  @override
  String? get supervisorId;
  @override
  String? get supervisorName;
  @override
  String? get materialId;
  @override
  double? get requiredMaterialQuantity;
  @override
  double? get allocatedMaterialQuantity;
  @override
  String? get sapOrderReference;
  @override
  int get version;
  @override
  List<OperationResponse> get operations;
  @override
  String? get createdAt;
  @override
  String? get updatedAt;

  /// Create a copy of WorkOrder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkOrderImplCopyWith<_$WorkOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkOrderListResponse _$WorkOrderListResponseFromJson(
    Map<String, dynamic> json) {
  return _WorkOrderListResponse.fromJson(json);
}

/// @nodoc
mixin _$WorkOrderListResponse {
  String get id => throw _privateConstructorUsedError;
  String? get orderNumber => throw _privateConstructorUsedError;
  String? get productName => throw _privateConstructorUsedError;
  WorkOrderStatus? get status => throw _privateConstructorUsedError;
  Priority? get priority => throw _privateConstructorUsedError;
  String? get plannedStartDate => throw _privateConstructorUsedError;
  String? get plannedEndDate => throw _privateConstructorUsedError;
  double? get quantity => throw _privateConstructorUsedError;

  /// Serializes this WorkOrderListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkOrderListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkOrderListResponseCopyWith<WorkOrderListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkOrderListResponseCopyWith<$Res> {
  factory $WorkOrderListResponseCopyWith(WorkOrderListResponse value,
          $Res Function(WorkOrderListResponse) then) =
      _$WorkOrderListResponseCopyWithImpl<$Res, WorkOrderListResponse>;
  @useResult
  $Res call(
      {String id,
      String? orderNumber,
      String? productName,
      WorkOrderStatus? status,
      Priority? priority,
      String? plannedStartDate,
      String? plannedEndDate,
      double? quantity});
}

/// @nodoc
class _$WorkOrderListResponseCopyWithImpl<$Res,
        $Val extends WorkOrderListResponse>
    implements $WorkOrderListResponseCopyWith<$Res> {
  _$WorkOrderListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkOrderListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderNumber = freezed,
    Object? productName = freezed,
    Object? status = freezed,
    Object? priority = freezed,
    Object? plannedStartDate = freezed,
    Object? plannedEndDate = freezed,
    Object? quantity = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      orderNumber: freezed == orderNumber
          ? _value.orderNumber
          : orderNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as WorkOrderStatus?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as Priority?,
      plannedStartDate: freezed == plannedStartDate
          ? _value.plannedStartDate
          : plannedStartDate // ignore: cast_nullable_to_non_nullable
              as String?,
      plannedEndDate: freezed == plannedEndDate
          ? _value.plannedEndDate
          : plannedEndDate // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkOrderListResponseImplCopyWith<$Res>
    implements $WorkOrderListResponseCopyWith<$Res> {
  factory _$$WorkOrderListResponseImplCopyWith(
          _$WorkOrderListResponseImpl value,
          $Res Function(_$WorkOrderListResponseImpl) then) =
      __$$WorkOrderListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? orderNumber,
      String? productName,
      WorkOrderStatus? status,
      Priority? priority,
      String? plannedStartDate,
      String? plannedEndDate,
      double? quantity});
}

/// @nodoc
class __$$WorkOrderListResponseImplCopyWithImpl<$Res>
    extends _$WorkOrderListResponseCopyWithImpl<$Res,
        _$WorkOrderListResponseImpl>
    implements _$$WorkOrderListResponseImplCopyWith<$Res> {
  __$$WorkOrderListResponseImplCopyWithImpl(_$WorkOrderListResponseImpl _value,
      $Res Function(_$WorkOrderListResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkOrderListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderNumber = freezed,
    Object? productName = freezed,
    Object? status = freezed,
    Object? priority = freezed,
    Object? plannedStartDate = freezed,
    Object? plannedEndDate = freezed,
    Object? quantity = freezed,
  }) {
    return _then(_$WorkOrderListResponseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      orderNumber: freezed == orderNumber
          ? _value.orderNumber
          : orderNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as WorkOrderStatus?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as Priority?,
      plannedStartDate: freezed == plannedStartDate
          ? _value.plannedStartDate
          : plannedStartDate // ignore: cast_nullable_to_non_nullable
              as String?,
      plannedEndDate: freezed == plannedEndDate
          ? _value.plannedEndDate
          : plannedEndDate // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkOrderListResponseImpl implements _WorkOrderListResponse {
  const _$WorkOrderListResponseImpl(
      {required this.id,
      this.orderNumber,
      this.productName,
      this.status,
      this.priority,
      this.plannedStartDate,
      this.plannedEndDate,
      this.quantity});

  factory _$WorkOrderListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkOrderListResponseImplFromJson(json);

  @override
  final String id;
  @override
  final String? orderNumber;
  @override
  final String? productName;
  @override
  final WorkOrderStatus? status;
  @override
  final Priority? priority;
  @override
  final String? plannedStartDate;
  @override
  final String? plannedEndDate;
  @override
  final double? quantity;

  @override
  String toString() {
    return 'WorkOrderListResponse(id: $id, orderNumber: $orderNumber, productName: $productName, status: $status, priority: $priority, plannedStartDate: $plannedStartDate, plannedEndDate: $plannedEndDate, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkOrderListResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.orderNumber, orderNumber) ||
                other.orderNumber == orderNumber) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.plannedStartDate, plannedStartDate) ||
                other.plannedStartDate == plannedStartDate) &&
            (identical(other.plannedEndDate, plannedEndDate) ||
                other.plannedEndDate == plannedEndDate) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, orderNumber, productName,
      status, priority, plannedStartDate, plannedEndDate, quantity);

  /// Create a copy of WorkOrderListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkOrderListResponseImplCopyWith<_$WorkOrderListResponseImpl>
      get copyWith => __$$WorkOrderListResponseImplCopyWithImpl<
          _$WorkOrderListResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkOrderListResponseImplToJson(
      this,
    );
  }
}

abstract class _WorkOrderListResponse implements WorkOrderListResponse {
  const factory _WorkOrderListResponse(
      {required final String id,
      final String? orderNumber,
      final String? productName,
      final WorkOrderStatus? status,
      final Priority? priority,
      final String? plannedStartDate,
      final String? plannedEndDate,
      final double? quantity}) = _$WorkOrderListResponseImpl;

  factory _WorkOrderListResponse.fromJson(Map<String, dynamic> json) =
      _$WorkOrderListResponseImpl.fromJson;

  @override
  String get id;
  @override
  String? get orderNumber;
  @override
  String? get productName;
  @override
  WorkOrderStatus? get status;
  @override
  Priority? get priority;
  @override
  String? get plannedStartDate;
  @override
  String? get plannedEndDate;
  @override
  double? get quantity;

  /// Create a copy of WorkOrderListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkOrderListResponseImplCopyWith<_$WorkOrderListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

OperationResponse _$OperationResponseFromJson(Map<String, dynamic> json) {
  return _OperationResponse.fromJson(json);
}

/// @nodoc
mixin _$OperationResponse {
  String get id => throw _privateConstructorUsedError;
  String? get workOrderId => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int? get sequenceNumber => throw _privateConstructorUsedError;
  OperationType? get operationType => throw _privateConstructorUsedError;
  int? get plannedDurationMinutes => throw _privateConstructorUsedError;
  int? get actualDurationMinutes => throw _privateConstructorUsedError;
  OperationStatus? get status => throw _privateConstructorUsedError;
  String? get machineId => throw _privateConstructorUsedError;
  String? get machineName => throw _privateConstructorUsedError;
  String? get workerId => throw _privateConstructorUsedError;
  String? get workerName => throw _privateConstructorUsedError;
  double? get quantity => throw _privateConstructorUsedError;
  double? get defectQuantity => throw _privateConstructorUsedError;
  bool get isBottleneck => throw _privateConstructorUsedError;

  /// Serializes this OperationResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OperationResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OperationResponseCopyWith<OperationResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OperationResponseCopyWith<$Res> {
  factory $OperationResponseCopyWith(
          OperationResponse value, $Res Function(OperationResponse) then) =
      _$OperationResponseCopyWithImpl<$Res, OperationResponse>;
  @useResult
  $Res call(
      {String id,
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
      bool isBottleneck});
}

/// @nodoc
class _$OperationResponseCopyWithImpl<$Res, $Val extends OperationResponse>
    implements $OperationResponseCopyWith<$Res> {
  _$OperationResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OperationResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workOrderId = freezed,
    Object? name = freezed,
    Object? description = freezed,
    Object? sequenceNumber = freezed,
    Object? operationType = freezed,
    Object? plannedDurationMinutes = freezed,
    Object? actualDurationMinutes = freezed,
    Object? status = freezed,
    Object? machineId = freezed,
    Object? machineName = freezed,
    Object? workerId = freezed,
    Object? workerName = freezed,
    Object? quantity = freezed,
    Object? defectQuantity = freezed,
    Object? isBottleneck = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      sequenceNumber: freezed == sequenceNumber
          ? _value.sequenceNumber
          : sequenceNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      operationType: freezed == operationType
          ? _value.operationType
          : operationType // ignore: cast_nullable_to_non_nullable
              as OperationType?,
      plannedDurationMinutes: freezed == plannedDurationMinutes
          ? _value.plannedDurationMinutes
          : plannedDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      actualDurationMinutes: freezed == actualDurationMinutes
          ? _value.actualDurationMinutes
          : actualDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OperationStatus?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineName: freezed == machineName
          ? _value.machineName
          : machineName // ignore: cast_nullable_to_non_nullable
              as String?,
      workerId: freezed == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String?,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double?,
      defectQuantity: freezed == defectQuantity
          ? _value.defectQuantity
          : defectQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      isBottleneck: null == isBottleneck
          ? _value.isBottleneck
          : isBottleneck // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OperationResponseImplCopyWith<$Res>
    implements $OperationResponseCopyWith<$Res> {
  factory _$$OperationResponseImplCopyWith(_$OperationResponseImpl value,
          $Res Function(_$OperationResponseImpl) then) =
      __$$OperationResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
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
      bool isBottleneck});
}

/// @nodoc
class __$$OperationResponseImplCopyWithImpl<$Res>
    extends _$OperationResponseCopyWithImpl<$Res, _$OperationResponseImpl>
    implements _$$OperationResponseImplCopyWith<$Res> {
  __$$OperationResponseImplCopyWithImpl(_$OperationResponseImpl _value,
      $Res Function(_$OperationResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of OperationResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workOrderId = freezed,
    Object? name = freezed,
    Object? description = freezed,
    Object? sequenceNumber = freezed,
    Object? operationType = freezed,
    Object? plannedDurationMinutes = freezed,
    Object? actualDurationMinutes = freezed,
    Object? status = freezed,
    Object? machineId = freezed,
    Object? machineName = freezed,
    Object? workerId = freezed,
    Object? workerName = freezed,
    Object? quantity = freezed,
    Object? defectQuantity = freezed,
    Object? isBottleneck = null,
  }) {
    return _then(_$OperationResponseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      sequenceNumber: freezed == sequenceNumber
          ? _value.sequenceNumber
          : sequenceNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      operationType: freezed == operationType
          ? _value.operationType
          : operationType // ignore: cast_nullable_to_non_nullable
              as OperationType?,
      plannedDurationMinutes: freezed == plannedDurationMinutes
          ? _value.plannedDurationMinutes
          : plannedDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      actualDurationMinutes: freezed == actualDurationMinutes
          ? _value.actualDurationMinutes
          : actualDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OperationStatus?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineName: freezed == machineName
          ? _value.machineName
          : machineName // ignore: cast_nullable_to_non_nullable
              as String?,
      workerId: freezed == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String?,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      quantity: freezed == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double?,
      defectQuantity: freezed == defectQuantity
          ? _value.defectQuantity
          : defectQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      isBottleneck: null == isBottleneck
          ? _value.isBottleneck
          : isBottleneck // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OperationResponseImpl implements _OperationResponse {
  const _$OperationResponseImpl(
      {required this.id,
      this.workOrderId,
      this.name,
      this.description,
      this.sequenceNumber,
      this.operationType,
      this.plannedDurationMinutes,
      this.actualDurationMinutes,
      this.status,
      this.machineId,
      this.machineName,
      this.workerId,
      this.workerName,
      this.quantity,
      this.defectQuantity,
      this.isBottleneck = false});

  factory _$OperationResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$OperationResponseImplFromJson(json);

  @override
  final String id;
  @override
  final String? workOrderId;
  @override
  final String? name;
  @override
  final String? description;
  @override
  final int? sequenceNumber;
  @override
  final OperationType? operationType;
  @override
  final int? plannedDurationMinutes;
  @override
  final int? actualDurationMinutes;
  @override
  final OperationStatus? status;
  @override
  final String? machineId;
  @override
  final String? machineName;
  @override
  final String? workerId;
  @override
  final String? workerName;
  @override
  final double? quantity;
  @override
  final double? defectQuantity;
  @override
  @JsonKey()
  final bool isBottleneck;

  @override
  String toString() {
    return 'OperationResponse(id: $id, workOrderId: $workOrderId, name: $name, description: $description, sequenceNumber: $sequenceNumber, operationType: $operationType, plannedDurationMinutes: $plannedDurationMinutes, actualDurationMinutes: $actualDurationMinutes, status: $status, machineId: $machineId, machineName: $machineName, workerId: $workerId, workerName: $workerName, quantity: $quantity, defectQuantity: $defectQuantity, isBottleneck: $isBottleneck)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OperationResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workOrderId, workOrderId) ||
                other.workOrderId == workOrderId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.sequenceNumber, sequenceNumber) ||
                other.sequenceNumber == sequenceNumber) &&
            (identical(other.operationType, operationType) ||
                other.operationType == operationType) &&
            (identical(other.plannedDurationMinutes, plannedDurationMinutes) ||
                other.plannedDurationMinutes == plannedDurationMinutes) &&
            (identical(other.actualDurationMinutes, actualDurationMinutes) ||
                other.actualDurationMinutes == actualDurationMinutes) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.machineId, machineId) ||
                other.machineId == machineId) &&
            (identical(other.machineName, machineName) ||
                other.machineName == machineName) &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.workerName, workerName) ||
                other.workerName == workerName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.defectQuantity, defectQuantity) ||
                other.defectQuantity == defectQuantity) &&
            (identical(other.isBottleneck, isBottleneck) ||
                other.isBottleneck == isBottleneck));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      workOrderId,
      name,
      description,
      sequenceNumber,
      operationType,
      plannedDurationMinutes,
      actualDurationMinutes,
      status,
      machineId,
      machineName,
      workerId,
      workerName,
      quantity,
      defectQuantity,
      isBottleneck);

  /// Create a copy of OperationResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OperationResponseImplCopyWith<_$OperationResponseImpl> get copyWith =>
      __$$OperationResponseImplCopyWithImpl<_$OperationResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OperationResponseImplToJson(
      this,
    );
  }
}

abstract class _OperationResponse implements OperationResponse {
  const factory _OperationResponse(
      {required final String id,
      final String? workOrderId,
      final String? name,
      final String? description,
      final int? sequenceNumber,
      final OperationType? operationType,
      final int? plannedDurationMinutes,
      final int? actualDurationMinutes,
      final OperationStatus? status,
      final String? machineId,
      final String? machineName,
      final String? workerId,
      final String? workerName,
      final double? quantity,
      final double? defectQuantity,
      final bool isBottleneck}) = _$OperationResponseImpl;

  factory _OperationResponse.fromJson(Map<String, dynamic> json) =
      _$OperationResponseImpl.fromJson;

  @override
  String get id;
  @override
  String? get workOrderId;
  @override
  String? get name;
  @override
  String? get description;
  @override
  int? get sequenceNumber;
  @override
  OperationType? get operationType;
  @override
  int? get plannedDurationMinutes;
  @override
  int? get actualDurationMinutes;
  @override
  OperationStatus? get status;
  @override
  String? get machineId;
  @override
  String? get machineName;
  @override
  String? get workerId;
  @override
  String? get workerName;
  @override
  double? get quantity;
  @override
  double? get defectQuantity;
  @override
  bool get isBottleneck;

  /// Create a copy of OperationResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OperationResponseImplCopyWith<_$OperationResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OperationExecutionDetailResponse _$OperationExecutionDetailResponseFromJson(
    Map<String, dynamic> json) {
  return _OperationExecutionDetailResponse.fromJson(json);
}

/// @nodoc
mixin _$OperationExecutionDetailResponse {
  String? get id => throw _privateConstructorUsedError;
  String? get operationId => throw _privateConstructorUsedError;
  String? get workerId => throw _privateConstructorUsedError;
  String? get workerName => throw _privateConstructorUsedError;
  String? get machineId => throw _privateConstructorUsedError;
  String? get machineName => throw _privateConstructorUsedError;
  String? get startTime => throw _privateConstructorUsedError;
  String? get endTime => throw _privateConstructorUsedError;
  double? get quantityProduced => throw _privateConstructorUsedError;
  double? get quantityScrapped => throw _privateConstructorUsedError;
  OperationExecutionStatus? get status => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  int? get durationMinutes => throw _privateConstructorUsedError;

  /// Serializes this OperationExecutionDetailResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OperationExecutionDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OperationExecutionDetailResponseCopyWith<OperationExecutionDetailResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OperationExecutionDetailResponseCopyWith<$Res> {
  factory $OperationExecutionDetailResponseCopyWith(
          OperationExecutionDetailResponse value,
          $Res Function(OperationExecutionDetailResponse) then) =
      _$OperationExecutionDetailResponseCopyWithImpl<$Res,
          OperationExecutionDetailResponse>;
  @useResult
  $Res call(
      {String? id,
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
      int? durationMinutes});
}

/// @nodoc
class _$OperationExecutionDetailResponseCopyWithImpl<$Res,
        $Val extends OperationExecutionDetailResponse>
    implements $OperationExecutionDetailResponseCopyWith<$Res> {
  _$OperationExecutionDetailResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OperationExecutionDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? operationId = freezed,
    Object? workerId = freezed,
    Object? workerName = freezed,
    Object? machineId = freezed,
    Object? machineName = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? quantityProduced = freezed,
    Object? quantityScrapped = freezed,
    Object? status = freezed,
    Object? notes = freezed,
    Object? durationMinutes = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      workerId: freezed == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String?,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineName: freezed == machineName
          ? _value.machineName
          : machineName // ignore: cast_nullable_to_non_nullable
              as String?,
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String?,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String?,
      quantityProduced: freezed == quantityProduced
          ? _value.quantityProduced
          : quantityProduced // ignore: cast_nullable_to_non_nullable
              as double?,
      quantityScrapped: freezed == quantityScrapped
          ? _value.quantityScrapped
          : quantityScrapped // ignore: cast_nullable_to_non_nullable
              as double?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OperationExecutionStatus?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      durationMinutes: freezed == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OperationExecutionDetailResponseImplCopyWith<$Res>
    implements $OperationExecutionDetailResponseCopyWith<$Res> {
  factory _$$OperationExecutionDetailResponseImplCopyWith(
          _$OperationExecutionDetailResponseImpl value,
          $Res Function(_$OperationExecutionDetailResponseImpl) then) =
      __$$OperationExecutionDetailResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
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
      int? durationMinutes});
}

/// @nodoc
class __$$OperationExecutionDetailResponseImplCopyWithImpl<$Res>
    extends _$OperationExecutionDetailResponseCopyWithImpl<$Res,
        _$OperationExecutionDetailResponseImpl>
    implements _$$OperationExecutionDetailResponseImplCopyWith<$Res> {
  __$$OperationExecutionDetailResponseImplCopyWithImpl(
      _$OperationExecutionDetailResponseImpl _value,
      $Res Function(_$OperationExecutionDetailResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of OperationExecutionDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? operationId = freezed,
    Object? workerId = freezed,
    Object? workerName = freezed,
    Object? machineId = freezed,
    Object? machineName = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? quantityProduced = freezed,
    Object? quantityScrapped = freezed,
    Object? status = freezed,
    Object? notes = freezed,
    Object? durationMinutes = freezed,
  }) {
    return _then(_$OperationExecutionDetailResponseImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      workerId: freezed == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String?,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineName: freezed == machineName
          ? _value.machineName
          : machineName // ignore: cast_nullable_to_non_nullable
              as String?,
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String?,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String?,
      quantityProduced: freezed == quantityProduced
          ? _value.quantityProduced
          : quantityProduced // ignore: cast_nullable_to_non_nullable
              as double?,
      quantityScrapped: freezed == quantityScrapped
          ? _value.quantityScrapped
          : quantityScrapped // ignore: cast_nullable_to_non_nullable
              as double?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as OperationExecutionStatus?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      durationMinutes: freezed == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OperationExecutionDetailResponseImpl
    implements _OperationExecutionDetailResponse {
  const _$OperationExecutionDetailResponseImpl(
      {this.id,
      this.operationId,
      this.workerId,
      this.workerName,
      this.machineId,
      this.machineName,
      this.startTime,
      this.endTime,
      this.quantityProduced,
      this.quantityScrapped,
      this.status,
      this.notes,
      this.durationMinutes});

  factory _$OperationExecutionDetailResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$OperationExecutionDetailResponseImplFromJson(json);

  @override
  final String? id;
  @override
  final String? operationId;
  @override
  final String? workerId;
  @override
  final String? workerName;
  @override
  final String? machineId;
  @override
  final String? machineName;
  @override
  final String? startTime;
  @override
  final String? endTime;
  @override
  final double? quantityProduced;
  @override
  final double? quantityScrapped;
  @override
  final OperationExecutionStatus? status;
  @override
  final String? notes;
  @override
  final int? durationMinutes;

  @override
  String toString() {
    return 'OperationExecutionDetailResponse(id: $id, operationId: $operationId, workerId: $workerId, workerName: $workerName, machineId: $machineId, machineName: $machineName, startTime: $startTime, endTime: $endTime, quantityProduced: $quantityProduced, quantityScrapped: $quantityScrapped, status: $status, notes: $notes, durationMinutes: $durationMinutes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OperationExecutionDetailResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.workerName, workerName) ||
                other.workerName == workerName) &&
            (identical(other.machineId, machineId) ||
                other.machineId == machineId) &&
            (identical(other.machineName, machineName) ||
                other.machineName == machineName) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.quantityProduced, quantityProduced) ||
                other.quantityProduced == quantityProduced) &&
            (identical(other.quantityScrapped, quantityScrapped) ||
                other.quantityScrapped == quantityScrapped) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      operationId,
      workerId,
      workerName,
      machineId,
      machineName,
      startTime,
      endTime,
      quantityProduced,
      quantityScrapped,
      status,
      notes,
      durationMinutes);

  /// Create a copy of OperationExecutionDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OperationExecutionDetailResponseImplCopyWith<
          _$OperationExecutionDetailResponseImpl>
      get copyWith => __$$OperationExecutionDetailResponseImplCopyWithImpl<
          _$OperationExecutionDetailResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OperationExecutionDetailResponseImplToJson(
      this,
    );
  }
}

abstract class _OperationExecutionDetailResponse
    implements OperationExecutionDetailResponse {
  const factory _OperationExecutionDetailResponse(
      {final String? id,
      final String? operationId,
      final String? workerId,
      final String? workerName,
      final String? machineId,
      final String? machineName,
      final String? startTime,
      final String? endTime,
      final double? quantityProduced,
      final double? quantityScrapped,
      final OperationExecutionStatus? status,
      final String? notes,
      final int? durationMinutes}) = _$OperationExecutionDetailResponseImpl;

  factory _OperationExecutionDetailResponse.fromJson(
          Map<String, dynamic> json) =
      _$OperationExecutionDetailResponseImpl.fromJson;

  @override
  String? get id;
  @override
  String? get operationId;
  @override
  String? get workerId;
  @override
  String? get workerName;
  @override
  String? get machineId;
  @override
  String? get machineName;
  @override
  String? get startTime;
  @override
  String? get endTime;
  @override
  double? get quantityProduced;
  @override
  double? get quantityScrapped;
  @override
  OperationExecutionStatus? get status;
  @override
  String? get notes;
  @override
  int? get durationMinutes;

  /// Create a copy of OperationExecutionDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OperationExecutionDetailResponseImplCopyWith<
          _$OperationExecutionDetailResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

WorkOrderHistoryResponse _$WorkOrderHistoryResponseFromJson(
    Map<String, dynamic> json) {
  return _WorkOrderHistoryResponse.fromJson(json);
}

/// @nodoc
mixin _$WorkOrderHistoryResponse {
  String? get id => throw _privateConstructorUsedError;
  String? get workOrderId => throw _privateConstructorUsedError;
  String? get action => throw _privateConstructorUsedError;
  String? get previousStatus => throw _privateConstructorUsedError;
  String? get newStatus => throw _privateConstructorUsedError;
  String? get changedBy => throw _privateConstructorUsedError;
  String? get changedAt => throw _privateConstructorUsedError;
  String? get comments => throw _privateConstructorUsedError;

  /// Serializes this WorkOrderHistoryResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkOrderHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkOrderHistoryResponseCopyWith<WorkOrderHistoryResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkOrderHistoryResponseCopyWith<$Res> {
  factory $WorkOrderHistoryResponseCopyWith(WorkOrderHistoryResponse value,
          $Res Function(WorkOrderHistoryResponse) then) =
      _$WorkOrderHistoryResponseCopyWithImpl<$Res, WorkOrderHistoryResponse>;
  @useResult
  $Res call(
      {String? id,
      String? workOrderId,
      String? action,
      String? previousStatus,
      String? newStatus,
      String? changedBy,
      String? changedAt,
      String? comments});
}

/// @nodoc
class _$WorkOrderHistoryResponseCopyWithImpl<$Res,
        $Val extends WorkOrderHistoryResponse>
    implements $WorkOrderHistoryResponseCopyWith<$Res> {
  _$WorkOrderHistoryResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkOrderHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workOrderId = freezed,
    Object? action = freezed,
    Object? previousStatus = freezed,
    Object? newStatus = freezed,
    Object? changedBy = freezed,
    Object? changedAt = freezed,
    Object? comments = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      action: freezed == action
          ? _value.action
          : action // ignore: cast_nullable_to_non_nullable
              as String?,
      previousStatus: freezed == previousStatus
          ? _value.previousStatus
          : previousStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      newStatus: freezed == newStatus
          ? _value.newStatus
          : newStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      changedBy: freezed == changedBy
          ? _value.changedBy
          : changedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      changedAt: freezed == changedAt
          ? _value.changedAt
          : changedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      comments: freezed == comments
          ? _value.comments
          : comments // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkOrderHistoryResponseImplCopyWith<$Res>
    implements $WorkOrderHistoryResponseCopyWith<$Res> {
  factory _$$WorkOrderHistoryResponseImplCopyWith(
          _$WorkOrderHistoryResponseImpl value,
          $Res Function(_$WorkOrderHistoryResponseImpl) then) =
      __$$WorkOrderHistoryResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? workOrderId,
      String? action,
      String? previousStatus,
      String? newStatus,
      String? changedBy,
      String? changedAt,
      String? comments});
}

/// @nodoc
class __$$WorkOrderHistoryResponseImplCopyWithImpl<$Res>
    extends _$WorkOrderHistoryResponseCopyWithImpl<$Res,
        _$WorkOrderHistoryResponseImpl>
    implements _$$WorkOrderHistoryResponseImplCopyWith<$Res> {
  __$$WorkOrderHistoryResponseImplCopyWithImpl(
      _$WorkOrderHistoryResponseImpl _value,
      $Res Function(_$WorkOrderHistoryResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkOrderHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workOrderId = freezed,
    Object? action = freezed,
    Object? previousStatus = freezed,
    Object? newStatus = freezed,
    Object? changedBy = freezed,
    Object? changedAt = freezed,
    Object? comments = freezed,
  }) {
    return _then(_$WorkOrderHistoryResponseImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      action: freezed == action
          ? _value.action
          : action // ignore: cast_nullable_to_non_nullable
              as String?,
      previousStatus: freezed == previousStatus
          ? _value.previousStatus
          : previousStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      newStatus: freezed == newStatus
          ? _value.newStatus
          : newStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      changedBy: freezed == changedBy
          ? _value.changedBy
          : changedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      changedAt: freezed == changedAt
          ? _value.changedAt
          : changedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      comments: freezed == comments
          ? _value.comments
          : comments // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkOrderHistoryResponseImpl implements _WorkOrderHistoryResponse {
  const _$WorkOrderHistoryResponseImpl(
      {this.id,
      this.workOrderId,
      this.action,
      this.previousStatus,
      this.newStatus,
      this.changedBy,
      this.changedAt,
      this.comments});

  factory _$WorkOrderHistoryResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkOrderHistoryResponseImplFromJson(json);

  @override
  final String? id;
  @override
  final String? workOrderId;
  @override
  final String? action;
  @override
  final String? previousStatus;
  @override
  final String? newStatus;
  @override
  final String? changedBy;
  @override
  final String? changedAt;
  @override
  final String? comments;

  @override
  String toString() {
    return 'WorkOrderHistoryResponse(id: $id, workOrderId: $workOrderId, action: $action, previousStatus: $previousStatus, newStatus: $newStatus, changedBy: $changedBy, changedAt: $changedAt, comments: $comments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkOrderHistoryResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workOrderId, workOrderId) ||
                other.workOrderId == workOrderId) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.previousStatus, previousStatus) ||
                other.previousStatus == previousStatus) &&
            (identical(other.newStatus, newStatus) ||
                other.newStatus == newStatus) &&
            (identical(other.changedBy, changedBy) ||
                other.changedBy == changedBy) &&
            (identical(other.changedAt, changedAt) ||
                other.changedAt == changedAt) &&
            (identical(other.comments, comments) ||
                other.comments == comments));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, workOrderId, action,
      previousStatus, newStatus, changedBy, changedAt, comments);

  /// Create a copy of WorkOrderHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkOrderHistoryResponseImplCopyWith<_$WorkOrderHistoryResponseImpl>
      get copyWith => __$$WorkOrderHistoryResponseImplCopyWithImpl<
          _$WorkOrderHistoryResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkOrderHistoryResponseImplToJson(
      this,
    );
  }
}

abstract class _WorkOrderHistoryResponse implements WorkOrderHistoryResponse {
  const factory _WorkOrderHistoryResponse(
      {final String? id,
      final String? workOrderId,
      final String? action,
      final String? previousStatus,
      final String? newStatus,
      final String? changedBy,
      final String? changedAt,
      final String? comments}) = _$WorkOrderHistoryResponseImpl;

  factory _WorkOrderHistoryResponse.fromJson(Map<String, dynamic> json) =
      _$WorkOrderHistoryResponseImpl.fromJson;

  @override
  String? get id;
  @override
  String? get workOrderId;
  @override
  String? get action;
  @override
  String? get previousStatus;
  @override
  String? get newStatus;
  @override
  String? get changedBy;
  @override
  String? get changedAt;
  @override
  String? get comments;

  /// Create a copy of WorkOrderHistoryResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkOrderHistoryResponseImplCopyWith<_$WorkOrderHistoryResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CommentResponse _$CommentResponseFromJson(Map<String, dynamic> json) {
  return _CommentResponse.fromJson(json);
}

/// @nodoc
mixin _$CommentResponse {
  String? get id => throw _privateConstructorUsedError;
  String? get workOrderId => throw _privateConstructorUsedError;
  String? get content => throw _privateConstructorUsedError;
  String? get authorId => throw _privateConstructorUsedError;
  String? get authorName => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this CommentResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CommentResponseCopyWith<CommentResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommentResponseCopyWith<$Res> {
  factory $CommentResponseCopyWith(
          CommentResponse value, $Res Function(CommentResponse) then) =
      _$CommentResponseCopyWithImpl<$Res, CommentResponse>;
  @useResult
  $Res call(
      {String? id,
      String? workOrderId,
      String? content,
      String? authorId,
      String? authorName,
      String? createdAt});
}

/// @nodoc
class _$CommentResponseCopyWithImpl<$Res, $Val extends CommentResponse>
    implements $CommentResponseCopyWith<$Res> {
  _$CommentResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workOrderId = freezed,
    Object? content = freezed,
    Object? authorId = freezed,
    Object? authorName = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      authorId: freezed == authorId
          ? _value.authorId
          : authorId // ignore: cast_nullable_to_non_nullable
              as String?,
      authorName: freezed == authorName
          ? _value.authorName
          : authorName // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommentResponseImplCopyWith<$Res>
    implements $CommentResponseCopyWith<$Res> {
  factory _$$CommentResponseImplCopyWith(_$CommentResponseImpl value,
          $Res Function(_$CommentResponseImpl) then) =
      __$$CommentResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? workOrderId,
      String? content,
      String? authorId,
      String? authorName,
      String? createdAt});
}

/// @nodoc
class __$$CommentResponseImplCopyWithImpl<$Res>
    extends _$CommentResponseCopyWithImpl<$Res, _$CommentResponseImpl>
    implements _$$CommentResponseImplCopyWith<$Res> {
  __$$CommentResponseImplCopyWithImpl(
      _$CommentResponseImpl _value, $Res Function(_$CommentResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of CommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workOrderId = freezed,
    Object? content = freezed,
    Object? authorId = freezed,
    Object? authorName = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$CommentResponseImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      authorId: freezed == authorId
          ? _value.authorId
          : authorId // ignore: cast_nullable_to_non_nullable
              as String?,
      authorName: freezed == authorName
          ? _value.authorName
          : authorName // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommentResponseImpl implements _CommentResponse {
  const _$CommentResponseImpl(
      {this.id,
      this.workOrderId,
      this.content,
      this.authorId,
      this.authorName,
      this.createdAt});

  factory _$CommentResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommentResponseImplFromJson(json);

  @override
  final String? id;
  @override
  final String? workOrderId;
  @override
  final String? content;
  @override
  final String? authorId;
  @override
  final String? authorName;
  @override
  final String? createdAt;

  @override
  String toString() {
    return 'CommentResponse(id: $id, workOrderId: $workOrderId, content: $content, authorId: $authorId, authorName: $authorName, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommentResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workOrderId, workOrderId) ||
                other.workOrderId == workOrderId) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.authorId, authorId) ||
                other.authorId == authorId) &&
            (identical(other.authorName, authorName) ||
                other.authorName == authorName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, workOrderId, content, authorId, authorName, createdAt);

  /// Create a copy of CommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CommentResponseImplCopyWith<_$CommentResponseImpl> get copyWith =>
      __$$CommentResponseImplCopyWithImpl<_$CommentResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommentResponseImplToJson(
      this,
    );
  }
}

abstract class _CommentResponse implements CommentResponse {
  const factory _CommentResponse(
      {final String? id,
      final String? workOrderId,
      final String? content,
      final String? authorId,
      final String? authorName,
      final String? createdAt}) = _$CommentResponseImpl;

  factory _CommentResponse.fromJson(Map<String, dynamic> json) =
      _$CommentResponseImpl.fromJson;

  @override
  String? get id;
  @override
  String? get workOrderId;
  @override
  String? get content;
  @override
  String? get authorId;
  @override
  String? get authorName;
  @override
  String? get createdAt;

  /// Create a copy of CommentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CommentResponseImplCopyWith<_$CommentResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AttachmentResponse _$AttachmentResponseFromJson(Map<String, dynamic> json) {
  return _AttachmentResponse.fromJson(json);
}

/// @nodoc
mixin _$AttachmentResponse {
  String? get id => throw _privateConstructorUsedError;
  String? get workOrderId => throw _privateConstructorUsedError;
  String? get fileName => throw _privateConstructorUsedError;
  String? get fileUrl => throw _privateConstructorUsedError;
  String? get fileType => throw _privateConstructorUsedError;
  int? get fileSize => throw _privateConstructorUsedError;
  String? get uploadedById => throw _privateConstructorUsedError;
  String? get uploadedByName => throw _privateConstructorUsedError;
  String? get uploadedAt => throw _privateConstructorUsedError;

  /// Serializes this AttachmentResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttachmentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttachmentResponseCopyWith<AttachmentResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttachmentResponseCopyWith<$Res> {
  factory $AttachmentResponseCopyWith(
          AttachmentResponse value, $Res Function(AttachmentResponse) then) =
      _$AttachmentResponseCopyWithImpl<$Res, AttachmentResponse>;
  @useResult
  $Res call(
      {String? id,
      String? workOrderId,
      String? fileName,
      String? fileUrl,
      String? fileType,
      int? fileSize,
      String? uploadedById,
      String? uploadedByName,
      String? uploadedAt});
}

/// @nodoc
class _$AttachmentResponseCopyWithImpl<$Res, $Val extends AttachmentResponse>
    implements $AttachmentResponseCopyWith<$Res> {
  _$AttachmentResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttachmentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workOrderId = freezed,
    Object? fileName = freezed,
    Object? fileUrl = freezed,
    Object? fileType = freezed,
    Object? fileSize = freezed,
    Object? uploadedById = freezed,
    Object? uploadedByName = freezed,
    Object? uploadedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      fileName: freezed == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String?,
      fileUrl: freezed == fileUrl
          ? _value.fileUrl
          : fileUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      fileType: freezed == fileType
          ? _value.fileType
          : fileType // ignore: cast_nullable_to_non_nullable
              as String?,
      fileSize: freezed == fileSize
          ? _value.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int?,
      uploadedById: freezed == uploadedById
          ? _value.uploadedById
          : uploadedById // ignore: cast_nullable_to_non_nullable
              as String?,
      uploadedByName: freezed == uploadedByName
          ? _value.uploadedByName
          : uploadedByName // ignore: cast_nullable_to_non_nullable
              as String?,
      uploadedAt: freezed == uploadedAt
          ? _value.uploadedAt
          : uploadedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AttachmentResponseImplCopyWith<$Res>
    implements $AttachmentResponseCopyWith<$Res> {
  factory _$$AttachmentResponseImplCopyWith(_$AttachmentResponseImpl value,
          $Res Function(_$AttachmentResponseImpl) then) =
      __$$AttachmentResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? workOrderId,
      String? fileName,
      String? fileUrl,
      String? fileType,
      int? fileSize,
      String? uploadedById,
      String? uploadedByName,
      String? uploadedAt});
}

/// @nodoc
class __$$AttachmentResponseImplCopyWithImpl<$Res>
    extends _$AttachmentResponseCopyWithImpl<$Res, _$AttachmentResponseImpl>
    implements _$$AttachmentResponseImplCopyWith<$Res> {
  __$$AttachmentResponseImplCopyWithImpl(_$AttachmentResponseImpl _value,
      $Res Function(_$AttachmentResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of AttachmentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workOrderId = freezed,
    Object? fileName = freezed,
    Object? fileUrl = freezed,
    Object? fileType = freezed,
    Object? fileSize = freezed,
    Object? uploadedById = freezed,
    Object? uploadedByName = freezed,
    Object? uploadedAt = freezed,
  }) {
    return _then(_$AttachmentResponseImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      fileName: freezed == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String?,
      fileUrl: freezed == fileUrl
          ? _value.fileUrl
          : fileUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      fileType: freezed == fileType
          ? _value.fileType
          : fileType // ignore: cast_nullable_to_non_nullable
              as String?,
      fileSize: freezed == fileSize
          ? _value.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int?,
      uploadedById: freezed == uploadedById
          ? _value.uploadedById
          : uploadedById // ignore: cast_nullable_to_non_nullable
              as String?,
      uploadedByName: freezed == uploadedByName
          ? _value.uploadedByName
          : uploadedByName // ignore: cast_nullable_to_non_nullable
              as String?,
      uploadedAt: freezed == uploadedAt
          ? _value.uploadedAt
          : uploadedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AttachmentResponseImpl implements _AttachmentResponse {
  const _$AttachmentResponseImpl(
      {this.id,
      this.workOrderId,
      this.fileName,
      this.fileUrl,
      this.fileType,
      this.fileSize,
      this.uploadedById,
      this.uploadedByName,
      this.uploadedAt});

  factory _$AttachmentResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttachmentResponseImplFromJson(json);

  @override
  final String? id;
  @override
  final String? workOrderId;
  @override
  final String? fileName;
  @override
  final String? fileUrl;
  @override
  final String? fileType;
  @override
  final int? fileSize;
  @override
  final String? uploadedById;
  @override
  final String? uploadedByName;
  @override
  final String? uploadedAt;

  @override
  String toString() {
    return 'AttachmentResponse(id: $id, workOrderId: $workOrderId, fileName: $fileName, fileUrl: $fileUrl, fileType: $fileType, fileSize: $fileSize, uploadedById: $uploadedById, uploadedByName: $uploadedByName, uploadedAt: $uploadedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttachmentResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workOrderId, workOrderId) ||
                other.workOrderId == workOrderId) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl) &&
            (identical(other.fileType, fileType) ||
                other.fileType == fileType) &&
            (identical(other.fileSize, fileSize) ||
                other.fileSize == fileSize) &&
            (identical(other.uploadedById, uploadedById) ||
                other.uploadedById == uploadedById) &&
            (identical(other.uploadedByName, uploadedByName) ||
                other.uploadedByName == uploadedByName) &&
            (identical(other.uploadedAt, uploadedAt) ||
                other.uploadedAt == uploadedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, workOrderId, fileName,
      fileUrl, fileType, fileSize, uploadedById, uploadedByName, uploadedAt);

  /// Create a copy of AttachmentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttachmentResponseImplCopyWith<_$AttachmentResponseImpl> get copyWith =>
      __$$AttachmentResponseImplCopyWithImpl<_$AttachmentResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttachmentResponseImplToJson(
      this,
    );
  }
}

abstract class _AttachmentResponse implements AttachmentResponse {
  const factory _AttachmentResponse(
      {final String? id,
      final String? workOrderId,
      final String? fileName,
      final String? fileUrl,
      final String? fileType,
      final int? fileSize,
      final String? uploadedById,
      final String? uploadedByName,
      final String? uploadedAt}) = _$AttachmentResponseImpl;

  factory _AttachmentResponse.fromJson(Map<String, dynamic> json) =
      _$AttachmentResponseImpl.fromJson;

  @override
  String? get id;
  @override
  String? get workOrderId;
  @override
  String? get fileName;
  @override
  String? get fileUrl;
  @override
  String? get fileType;
  @override
  int? get fileSize;
  @override
  String? get uploadedById;
  @override
  String? get uploadedByName;
  @override
  String? get uploadedAt;

  /// Create a copy of AttachmentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttachmentResponseImplCopyWith<_$AttachmentResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
