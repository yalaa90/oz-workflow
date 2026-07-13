// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'routing_operation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RoutingOperation _$RoutingOperationFromJson(Map<String, dynamic> json) {
  return _RoutingOperation.fromJson(json);
}

/// @nodoc
mixin _$RoutingOperation {
  String? get workCenter => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  double? get setupTime => throw _privateConstructorUsedError;
  double? get machineTime => throw _privateConstructorUsedError;
  double? get laborTime => throw _privateConstructorUsedError;
  int? get sequenceNumber => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;

  /// Serializes this RoutingOperation to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RoutingOperation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoutingOperationCopyWith<RoutingOperation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoutingOperationCopyWith<$Res> {
  factory $RoutingOperationCopyWith(
          RoutingOperation value, $Res Function(RoutingOperation) then) =
      _$RoutingOperationCopyWithImpl<$Res, RoutingOperation>;
  @useResult
  $Res call(
      {String? workCenter,
      String? description,
      double? setupTime,
      double? machineTime,
      double? laborTime,
      int? sequenceNumber,
      String? status});
}

/// @nodoc
class _$RoutingOperationCopyWithImpl<$Res, $Val extends RoutingOperation>
    implements $RoutingOperationCopyWith<$Res> {
  _$RoutingOperationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoutingOperation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workCenter = freezed,
    Object? description = freezed,
    Object? setupTime = freezed,
    Object? machineTime = freezed,
    Object? laborTime = freezed,
    Object? sequenceNumber = freezed,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      workCenter: freezed == workCenter
          ? _value.workCenter
          : workCenter // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      setupTime: freezed == setupTime
          ? _value.setupTime
          : setupTime // ignore: cast_nullable_to_non_nullable
              as double?,
      machineTime: freezed == machineTime
          ? _value.machineTime
          : machineTime // ignore: cast_nullable_to_non_nullable
              as double?,
      laborTime: freezed == laborTime
          ? _value.laborTime
          : laborTime // ignore: cast_nullable_to_non_nullable
              as double?,
      sequenceNumber: freezed == sequenceNumber
          ? _value.sequenceNumber
          : sequenceNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoutingOperationImplCopyWith<$Res>
    implements $RoutingOperationCopyWith<$Res> {
  factory _$$RoutingOperationImplCopyWith(_$RoutingOperationImpl value,
          $Res Function(_$RoutingOperationImpl) then) =
      __$$RoutingOperationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? workCenter,
      String? description,
      double? setupTime,
      double? machineTime,
      double? laborTime,
      int? sequenceNumber,
      String? status});
}

/// @nodoc
class __$$RoutingOperationImplCopyWithImpl<$Res>
    extends _$RoutingOperationCopyWithImpl<$Res, _$RoutingOperationImpl>
    implements _$$RoutingOperationImplCopyWith<$Res> {
  __$$RoutingOperationImplCopyWithImpl(_$RoutingOperationImpl _value,
      $Res Function(_$RoutingOperationImpl) _then)
      : super(_value, _then);

  /// Create a copy of RoutingOperation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workCenter = freezed,
    Object? description = freezed,
    Object? setupTime = freezed,
    Object? machineTime = freezed,
    Object? laborTime = freezed,
    Object? sequenceNumber = freezed,
    Object? status = freezed,
  }) {
    return _then(_$RoutingOperationImpl(
      workCenter: freezed == workCenter
          ? _value.workCenter
          : workCenter // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      setupTime: freezed == setupTime
          ? _value.setupTime
          : setupTime // ignore: cast_nullable_to_non_nullable
              as double?,
      machineTime: freezed == machineTime
          ? _value.machineTime
          : machineTime // ignore: cast_nullable_to_non_nullable
              as double?,
      laborTime: freezed == laborTime
          ? _value.laborTime
          : laborTime // ignore: cast_nullable_to_non_nullable
              as double?,
      sequenceNumber: freezed == sequenceNumber
          ? _value.sequenceNumber
          : sequenceNumber // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoutingOperationImpl extends _RoutingOperation {
  const _$RoutingOperationImpl(
      {this.workCenter,
      this.description,
      this.setupTime,
      this.machineTime,
      this.laborTime,
      this.sequenceNumber,
      this.status})
      : super._();

  factory _$RoutingOperationImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoutingOperationImplFromJson(json);

  @override
  final String? workCenter;
  @override
  final String? description;
  @override
  final double? setupTime;
  @override
  final double? machineTime;
  @override
  final double? laborTime;
  @override
  final int? sequenceNumber;
  @override
  final String? status;

  @override
  String toString() {
    return 'RoutingOperation(workCenter: $workCenter, description: $description, setupTime: $setupTime, machineTime: $machineTime, laborTime: $laborTime, sequenceNumber: $sequenceNumber, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoutingOperationImpl &&
            (identical(other.workCenter, workCenter) ||
                other.workCenter == workCenter) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.setupTime, setupTime) ||
                other.setupTime == setupTime) &&
            (identical(other.machineTime, machineTime) ||
                other.machineTime == machineTime) &&
            (identical(other.laborTime, laborTime) ||
                other.laborTime == laborTime) &&
            (identical(other.sequenceNumber, sequenceNumber) ||
                other.sequenceNumber == sequenceNumber) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, workCenter, description,
      setupTime, machineTime, laborTime, sequenceNumber, status);

  /// Create a copy of RoutingOperation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoutingOperationImplCopyWith<_$RoutingOperationImpl> get copyWith =>
      __$$RoutingOperationImplCopyWithImpl<_$RoutingOperationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoutingOperationImplToJson(
      this,
    );
  }
}

abstract class _RoutingOperation extends RoutingOperation {
  const factory _RoutingOperation(
      {final String? workCenter,
      final String? description,
      final double? setupTime,
      final double? machineTime,
      final double? laborTime,
      final int? sequenceNumber,
      final String? status}) = _$RoutingOperationImpl;
  const _RoutingOperation._() : super._();

  factory _RoutingOperation.fromJson(Map<String, dynamic> json) =
      _$RoutingOperationImpl.fromJson;

  @override
  String? get workCenter;
  @override
  String? get description;
  @override
  double? get setupTime;
  @override
  double? get machineTime;
  @override
  double? get laborTime;
  @override
  int? get sequenceNumber;
  @override
  String? get status;

  /// Create a copy of RoutingOperation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoutingOperationImplCopyWith<_$RoutingOperationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
