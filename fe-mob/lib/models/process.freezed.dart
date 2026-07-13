// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'process.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StartOperationRequest _$StartOperationRequestFromJson(
    Map<String, dynamic> json) {
  return _StartOperationRequest.fromJson(json);
}

/// @nodoc
mixin _$StartOperationRequest {
  String get workerId => throw _privateConstructorUsedError;
  String? get machineId => throw _privateConstructorUsedError;

  /// Serializes this StartOperationRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StartOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StartOperationRequestCopyWith<StartOperationRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StartOperationRequestCopyWith<$Res> {
  factory $StartOperationRequestCopyWith(StartOperationRequest value,
          $Res Function(StartOperationRequest) then) =
      _$StartOperationRequestCopyWithImpl<$Res, StartOperationRequest>;
  @useResult
  $Res call({String workerId, String? machineId});
}

/// @nodoc
class _$StartOperationRequestCopyWithImpl<$Res,
        $Val extends StartOperationRequest>
    implements $StartOperationRequestCopyWith<$Res> {
  _$StartOperationRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StartOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? machineId = freezed,
  }) {
    return _then(_value.copyWith(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StartOperationRequestImplCopyWith<$Res>
    implements $StartOperationRequestCopyWith<$Res> {
  factory _$$StartOperationRequestImplCopyWith(
          _$StartOperationRequestImpl value,
          $Res Function(_$StartOperationRequestImpl) then) =
      __$$StartOperationRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String workerId, String? machineId});
}

/// @nodoc
class __$$StartOperationRequestImplCopyWithImpl<$Res>
    extends _$StartOperationRequestCopyWithImpl<$Res,
        _$StartOperationRequestImpl>
    implements _$$StartOperationRequestImplCopyWith<$Res> {
  __$$StartOperationRequestImplCopyWithImpl(_$StartOperationRequestImpl _value,
      $Res Function(_$StartOperationRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of StartOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? machineId = freezed,
  }) {
    return _then(_$StartOperationRequestImpl(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StartOperationRequestImpl implements _StartOperationRequest {
  const _$StartOperationRequestImpl({required this.workerId, this.machineId});

  factory _$StartOperationRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$StartOperationRequestImplFromJson(json);

  @override
  final String workerId;
  @override
  final String? machineId;

  @override
  String toString() {
    return 'StartOperationRequest(workerId: $workerId, machineId: $machineId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StartOperationRequestImpl &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.machineId, machineId) ||
                other.machineId == machineId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, workerId, machineId);

  /// Create a copy of StartOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StartOperationRequestImplCopyWith<_$StartOperationRequestImpl>
      get copyWith => __$$StartOperationRequestImplCopyWithImpl<
          _$StartOperationRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StartOperationRequestImplToJson(
      this,
    );
  }
}

abstract class _StartOperationRequest implements StartOperationRequest {
  const factory _StartOperationRequest(
      {required final String workerId,
      final String? machineId}) = _$StartOperationRequestImpl;

  factory _StartOperationRequest.fromJson(Map<String, dynamic> json) =
      _$StartOperationRequestImpl.fromJson;

  @override
  String get workerId;
  @override
  String? get machineId;

  /// Create a copy of StartOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StartOperationRequestImplCopyWith<_$StartOperationRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PauseOperationRequest _$PauseOperationRequestFromJson(
    Map<String, dynamic> json) {
  return _PauseOperationRequest.fromJson(json);
}

/// @nodoc
mixin _$PauseOperationRequest {
  String? get reason => throw _privateConstructorUsedError;

  /// Serializes this PauseOperationRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PauseOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PauseOperationRequestCopyWith<PauseOperationRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PauseOperationRequestCopyWith<$Res> {
  factory $PauseOperationRequestCopyWith(PauseOperationRequest value,
          $Res Function(PauseOperationRequest) then) =
      _$PauseOperationRequestCopyWithImpl<$Res, PauseOperationRequest>;
  @useResult
  $Res call({String? reason});
}

/// @nodoc
class _$PauseOperationRequestCopyWithImpl<$Res,
        $Val extends PauseOperationRequest>
    implements $PauseOperationRequestCopyWith<$Res> {
  _$PauseOperationRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PauseOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reason = freezed,
  }) {
    return _then(_value.copyWith(
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PauseOperationRequestImplCopyWith<$Res>
    implements $PauseOperationRequestCopyWith<$Res> {
  factory _$$PauseOperationRequestImplCopyWith(
          _$PauseOperationRequestImpl value,
          $Res Function(_$PauseOperationRequestImpl) then) =
      __$$PauseOperationRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? reason});
}

/// @nodoc
class __$$PauseOperationRequestImplCopyWithImpl<$Res>
    extends _$PauseOperationRequestCopyWithImpl<$Res,
        _$PauseOperationRequestImpl>
    implements _$$PauseOperationRequestImplCopyWith<$Res> {
  __$$PauseOperationRequestImplCopyWithImpl(_$PauseOperationRequestImpl _value,
      $Res Function(_$PauseOperationRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of PauseOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reason = freezed,
  }) {
    return _then(_$PauseOperationRequestImpl(
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PauseOperationRequestImpl implements _PauseOperationRequest {
  const _$PauseOperationRequestImpl({this.reason});

  factory _$PauseOperationRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$PauseOperationRequestImplFromJson(json);

  @override
  final String? reason;

  @override
  String toString() {
    return 'PauseOperationRequest(reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PauseOperationRequestImpl &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, reason);

  /// Create a copy of PauseOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PauseOperationRequestImplCopyWith<_$PauseOperationRequestImpl>
      get copyWith => __$$PauseOperationRequestImplCopyWithImpl<
          _$PauseOperationRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PauseOperationRequestImplToJson(
      this,
    );
  }
}

abstract class _PauseOperationRequest implements PauseOperationRequest {
  const factory _PauseOperationRequest({final String? reason}) =
      _$PauseOperationRequestImpl;

  factory _PauseOperationRequest.fromJson(Map<String, dynamic> json) =
      _$PauseOperationRequestImpl.fromJson;

  @override
  String? get reason;

  /// Create a copy of PauseOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PauseOperationRequestImplCopyWith<_$PauseOperationRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

FinishOperationRequest _$FinishOperationRequestFromJson(
    Map<String, dynamic> json) {
  return _FinishOperationRequest.fromJson(json);
}

/// @nodoc
mixin _$FinishOperationRequest {
  double? get quantityProduced => throw _privateConstructorUsedError;
  double? get quantityScrapped => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this FinishOperationRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinishOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinishOperationRequestCopyWith<FinishOperationRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinishOperationRequestCopyWith<$Res> {
  factory $FinishOperationRequestCopyWith(FinishOperationRequest value,
          $Res Function(FinishOperationRequest) then) =
      _$FinishOperationRequestCopyWithImpl<$Res, FinishOperationRequest>;
  @useResult
  $Res call(
      {double? quantityProduced, double? quantityScrapped, String? notes});
}

/// @nodoc
class _$FinishOperationRequestCopyWithImpl<$Res,
        $Val extends FinishOperationRequest>
    implements $FinishOperationRequestCopyWith<$Res> {
  _$FinishOperationRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinishOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantityProduced = freezed,
    Object? quantityScrapped = freezed,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      quantityProduced: freezed == quantityProduced
          ? _value.quantityProduced
          : quantityProduced // ignore: cast_nullable_to_non_nullable
              as double?,
      quantityScrapped: freezed == quantityScrapped
          ? _value.quantityScrapped
          : quantityScrapped // ignore: cast_nullable_to_non_nullable
              as double?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FinishOperationRequestImplCopyWith<$Res>
    implements $FinishOperationRequestCopyWith<$Res> {
  factory _$$FinishOperationRequestImplCopyWith(
          _$FinishOperationRequestImpl value,
          $Res Function(_$FinishOperationRequestImpl) then) =
      __$$FinishOperationRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double? quantityProduced, double? quantityScrapped, String? notes});
}

/// @nodoc
class __$$FinishOperationRequestImplCopyWithImpl<$Res>
    extends _$FinishOperationRequestCopyWithImpl<$Res,
        _$FinishOperationRequestImpl>
    implements _$$FinishOperationRequestImplCopyWith<$Res> {
  __$$FinishOperationRequestImplCopyWithImpl(
      _$FinishOperationRequestImpl _value,
      $Res Function(_$FinishOperationRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of FinishOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? quantityProduced = freezed,
    Object? quantityScrapped = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$FinishOperationRequestImpl(
      quantityProduced: freezed == quantityProduced
          ? _value.quantityProduced
          : quantityProduced // ignore: cast_nullable_to_non_nullable
              as double?,
      quantityScrapped: freezed == quantityScrapped
          ? _value.quantityScrapped
          : quantityScrapped // ignore: cast_nullable_to_non_nullable
              as double?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FinishOperationRequestImpl implements _FinishOperationRequest {
  const _$FinishOperationRequestImpl(
      {this.quantityProduced, this.quantityScrapped, this.notes});

  factory _$FinishOperationRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinishOperationRequestImplFromJson(json);

  @override
  final double? quantityProduced;
  @override
  final double? quantityScrapped;
  @override
  final String? notes;

  @override
  String toString() {
    return 'FinishOperationRequest(quantityProduced: $quantityProduced, quantityScrapped: $quantityScrapped, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinishOperationRequestImpl &&
            (identical(other.quantityProduced, quantityProduced) ||
                other.quantityProduced == quantityProduced) &&
            (identical(other.quantityScrapped, quantityScrapped) ||
                other.quantityScrapped == quantityScrapped) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, quantityProduced, quantityScrapped, notes);

  /// Create a copy of FinishOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinishOperationRequestImplCopyWith<_$FinishOperationRequestImpl>
      get copyWith => __$$FinishOperationRequestImplCopyWithImpl<
          _$FinishOperationRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FinishOperationRequestImplToJson(
      this,
    );
  }
}

abstract class _FinishOperationRequest implements FinishOperationRequest {
  const factory _FinishOperationRequest(
      {final double? quantityProduced,
      final double? quantityScrapped,
      final String? notes}) = _$FinishOperationRequestImpl;

  factory _FinishOperationRequest.fromJson(Map<String, dynamic> json) =
      _$FinishOperationRequestImpl.fromJson;

  @override
  double? get quantityProduced;
  @override
  double? get quantityScrapped;
  @override
  String? get notes;

  /// Create a copy of FinishOperationRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinishOperationRequestImplCopyWith<_$FinishOperationRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ScanBarcodeRequest _$ScanBarcodeRequestFromJson(Map<String, dynamic> json) {
  return _ScanBarcodeRequest.fromJson(json);
}

/// @nodoc
mixin _$ScanBarcodeRequest {
  String get workerId => throw _privateConstructorUsedError;
  String get barcode => throw _privateConstructorUsedError;
  String? get operationId => throw _privateConstructorUsedError;

  /// Serializes this ScanBarcodeRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ScanBarcodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ScanBarcodeRequestCopyWith<ScanBarcodeRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScanBarcodeRequestCopyWith<$Res> {
  factory $ScanBarcodeRequestCopyWith(
          ScanBarcodeRequest value, $Res Function(ScanBarcodeRequest) then) =
      _$ScanBarcodeRequestCopyWithImpl<$Res, ScanBarcodeRequest>;
  @useResult
  $Res call({String workerId, String barcode, String? operationId});
}

/// @nodoc
class _$ScanBarcodeRequestCopyWithImpl<$Res, $Val extends ScanBarcodeRequest>
    implements $ScanBarcodeRequestCopyWith<$Res> {
  _$ScanBarcodeRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ScanBarcodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? barcode = null,
    Object? operationId = freezed,
  }) {
    return _then(_value.copyWith(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      barcode: null == barcode
          ? _value.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ScanBarcodeRequestImplCopyWith<$Res>
    implements $ScanBarcodeRequestCopyWith<$Res> {
  factory _$$ScanBarcodeRequestImplCopyWith(_$ScanBarcodeRequestImpl value,
          $Res Function(_$ScanBarcodeRequestImpl) then) =
      __$$ScanBarcodeRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String workerId, String barcode, String? operationId});
}

/// @nodoc
class __$$ScanBarcodeRequestImplCopyWithImpl<$Res>
    extends _$ScanBarcodeRequestCopyWithImpl<$Res, _$ScanBarcodeRequestImpl>
    implements _$$ScanBarcodeRequestImplCopyWith<$Res> {
  __$$ScanBarcodeRequestImplCopyWithImpl(_$ScanBarcodeRequestImpl _value,
      $Res Function(_$ScanBarcodeRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of ScanBarcodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? barcode = null,
    Object? operationId = freezed,
  }) {
    return _then(_$ScanBarcodeRequestImpl(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      barcode: null == barcode
          ? _value.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ScanBarcodeRequestImpl implements _ScanBarcodeRequest {
  const _$ScanBarcodeRequestImpl(
      {required this.workerId, required this.barcode, this.operationId});

  factory _$ScanBarcodeRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScanBarcodeRequestImplFromJson(json);

  @override
  final String workerId;
  @override
  final String barcode;
  @override
  final String? operationId;

  @override
  String toString() {
    return 'ScanBarcodeRequest(workerId: $workerId, barcode: $barcode, operationId: $operationId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScanBarcodeRequestImpl &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, workerId, barcode, operationId);

  /// Create a copy of ScanBarcodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScanBarcodeRequestImplCopyWith<_$ScanBarcodeRequestImpl> get copyWith =>
      __$$ScanBarcodeRequestImplCopyWithImpl<_$ScanBarcodeRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ScanBarcodeRequestImplToJson(
      this,
    );
  }
}

abstract class _ScanBarcodeRequest implements ScanBarcodeRequest {
  const factory _ScanBarcodeRequest(
      {required final String workerId,
      required final String barcode,
      final String? operationId}) = _$ScanBarcodeRequestImpl;

  factory _ScanBarcodeRequest.fromJson(Map<String, dynamic> json) =
      _$ScanBarcodeRequestImpl.fromJson;

  @override
  String get workerId;
  @override
  String get barcode;
  @override
  String? get operationId;

  /// Create a copy of ScanBarcodeRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScanBarcodeRequestImplCopyWith<_$ScanBarcodeRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ScanQrRequest _$ScanQrRequestFromJson(Map<String, dynamic> json) {
  return _ScanQrRequest.fromJson(json);
}

/// @nodoc
mixin _$ScanQrRequest {
  String get workerId => throw _privateConstructorUsedError;
  String get qrData => throw _privateConstructorUsedError;
  String? get operationId => throw _privateConstructorUsedError;

  /// Serializes this ScanQrRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ScanQrRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ScanQrRequestCopyWith<ScanQrRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScanQrRequestCopyWith<$Res> {
  factory $ScanQrRequestCopyWith(
          ScanQrRequest value, $Res Function(ScanQrRequest) then) =
      _$ScanQrRequestCopyWithImpl<$Res, ScanQrRequest>;
  @useResult
  $Res call({String workerId, String qrData, String? operationId});
}

/// @nodoc
class _$ScanQrRequestCopyWithImpl<$Res, $Val extends ScanQrRequest>
    implements $ScanQrRequestCopyWith<$Res> {
  _$ScanQrRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ScanQrRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? qrData = null,
    Object? operationId = freezed,
  }) {
    return _then(_value.copyWith(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      qrData: null == qrData
          ? _value.qrData
          : qrData // ignore: cast_nullable_to_non_nullable
              as String,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ScanQrRequestImplCopyWith<$Res>
    implements $ScanQrRequestCopyWith<$Res> {
  factory _$$ScanQrRequestImplCopyWith(
          _$ScanQrRequestImpl value, $Res Function(_$ScanQrRequestImpl) then) =
      __$$ScanQrRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String workerId, String qrData, String? operationId});
}

/// @nodoc
class __$$ScanQrRequestImplCopyWithImpl<$Res>
    extends _$ScanQrRequestCopyWithImpl<$Res, _$ScanQrRequestImpl>
    implements _$$ScanQrRequestImplCopyWith<$Res> {
  __$$ScanQrRequestImplCopyWithImpl(
      _$ScanQrRequestImpl _value, $Res Function(_$ScanQrRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of ScanQrRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? qrData = null,
    Object? operationId = freezed,
  }) {
    return _then(_$ScanQrRequestImpl(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      qrData: null == qrData
          ? _value.qrData
          : qrData // ignore: cast_nullable_to_non_nullable
              as String,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ScanQrRequestImpl implements _ScanQrRequest {
  const _$ScanQrRequestImpl(
      {required this.workerId, required this.qrData, this.operationId});

  factory _$ScanQrRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScanQrRequestImplFromJson(json);

  @override
  final String workerId;
  @override
  final String qrData;
  @override
  final String? operationId;

  @override
  String toString() {
    return 'ScanQrRequest(workerId: $workerId, qrData: $qrData, operationId: $operationId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScanQrRequestImpl &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.qrData, qrData) || other.qrData == qrData) &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, workerId, qrData, operationId);

  /// Create a copy of ScanQrRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScanQrRequestImplCopyWith<_$ScanQrRequestImpl> get copyWith =>
      __$$ScanQrRequestImplCopyWithImpl<_$ScanQrRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ScanQrRequestImplToJson(
      this,
    );
  }
}

abstract class _ScanQrRequest implements ScanQrRequest {
  const factory _ScanQrRequest(
      {required final String workerId,
      required final String qrData,
      final String? operationId}) = _$ScanQrRequestImpl;

  factory _ScanQrRequest.fromJson(Map<String, dynamic> json) =
      _$ScanQrRequestImpl.fromJson;

  @override
  String get workerId;
  @override
  String get qrData;
  @override
  String? get operationId;

  /// Create a copy of ScanQrRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScanQrRequestImplCopyWith<_$ScanQrRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ScanResultResponse _$ScanResultResponseFromJson(Map<String, dynamic> json) {
  return _ScanResultResponse.fromJson(json);
}

/// @nodoc
mixin _$ScanResultResponse {
  bool get valid => throw _privateConstructorUsedError;
  String? get operationId => throw _privateConstructorUsedError;
  String? get operationName => throw _privateConstructorUsedError;
  String? get workOrderNumber => throw _privateConstructorUsedError;
  String? get productName => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  String? get scannedAt => throw _privateConstructorUsedError;

  /// Serializes this ScanResultResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ScanResultResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ScanResultResponseCopyWith<ScanResultResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScanResultResponseCopyWith<$Res> {
  factory $ScanResultResponseCopyWith(
          ScanResultResponse value, $Res Function(ScanResultResponse) then) =
      _$ScanResultResponseCopyWithImpl<$Res, ScanResultResponse>;
  @useResult
  $Res call(
      {bool valid,
      String? operationId,
      String? operationName,
      String? workOrderNumber,
      String? productName,
      String? message,
      String? scannedAt});
}

/// @nodoc
class _$ScanResultResponseCopyWithImpl<$Res, $Val extends ScanResultResponse>
    implements $ScanResultResponseCopyWith<$Res> {
  _$ScanResultResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ScanResultResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? valid = null,
    Object? operationId = freezed,
    Object? operationName = freezed,
    Object? workOrderNumber = freezed,
    Object? productName = freezed,
    Object? message = freezed,
    Object? scannedAt = freezed,
  }) {
    return _then(_value.copyWith(
      valid: null == valid
          ? _value.valid
          : valid // ignore: cast_nullable_to_non_nullable
              as bool,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      operationName: freezed == operationName
          ? _value.operationName
          : operationName // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderNumber: freezed == workOrderNumber
          ? _value.workOrderNumber
          : workOrderNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      scannedAt: freezed == scannedAt
          ? _value.scannedAt
          : scannedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ScanResultResponseImplCopyWith<$Res>
    implements $ScanResultResponseCopyWith<$Res> {
  factory _$$ScanResultResponseImplCopyWith(_$ScanResultResponseImpl value,
          $Res Function(_$ScanResultResponseImpl) then) =
      __$$ScanResultResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool valid,
      String? operationId,
      String? operationName,
      String? workOrderNumber,
      String? productName,
      String? message,
      String? scannedAt});
}

/// @nodoc
class __$$ScanResultResponseImplCopyWithImpl<$Res>
    extends _$ScanResultResponseCopyWithImpl<$Res, _$ScanResultResponseImpl>
    implements _$$ScanResultResponseImplCopyWith<$Res> {
  __$$ScanResultResponseImplCopyWithImpl(_$ScanResultResponseImpl _value,
      $Res Function(_$ScanResultResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of ScanResultResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? valid = null,
    Object? operationId = freezed,
    Object? operationName = freezed,
    Object? workOrderNumber = freezed,
    Object? productName = freezed,
    Object? message = freezed,
    Object? scannedAt = freezed,
  }) {
    return _then(_$ScanResultResponseImpl(
      valid: null == valid
          ? _value.valid
          : valid // ignore: cast_nullable_to_non_nullable
              as bool,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      operationName: freezed == operationName
          ? _value.operationName
          : operationName // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderNumber: freezed == workOrderNumber
          ? _value.workOrderNumber
          : workOrderNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      scannedAt: freezed == scannedAt
          ? _value.scannedAt
          : scannedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ScanResultResponseImpl implements _ScanResultResponse {
  const _$ScanResultResponseImpl(
      {this.valid = false,
      this.operationId,
      this.operationName,
      this.workOrderNumber,
      this.productName,
      this.message,
      this.scannedAt});

  factory _$ScanResultResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScanResultResponseImplFromJson(json);

  @override
  @JsonKey()
  final bool valid;
  @override
  final String? operationId;
  @override
  final String? operationName;
  @override
  final String? workOrderNumber;
  @override
  final String? productName;
  @override
  final String? message;
  @override
  final String? scannedAt;

  @override
  String toString() {
    return 'ScanResultResponse(valid: $valid, operationId: $operationId, operationName: $operationName, workOrderNumber: $workOrderNumber, productName: $productName, message: $message, scannedAt: $scannedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScanResultResponseImpl &&
            (identical(other.valid, valid) || other.valid == valid) &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.operationName, operationName) ||
                other.operationName == operationName) &&
            (identical(other.workOrderNumber, workOrderNumber) ||
                other.workOrderNumber == workOrderNumber) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.scannedAt, scannedAt) ||
                other.scannedAt == scannedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, valid, operationId,
      operationName, workOrderNumber, productName, message, scannedAt);

  /// Create a copy of ScanResultResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScanResultResponseImplCopyWith<_$ScanResultResponseImpl> get copyWith =>
      __$$ScanResultResponseImplCopyWithImpl<_$ScanResultResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ScanResultResponseImplToJson(
      this,
    );
  }
}

abstract class _ScanResultResponse implements ScanResultResponse {
  const factory _ScanResultResponse(
      {final bool valid,
      final String? operationId,
      final String? operationName,
      final String? workOrderNumber,
      final String? productName,
      final String? message,
      final String? scannedAt}) = _$ScanResultResponseImpl;

  factory _ScanResultResponse.fromJson(Map<String, dynamic> json) =
      _$ScanResultResponseImpl.fromJson;

  @override
  bool get valid;
  @override
  String? get operationId;
  @override
  String? get operationName;
  @override
  String? get workOrderNumber;
  @override
  String? get productName;
  @override
  String? get message;
  @override
  String? get scannedAt;

  /// Create a copy of ScanResultResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScanResultResponseImplCopyWith<_$ScanResultResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkInstructionResponse _$WorkInstructionResponseFromJson(
    Map<String, dynamic> json) {
  return _WorkInstructionResponse.fromJson(json);
}

/// @nodoc
mixin _$WorkInstructionResponse {
  String? get operationId => throw _privateConstructorUsedError;
  String? get operationName => throw _privateConstructorUsedError;
  String? get operationType => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  List<String> get steps => throw _privateConstructorUsedError;
  String? get safetyNotes => throw _privateConstructorUsedError;
  String? get qualityRequirements => throw _privateConstructorUsedError;
  List<String> get attachments => throw _privateConstructorUsedError;

  /// Serializes this WorkInstructionResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkInstructionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkInstructionResponseCopyWith<WorkInstructionResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkInstructionResponseCopyWith<$Res> {
  factory $WorkInstructionResponseCopyWith(WorkInstructionResponse value,
          $Res Function(WorkInstructionResponse) then) =
      _$WorkInstructionResponseCopyWithImpl<$Res, WorkInstructionResponse>;
  @useResult
  $Res call(
      {String? operationId,
      String? operationName,
      String? operationType,
      String? description,
      List<String> steps,
      String? safetyNotes,
      String? qualityRequirements,
      List<String> attachments});
}

/// @nodoc
class _$WorkInstructionResponseCopyWithImpl<$Res,
        $Val extends WorkInstructionResponse>
    implements $WorkInstructionResponseCopyWith<$Res> {
  _$WorkInstructionResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkInstructionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? operationId = freezed,
    Object? operationName = freezed,
    Object? operationType = freezed,
    Object? description = freezed,
    Object? steps = null,
    Object? safetyNotes = freezed,
    Object? qualityRequirements = freezed,
    Object? attachments = null,
  }) {
    return _then(_value.copyWith(
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      operationName: freezed == operationName
          ? _value.operationName
          : operationName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationType: freezed == operationType
          ? _value.operationType
          : operationType // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      steps: null == steps
          ? _value.steps
          : steps // ignore: cast_nullable_to_non_nullable
              as List<String>,
      safetyNotes: freezed == safetyNotes
          ? _value.safetyNotes
          : safetyNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      qualityRequirements: freezed == qualityRequirements
          ? _value.qualityRequirements
          : qualityRequirements // ignore: cast_nullable_to_non_nullable
              as String?,
      attachments: null == attachments
          ? _value.attachments
          : attachments // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkInstructionResponseImplCopyWith<$Res>
    implements $WorkInstructionResponseCopyWith<$Res> {
  factory _$$WorkInstructionResponseImplCopyWith(
          _$WorkInstructionResponseImpl value,
          $Res Function(_$WorkInstructionResponseImpl) then) =
      __$$WorkInstructionResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? operationId,
      String? operationName,
      String? operationType,
      String? description,
      List<String> steps,
      String? safetyNotes,
      String? qualityRequirements,
      List<String> attachments});
}

/// @nodoc
class __$$WorkInstructionResponseImplCopyWithImpl<$Res>
    extends _$WorkInstructionResponseCopyWithImpl<$Res,
        _$WorkInstructionResponseImpl>
    implements _$$WorkInstructionResponseImplCopyWith<$Res> {
  __$$WorkInstructionResponseImplCopyWithImpl(
      _$WorkInstructionResponseImpl _value,
      $Res Function(_$WorkInstructionResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkInstructionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? operationId = freezed,
    Object? operationName = freezed,
    Object? operationType = freezed,
    Object? description = freezed,
    Object? steps = null,
    Object? safetyNotes = freezed,
    Object? qualityRequirements = freezed,
    Object? attachments = null,
  }) {
    return _then(_$WorkInstructionResponseImpl(
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      operationName: freezed == operationName
          ? _value.operationName
          : operationName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationType: freezed == operationType
          ? _value.operationType
          : operationType // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      steps: null == steps
          ? _value._steps
          : steps // ignore: cast_nullable_to_non_nullable
              as List<String>,
      safetyNotes: freezed == safetyNotes
          ? _value.safetyNotes
          : safetyNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      qualityRequirements: freezed == qualityRequirements
          ? _value.qualityRequirements
          : qualityRequirements // ignore: cast_nullable_to_non_nullable
              as String?,
      attachments: null == attachments
          ? _value._attachments
          : attachments // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkInstructionResponseImpl implements _WorkInstructionResponse {
  const _$WorkInstructionResponseImpl(
      {this.operationId,
      this.operationName,
      this.operationType,
      this.description,
      final List<String> steps = const [],
      this.safetyNotes,
      this.qualityRequirements,
      final List<String> attachments = const []})
      : _steps = steps,
        _attachments = attachments;

  factory _$WorkInstructionResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkInstructionResponseImplFromJson(json);

  @override
  final String? operationId;
  @override
  final String? operationName;
  @override
  final String? operationType;
  @override
  final String? description;
  final List<String> _steps;
  @override
  @JsonKey()
  List<String> get steps {
    if (_steps is EqualUnmodifiableListView) return _steps;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_steps);
  }

  @override
  final String? safetyNotes;
  @override
  final String? qualityRequirements;
  final List<String> _attachments;
  @override
  @JsonKey()
  List<String> get attachments {
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachments);
  }

  @override
  String toString() {
    return 'WorkInstructionResponse(operationId: $operationId, operationName: $operationName, operationType: $operationType, description: $description, steps: $steps, safetyNotes: $safetyNotes, qualityRequirements: $qualityRequirements, attachments: $attachments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkInstructionResponseImpl &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.operationName, operationName) ||
                other.operationName == operationName) &&
            (identical(other.operationType, operationType) ||
                other.operationType == operationType) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._steps, _steps) &&
            (identical(other.safetyNotes, safetyNotes) ||
                other.safetyNotes == safetyNotes) &&
            (identical(other.qualityRequirements, qualityRequirements) ||
                other.qualityRequirements == qualityRequirements) &&
            const DeepCollectionEquality()
                .equals(other._attachments, _attachments));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      operationId,
      operationName,
      operationType,
      description,
      const DeepCollectionEquality().hash(_steps),
      safetyNotes,
      qualityRequirements,
      const DeepCollectionEquality().hash(_attachments));

  /// Create a copy of WorkInstructionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkInstructionResponseImplCopyWith<_$WorkInstructionResponseImpl>
      get copyWith => __$$WorkInstructionResponseImplCopyWithImpl<
          _$WorkInstructionResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkInstructionResponseImplToJson(
      this,
    );
  }
}

abstract class _WorkInstructionResponse implements WorkInstructionResponse {
  const factory _WorkInstructionResponse(
      {final String? operationId,
      final String? operationName,
      final String? operationType,
      final String? description,
      final List<String> steps,
      final String? safetyNotes,
      final String? qualityRequirements,
      final List<String> attachments}) = _$WorkInstructionResponseImpl;

  factory _WorkInstructionResponse.fromJson(Map<String, dynamic> json) =
      _$WorkInstructionResponseImpl.fromJson;

  @override
  String? get operationId;
  @override
  String? get operationName;
  @override
  String? get operationType;
  @override
  String? get description;
  @override
  List<String> get steps;
  @override
  String? get safetyNotes;
  @override
  String? get qualityRequirements;
  @override
  List<String> get attachments;

  /// Create a copy of WorkInstructionResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkInstructionResponseImplCopyWith<_$WorkInstructionResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SubmitOperatorNoteRequest _$SubmitOperatorNoteRequestFromJson(
    Map<String, dynamic> json) {
  return _SubmitOperatorNoteRequest.fromJson(json);
}

/// @nodoc
mixin _$SubmitOperatorNoteRequest {
  String get operationId => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;

  /// Serializes this SubmitOperatorNoteRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubmitOperatorNoteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubmitOperatorNoteRequestCopyWith<SubmitOperatorNoteRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubmitOperatorNoteRequestCopyWith<$Res> {
  factory $SubmitOperatorNoteRequestCopyWith(SubmitOperatorNoteRequest value,
          $Res Function(SubmitOperatorNoteRequest) then) =
      _$SubmitOperatorNoteRequestCopyWithImpl<$Res, SubmitOperatorNoteRequest>;
  @useResult
  $Res call({String operationId, String content});
}

/// @nodoc
class _$SubmitOperatorNoteRequestCopyWithImpl<$Res,
        $Val extends SubmitOperatorNoteRequest>
    implements $SubmitOperatorNoteRequestCopyWith<$Res> {
  _$SubmitOperatorNoteRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubmitOperatorNoteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? operationId = null,
    Object? content = null,
  }) {
    return _then(_value.copyWith(
      operationId: null == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubmitOperatorNoteRequestImplCopyWith<$Res>
    implements $SubmitOperatorNoteRequestCopyWith<$Res> {
  factory _$$SubmitOperatorNoteRequestImplCopyWith(
          _$SubmitOperatorNoteRequestImpl value,
          $Res Function(_$SubmitOperatorNoteRequestImpl) then) =
      __$$SubmitOperatorNoteRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String operationId, String content});
}

/// @nodoc
class __$$SubmitOperatorNoteRequestImplCopyWithImpl<$Res>
    extends _$SubmitOperatorNoteRequestCopyWithImpl<$Res,
        _$SubmitOperatorNoteRequestImpl>
    implements _$$SubmitOperatorNoteRequestImplCopyWith<$Res> {
  __$$SubmitOperatorNoteRequestImplCopyWithImpl(
      _$SubmitOperatorNoteRequestImpl _value,
      $Res Function(_$SubmitOperatorNoteRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubmitOperatorNoteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? operationId = null,
    Object? content = null,
  }) {
    return _then(_$SubmitOperatorNoteRequestImpl(
      operationId: null == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubmitOperatorNoteRequestImpl implements _SubmitOperatorNoteRequest {
  const _$SubmitOperatorNoteRequestImpl(
      {required this.operationId, required this.content});

  factory _$SubmitOperatorNoteRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubmitOperatorNoteRequestImplFromJson(json);

  @override
  final String operationId;
  @override
  final String content;

  @override
  String toString() {
    return 'SubmitOperatorNoteRequest(operationId: $operationId, content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmitOperatorNoteRequestImpl &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.content, content) || other.content == content));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, operationId, content);

  /// Create a copy of SubmitOperatorNoteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmitOperatorNoteRequestImplCopyWith<_$SubmitOperatorNoteRequestImpl>
      get copyWith => __$$SubmitOperatorNoteRequestImplCopyWithImpl<
          _$SubmitOperatorNoteRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubmitOperatorNoteRequestImplToJson(
      this,
    );
  }
}

abstract class _SubmitOperatorNoteRequest implements SubmitOperatorNoteRequest {
  const factory _SubmitOperatorNoteRequest(
      {required final String operationId,
      required final String content}) = _$SubmitOperatorNoteRequestImpl;

  factory _SubmitOperatorNoteRequest.fromJson(Map<String, dynamic> json) =
      _$SubmitOperatorNoteRequestImpl.fromJson;

  @override
  String get operationId;
  @override
  String get content;

  /// Create a copy of SubmitOperatorNoteRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubmitOperatorNoteRequestImplCopyWith<_$SubmitOperatorNoteRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
