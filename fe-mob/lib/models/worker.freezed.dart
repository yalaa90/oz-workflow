// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'worker.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Worker _$WorkerFromJson(Map<String, dynamic> json) {
  return _Worker.fromJson(json);
}

/// @nodoc
mixin _$Worker {
  String get id => throw _privateConstructorUsedError;
  String get employeeId => throw _privateConstructorUsedError;
  String get firstName => throw _privateConstructorUsedError;
  String get lastName => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get departmentId => throw _privateConstructorUsedError;
  String? get departmentName => throw _privateConstructorUsedError;
  WorkerRole get role => throw _privateConstructorUsedError;
  String? get shiftId => throw _privateConstructorUsedError;
  String? get shiftName => throw _privateConstructorUsedError;
  List<String> get skills => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this Worker to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Worker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkerCopyWith<Worker> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkerCopyWith<$Res> {
  factory $WorkerCopyWith(Worker value, $Res Function(Worker) then) =
      _$WorkerCopyWithImpl<$Res, Worker>;
  @useResult
  $Res call(
      {String id,
      String employeeId,
      String firstName,
      String lastName,
      String? email,
      String? departmentId,
      String? departmentName,
      WorkerRole role,
      String? shiftId,
      String? shiftName,
      List<String> skills,
      bool isActive});
}

/// @nodoc
class _$WorkerCopyWithImpl<$Res, $Val extends Worker>
    implements $WorkerCopyWith<$Res> {
  _$WorkerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Worker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? employeeId = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? email = freezed,
    Object? departmentId = freezed,
    Object? departmentName = freezed,
    Object? role = null,
    Object? shiftId = freezed,
    Object? shiftName = freezed,
    Object? skills = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      employeeId: null == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentId: freezed == departmentId
          ? _value.departmentId
          : departmentId // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentName: freezed == departmentName
          ? _value.departmentName
          : departmentName // ignore: cast_nullable_to_non_nullable
              as String?,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as WorkerRole,
      shiftId: freezed == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftName: freezed == shiftName
          ? _value.shiftName
          : shiftName // ignore: cast_nullable_to_non_nullable
              as String?,
      skills: null == skills
          ? _value.skills
          : skills // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkerImplCopyWith<$Res> implements $WorkerCopyWith<$Res> {
  factory _$$WorkerImplCopyWith(
          _$WorkerImpl value, $Res Function(_$WorkerImpl) then) =
      __$$WorkerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String employeeId,
      String firstName,
      String lastName,
      String? email,
      String? departmentId,
      String? departmentName,
      WorkerRole role,
      String? shiftId,
      String? shiftName,
      List<String> skills,
      bool isActive});
}

/// @nodoc
class __$$WorkerImplCopyWithImpl<$Res>
    extends _$WorkerCopyWithImpl<$Res, _$WorkerImpl>
    implements _$$WorkerImplCopyWith<$Res> {
  __$$WorkerImplCopyWithImpl(
      _$WorkerImpl _value, $Res Function(_$WorkerImpl) _then)
      : super(_value, _then);

  /// Create a copy of Worker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? employeeId = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? email = freezed,
    Object? departmentId = freezed,
    Object? departmentName = freezed,
    Object? role = null,
    Object? shiftId = freezed,
    Object? shiftName = freezed,
    Object? skills = null,
    Object? isActive = null,
  }) {
    return _then(_$WorkerImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      employeeId: null == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentId: freezed == departmentId
          ? _value.departmentId
          : departmentId // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentName: freezed == departmentName
          ? _value.departmentName
          : departmentName // ignore: cast_nullable_to_non_nullable
              as String?,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as WorkerRole,
      shiftId: freezed == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftName: freezed == shiftName
          ? _value.shiftName
          : shiftName // ignore: cast_nullable_to_non_nullable
              as String?,
      skills: null == skills
          ? _value._skills
          : skills // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkerImpl extends _Worker {
  const _$WorkerImpl(
      {required this.id,
      required this.employeeId,
      required this.firstName,
      required this.lastName,
      this.email,
      this.departmentId,
      this.departmentName,
      required this.role,
      this.shiftId,
      this.shiftName,
      final List<String> skills = const [],
      this.isActive = true})
      : _skills = skills,
        super._();

  factory _$WorkerImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkerImplFromJson(json);

  @override
  final String id;
  @override
  final String employeeId;
  @override
  final String firstName;
  @override
  final String lastName;
  @override
  final String? email;
  @override
  final String? departmentId;
  @override
  final String? departmentName;
  @override
  final WorkerRole role;
  @override
  final String? shiftId;
  @override
  final String? shiftName;
  final List<String> _skills;
  @override
  @JsonKey()
  List<String> get skills {
    if (_skills is EqualUnmodifiableListView) return _skills;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_skills);
  }

  @override
  @JsonKey()
  final bool isActive;

  @override
  String toString() {
    return 'Worker(id: $id, employeeId: $employeeId, firstName: $firstName, lastName: $lastName, email: $email, departmentId: $departmentId, departmentName: $departmentName, role: $role, shiftId: $shiftId, shiftName: $shiftName, skills: $skills, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.departmentId, departmentId) ||
                other.departmentId == departmentId) &&
            (identical(other.departmentName, departmentName) ||
                other.departmentName == departmentName) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId) &&
            (identical(other.shiftName, shiftName) ||
                other.shiftName == shiftName) &&
            const DeepCollectionEquality().equals(other._skills, _skills) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      employeeId,
      firstName,
      lastName,
      email,
      departmentId,
      departmentName,
      role,
      shiftId,
      shiftName,
      const DeepCollectionEquality().hash(_skills),
      isActive);

  /// Create a copy of Worker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkerImplCopyWith<_$WorkerImpl> get copyWith =>
      __$$WorkerImplCopyWithImpl<_$WorkerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkerImplToJson(
      this,
    );
  }
}

abstract class _Worker extends Worker {
  const factory _Worker(
      {required final String id,
      required final String employeeId,
      required final String firstName,
      required final String lastName,
      final String? email,
      final String? departmentId,
      final String? departmentName,
      required final WorkerRole role,
      final String? shiftId,
      final String? shiftName,
      final List<String> skills,
      final bool isActive}) = _$WorkerImpl;
  const _Worker._() : super._();

  factory _Worker.fromJson(Map<String, dynamic> json) = _$WorkerImpl.fromJson;

  @override
  String get id;
  @override
  String get employeeId;
  @override
  String get firstName;
  @override
  String get lastName;
  @override
  String? get email;
  @override
  String? get departmentId;
  @override
  String? get departmentName;
  @override
  WorkerRole get role;
  @override
  String? get shiftId;
  @override
  String? get shiftName;
  @override
  List<String> get skills;
  @override
  bool get isActive;

  /// Create a copy of Worker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkerImplCopyWith<_$WorkerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkerAssignmentResponse _$WorkerAssignmentResponseFromJson(
    Map<String, dynamic> json) {
  return _WorkerAssignmentResponse.fromJson(json);
}

/// @nodoc
mixin _$WorkerAssignmentResponse {
  String get id => throw _privateConstructorUsedError;
  String get workerId => throw _privateConstructorUsedError;
  String? get workerName => throw _privateConstructorUsedError;
  String get workOrderId => throw _privateConstructorUsedError;
  String? get workOrderNumber => throw _privateConstructorUsedError;
  String? get productName => throw _privateConstructorUsedError;
  String? get operationId => throw _privateConstructorUsedError;
  String? get operationName => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get assignedAt => throw _privateConstructorUsedError;
  String? get startedAt => throw _privateConstructorUsedError;
  String? get completedAt => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this WorkerAssignmentResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkerAssignmentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkerAssignmentResponseCopyWith<WorkerAssignmentResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkerAssignmentResponseCopyWith<$Res> {
  factory $WorkerAssignmentResponseCopyWith(WorkerAssignmentResponse value,
          $Res Function(WorkerAssignmentResponse) then) =
      _$WorkerAssignmentResponseCopyWithImpl<$Res, WorkerAssignmentResponse>;
  @useResult
  $Res call(
      {String id,
      String workerId,
      String? workerName,
      String workOrderId,
      String? workOrderNumber,
      String? productName,
      String? operationId,
      String? operationName,
      String status,
      String? assignedAt,
      String? startedAt,
      String? completedAt,
      String? notes});
}

/// @nodoc
class _$WorkerAssignmentResponseCopyWithImpl<$Res,
        $Val extends WorkerAssignmentResponse>
    implements $WorkerAssignmentResponseCopyWith<$Res> {
  _$WorkerAssignmentResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkerAssignmentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workerId = null,
    Object? workerName = freezed,
    Object? workOrderId = null,
    Object? workOrderNumber = freezed,
    Object? productName = freezed,
    Object? operationId = freezed,
    Object? operationName = freezed,
    Object? status = null,
    Object? assignedAt = freezed,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: null == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String,
      workOrderNumber: freezed == workOrderNumber
          ? _value.workOrderNumber
          : workOrderNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      operationName: freezed == operationName
          ? _value.operationName
          : operationName // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      assignedAt: freezed == assignedAt
          ? _value.assignedAt
          : assignedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkerAssignmentResponseImplCopyWith<$Res>
    implements $WorkerAssignmentResponseCopyWith<$Res> {
  factory _$$WorkerAssignmentResponseImplCopyWith(
          _$WorkerAssignmentResponseImpl value,
          $Res Function(_$WorkerAssignmentResponseImpl) then) =
      __$$WorkerAssignmentResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String workerId,
      String? workerName,
      String workOrderId,
      String? workOrderNumber,
      String? productName,
      String? operationId,
      String? operationName,
      String status,
      String? assignedAt,
      String? startedAt,
      String? completedAt,
      String? notes});
}

/// @nodoc
class __$$WorkerAssignmentResponseImplCopyWithImpl<$Res>
    extends _$WorkerAssignmentResponseCopyWithImpl<$Res,
        _$WorkerAssignmentResponseImpl>
    implements _$$WorkerAssignmentResponseImplCopyWith<$Res> {
  __$$WorkerAssignmentResponseImplCopyWithImpl(
      _$WorkerAssignmentResponseImpl _value,
      $Res Function(_$WorkerAssignmentResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkerAssignmentResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? workerId = null,
    Object? workerName = freezed,
    Object? workOrderId = null,
    Object? workOrderNumber = freezed,
    Object? productName = freezed,
    Object? operationId = freezed,
    Object? operationName = freezed,
    Object? status = null,
    Object? assignedAt = freezed,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$WorkerAssignmentResponseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: null == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String,
      workOrderNumber: freezed == workOrderNumber
          ? _value.workOrderNumber
          : workOrderNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      productName: freezed == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      operationName: freezed == operationName
          ? _value.operationName
          : operationName // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      assignedAt: freezed == assignedAt
          ? _value.assignedAt
          : assignedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkerAssignmentResponseImpl implements _WorkerAssignmentResponse {
  const _$WorkerAssignmentResponseImpl(
      {required this.id,
      required this.workerId,
      this.workerName,
      required this.workOrderId,
      this.workOrderNumber,
      this.productName,
      this.operationId,
      this.operationName,
      required this.status,
      this.assignedAt,
      this.startedAt,
      this.completedAt,
      this.notes});

  factory _$WorkerAssignmentResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkerAssignmentResponseImplFromJson(json);

  @override
  final String id;
  @override
  final String workerId;
  @override
  final String? workerName;
  @override
  final String workOrderId;
  @override
  final String? workOrderNumber;
  @override
  final String? productName;
  @override
  final String? operationId;
  @override
  final String? operationName;
  @override
  final String status;
  @override
  final String? assignedAt;
  @override
  final String? startedAt;
  @override
  final String? completedAt;
  @override
  final String? notes;

  @override
  String toString() {
    return 'WorkerAssignmentResponse(id: $id, workerId: $workerId, workerName: $workerName, workOrderId: $workOrderId, workOrderNumber: $workOrderNumber, productName: $productName, operationId: $operationId, operationName: $operationName, status: $status, assignedAt: $assignedAt, startedAt: $startedAt, completedAt: $completedAt, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkerAssignmentResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.workerName, workerName) ||
                other.workerName == workerName) &&
            (identical(other.workOrderId, workOrderId) ||
                other.workOrderId == workOrderId) &&
            (identical(other.workOrderNumber, workOrderNumber) ||
                other.workOrderNumber == workOrderNumber) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.operationName, operationName) ||
                other.operationName == operationName) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.assignedAt, assignedAt) ||
                other.assignedAt == assignedAt) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      workerId,
      workerName,
      workOrderId,
      workOrderNumber,
      productName,
      operationId,
      operationName,
      status,
      assignedAt,
      startedAt,
      completedAt,
      notes);

  /// Create a copy of WorkerAssignmentResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkerAssignmentResponseImplCopyWith<_$WorkerAssignmentResponseImpl>
      get copyWith => __$$WorkerAssignmentResponseImplCopyWithImpl<
          _$WorkerAssignmentResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkerAssignmentResponseImplToJson(
      this,
    );
  }
}

abstract class _WorkerAssignmentResponse implements WorkerAssignmentResponse {
  const factory _WorkerAssignmentResponse(
      {required final String id,
      required final String workerId,
      final String? workerName,
      required final String workOrderId,
      final String? workOrderNumber,
      final String? productName,
      final String? operationId,
      final String? operationName,
      required final String status,
      final String? assignedAt,
      final String? startedAt,
      final String? completedAt,
      final String? notes}) = _$WorkerAssignmentResponseImpl;

  factory _WorkerAssignmentResponse.fromJson(Map<String, dynamic> json) =
      _$WorkerAssignmentResponseImpl.fromJson;

  @override
  String get id;
  @override
  String get workerId;
  @override
  String? get workerName;
  @override
  String get workOrderId;
  @override
  String? get workOrderNumber;
  @override
  String? get productName;
  @override
  String? get operationId;
  @override
  String? get operationName;
  @override
  String get status;
  @override
  String? get assignedAt;
  @override
  String? get startedAt;
  @override
  String? get completedAt;
  @override
  String? get notes;

  /// Create a copy of WorkerAssignmentResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkerAssignmentResponseImplCopyWith<_$WorkerAssignmentResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

WorkerDashboardResponse _$WorkerDashboardResponseFromJson(
    Map<String, dynamic> json) {
  return _WorkerDashboardResponse.fromJson(json);
}

/// @nodoc
mixin _$WorkerDashboardResponse {
  String get workerId => throw _privateConstructorUsedError;
  String? get workerName => throw _privateConstructorUsedError;
  String? get currentShift => throw _privateConstructorUsedError;
  CurrentWorkOrderInfo? get currentWorkOrder =>
      throw _privateConstructorUsedError;
  CurrentOperationInfo? get currentOperation =>
      throw _privateConstructorUsedError;
  List<WorkerAssignmentResponse> get assignedWorkOrders =>
      throw _privateConstructorUsedError;
  DailyPerformanceInfo? get dailyPerformance =>
      throw _privateConstructorUsedError;
  int get openIssues => throw _privateConstructorUsedError;
  int get todayCompletedOperations => throw _privateConstructorUsedError;

  /// Serializes this WorkerDashboardResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkerDashboardResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkerDashboardResponseCopyWith<WorkerDashboardResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkerDashboardResponseCopyWith<$Res> {
  factory $WorkerDashboardResponseCopyWith(WorkerDashboardResponse value,
          $Res Function(WorkerDashboardResponse) then) =
      _$WorkerDashboardResponseCopyWithImpl<$Res, WorkerDashboardResponse>;
  @useResult
  $Res call(
      {String workerId,
      String? workerName,
      String? currentShift,
      CurrentWorkOrderInfo? currentWorkOrder,
      CurrentOperationInfo? currentOperation,
      List<WorkerAssignmentResponse> assignedWorkOrders,
      DailyPerformanceInfo? dailyPerformance,
      int openIssues,
      int todayCompletedOperations});

  $CurrentWorkOrderInfoCopyWith<$Res>? get currentWorkOrder;
  $CurrentOperationInfoCopyWith<$Res>? get currentOperation;
  $DailyPerformanceInfoCopyWith<$Res>? get dailyPerformance;
}

/// @nodoc
class _$WorkerDashboardResponseCopyWithImpl<$Res,
        $Val extends WorkerDashboardResponse>
    implements $WorkerDashboardResponseCopyWith<$Res> {
  _$WorkerDashboardResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkerDashboardResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? workerName = freezed,
    Object? currentShift = freezed,
    Object? currentWorkOrder = freezed,
    Object? currentOperation = freezed,
    Object? assignedWorkOrders = null,
    Object? dailyPerformance = freezed,
    Object? openIssues = null,
    Object? todayCompletedOperations = null,
  }) {
    return _then(_value.copyWith(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      currentShift: freezed == currentShift
          ? _value.currentShift
          : currentShift // ignore: cast_nullable_to_non_nullable
              as String?,
      currentWorkOrder: freezed == currentWorkOrder
          ? _value.currentWorkOrder
          : currentWorkOrder // ignore: cast_nullable_to_non_nullable
              as CurrentWorkOrderInfo?,
      currentOperation: freezed == currentOperation
          ? _value.currentOperation
          : currentOperation // ignore: cast_nullable_to_non_nullable
              as CurrentOperationInfo?,
      assignedWorkOrders: null == assignedWorkOrders
          ? _value.assignedWorkOrders
          : assignedWorkOrders // ignore: cast_nullable_to_non_nullable
              as List<WorkerAssignmentResponse>,
      dailyPerformance: freezed == dailyPerformance
          ? _value.dailyPerformance
          : dailyPerformance // ignore: cast_nullable_to_non_nullable
              as DailyPerformanceInfo?,
      openIssues: null == openIssues
          ? _value.openIssues
          : openIssues // ignore: cast_nullable_to_non_nullable
              as int,
      todayCompletedOperations: null == todayCompletedOperations
          ? _value.todayCompletedOperations
          : todayCompletedOperations // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  /// Create a copy of WorkerDashboardResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrentWorkOrderInfoCopyWith<$Res>? get currentWorkOrder {
    if (_value.currentWorkOrder == null) {
      return null;
    }

    return $CurrentWorkOrderInfoCopyWith<$Res>(_value.currentWorkOrder!,
        (value) {
      return _then(_value.copyWith(currentWorkOrder: value) as $Val);
    });
  }

  /// Create a copy of WorkerDashboardResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrentOperationInfoCopyWith<$Res>? get currentOperation {
    if (_value.currentOperation == null) {
      return null;
    }

    return $CurrentOperationInfoCopyWith<$Res>(_value.currentOperation!,
        (value) {
      return _then(_value.copyWith(currentOperation: value) as $Val);
    });
  }

  /// Create a copy of WorkerDashboardResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DailyPerformanceInfoCopyWith<$Res>? get dailyPerformance {
    if (_value.dailyPerformance == null) {
      return null;
    }

    return $DailyPerformanceInfoCopyWith<$Res>(_value.dailyPerformance!,
        (value) {
      return _then(_value.copyWith(dailyPerformance: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WorkerDashboardResponseImplCopyWith<$Res>
    implements $WorkerDashboardResponseCopyWith<$Res> {
  factory _$$WorkerDashboardResponseImplCopyWith(
          _$WorkerDashboardResponseImpl value,
          $Res Function(_$WorkerDashboardResponseImpl) then) =
      __$$WorkerDashboardResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String workerId,
      String? workerName,
      String? currentShift,
      CurrentWorkOrderInfo? currentWorkOrder,
      CurrentOperationInfo? currentOperation,
      List<WorkerAssignmentResponse> assignedWorkOrders,
      DailyPerformanceInfo? dailyPerformance,
      int openIssues,
      int todayCompletedOperations});

  @override
  $CurrentWorkOrderInfoCopyWith<$Res>? get currentWorkOrder;
  @override
  $CurrentOperationInfoCopyWith<$Res>? get currentOperation;
  @override
  $DailyPerformanceInfoCopyWith<$Res>? get dailyPerformance;
}

/// @nodoc
class __$$WorkerDashboardResponseImplCopyWithImpl<$Res>
    extends _$WorkerDashboardResponseCopyWithImpl<$Res,
        _$WorkerDashboardResponseImpl>
    implements _$$WorkerDashboardResponseImplCopyWith<$Res> {
  __$$WorkerDashboardResponseImplCopyWithImpl(
      _$WorkerDashboardResponseImpl _value,
      $Res Function(_$WorkerDashboardResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkerDashboardResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? workerName = freezed,
    Object? currentShift = freezed,
    Object? currentWorkOrder = freezed,
    Object? currentOperation = freezed,
    Object? assignedWorkOrders = null,
    Object? dailyPerformance = freezed,
    Object? openIssues = null,
    Object? todayCompletedOperations = null,
  }) {
    return _then(_$WorkerDashboardResponseImpl(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      currentShift: freezed == currentShift
          ? _value.currentShift
          : currentShift // ignore: cast_nullable_to_non_nullable
              as String?,
      currentWorkOrder: freezed == currentWorkOrder
          ? _value.currentWorkOrder
          : currentWorkOrder // ignore: cast_nullable_to_non_nullable
              as CurrentWorkOrderInfo?,
      currentOperation: freezed == currentOperation
          ? _value.currentOperation
          : currentOperation // ignore: cast_nullable_to_non_nullable
              as CurrentOperationInfo?,
      assignedWorkOrders: null == assignedWorkOrders
          ? _value._assignedWorkOrders
          : assignedWorkOrders // ignore: cast_nullable_to_non_nullable
              as List<WorkerAssignmentResponse>,
      dailyPerformance: freezed == dailyPerformance
          ? _value.dailyPerformance
          : dailyPerformance // ignore: cast_nullable_to_non_nullable
              as DailyPerformanceInfo?,
      openIssues: null == openIssues
          ? _value.openIssues
          : openIssues // ignore: cast_nullable_to_non_nullable
              as int,
      todayCompletedOperations: null == todayCompletedOperations
          ? _value.todayCompletedOperations
          : todayCompletedOperations // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkerDashboardResponseImpl implements _WorkerDashboardResponse {
  const _$WorkerDashboardResponseImpl(
      {required this.workerId,
      this.workerName,
      this.currentShift,
      this.currentWorkOrder,
      this.currentOperation,
      final List<WorkerAssignmentResponse> assignedWorkOrders = const [],
      this.dailyPerformance,
      this.openIssues = 0,
      this.todayCompletedOperations = 0})
      : _assignedWorkOrders = assignedWorkOrders;

  factory _$WorkerDashboardResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkerDashboardResponseImplFromJson(json);

  @override
  final String workerId;
  @override
  final String? workerName;
  @override
  final String? currentShift;
  @override
  final CurrentWorkOrderInfo? currentWorkOrder;
  @override
  final CurrentOperationInfo? currentOperation;
  final List<WorkerAssignmentResponse> _assignedWorkOrders;
  @override
  @JsonKey()
  List<WorkerAssignmentResponse> get assignedWorkOrders {
    if (_assignedWorkOrders is EqualUnmodifiableListView)
      return _assignedWorkOrders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_assignedWorkOrders);
  }

  @override
  final DailyPerformanceInfo? dailyPerformance;
  @override
  @JsonKey()
  final int openIssues;
  @override
  @JsonKey()
  final int todayCompletedOperations;

  @override
  String toString() {
    return 'WorkerDashboardResponse(workerId: $workerId, workerName: $workerName, currentShift: $currentShift, currentWorkOrder: $currentWorkOrder, currentOperation: $currentOperation, assignedWorkOrders: $assignedWorkOrders, dailyPerformance: $dailyPerformance, openIssues: $openIssues, todayCompletedOperations: $todayCompletedOperations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkerDashboardResponseImpl &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.workerName, workerName) ||
                other.workerName == workerName) &&
            (identical(other.currentShift, currentShift) ||
                other.currentShift == currentShift) &&
            (identical(other.currentWorkOrder, currentWorkOrder) ||
                other.currentWorkOrder == currentWorkOrder) &&
            (identical(other.currentOperation, currentOperation) ||
                other.currentOperation == currentOperation) &&
            const DeepCollectionEquality()
                .equals(other._assignedWorkOrders, _assignedWorkOrders) &&
            (identical(other.dailyPerformance, dailyPerformance) ||
                other.dailyPerformance == dailyPerformance) &&
            (identical(other.openIssues, openIssues) ||
                other.openIssues == openIssues) &&
            (identical(
                    other.todayCompletedOperations, todayCompletedOperations) ||
                other.todayCompletedOperations == todayCompletedOperations));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      workerId,
      workerName,
      currentShift,
      currentWorkOrder,
      currentOperation,
      const DeepCollectionEquality().hash(_assignedWorkOrders),
      dailyPerformance,
      openIssues,
      todayCompletedOperations);

  /// Create a copy of WorkerDashboardResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkerDashboardResponseImplCopyWith<_$WorkerDashboardResponseImpl>
      get copyWith => __$$WorkerDashboardResponseImplCopyWithImpl<
          _$WorkerDashboardResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkerDashboardResponseImplToJson(
      this,
    );
  }
}

abstract class _WorkerDashboardResponse implements WorkerDashboardResponse {
  const factory _WorkerDashboardResponse(
      {required final String workerId,
      final String? workerName,
      final String? currentShift,
      final CurrentWorkOrderInfo? currentWorkOrder,
      final CurrentOperationInfo? currentOperation,
      final List<WorkerAssignmentResponse> assignedWorkOrders,
      final DailyPerformanceInfo? dailyPerformance,
      final int openIssues,
      final int todayCompletedOperations}) = _$WorkerDashboardResponseImpl;

  factory _WorkerDashboardResponse.fromJson(Map<String, dynamic> json) =
      _$WorkerDashboardResponseImpl.fromJson;

  @override
  String get workerId;
  @override
  String? get workerName;
  @override
  String? get currentShift;
  @override
  CurrentWorkOrderInfo? get currentWorkOrder;
  @override
  CurrentOperationInfo? get currentOperation;
  @override
  List<WorkerAssignmentResponse> get assignedWorkOrders;
  @override
  DailyPerformanceInfo? get dailyPerformance;
  @override
  int get openIssues;
  @override
  int get todayCompletedOperations;

  /// Create a copy of WorkerDashboardResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkerDashboardResponseImplCopyWith<_$WorkerDashboardResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CurrentWorkOrderInfo _$CurrentWorkOrderInfoFromJson(Map<String, dynamic> json) {
  return _CurrentWorkOrderInfo.fromJson(json);
}

/// @nodoc
mixin _$CurrentWorkOrderInfo {
  String? get workOrderId => throw _privateConstructorUsedError;
  String? get orderNumber => throw _privateConstructorUsedError;
  String? get productName => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  int get totalOperations => throw _privateConstructorUsedError;
  int get completedOperations => throw _privateConstructorUsedError;

  /// Serializes this CurrentWorkOrderInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CurrentWorkOrderInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrentWorkOrderInfoCopyWith<CurrentWorkOrderInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrentWorkOrderInfoCopyWith<$Res> {
  factory $CurrentWorkOrderInfoCopyWith(CurrentWorkOrderInfo value,
          $Res Function(CurrentWorkOrderInfo) then) =
      _$CurrentWorkOrderInfoCopyWithImpl<$Res, CurrentWorkOrderInfo>;
  @useResult
  $Res call(
      {String? workOrderId,
      String? orderNumber,
      String? productName,
      String? status,
      int totalOperations,
      int completedOperations});
}

/// @nodoc
class _$CurrentWorkOrderInfoCopyWithImpl<$Res,
        $Val extends CurrentWorkOrderInfo>
    implements $CurrentWorkOrderInfoCopyWith<$Res> {
  _$CurrentWorkOrderInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CurrentWorkOrderInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workOrderId = freezed,
    Object? orderNumber = freezed,
    Object? productName = freezed,
    Object? status = freezed,
    Object? totalOperations = null,
    Object? completedOperations = null,
  }) {
    return _then(_value.copyWith(
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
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
              as String?,
      totalOperations: null == totalOperations
          ? _value.totalOperations
          : totalOperations // ignore: cast_nullable_to_non_nullable
              as int,
      completedOperations: null == completedOperations
          ? _value.completedOperations
          : completedOperations // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CurrentWorkOrderInfoImplCopyWith<$Res>
    implements $CurrentWorkOrderInfoCopyWith<$Res> {
  factory _$$CurrentWorkOrderInfoImplCopyWith(_$CurrentWorkOrderInfoImpl value,
          $Res Function(_$CurrentWorkOrderInfoImpl) then) =
      __$$CurrentWorkOrderInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? workOrderId,
      String? orderNumber,
      String? productName,
      String? status,
      int totalOperations,
      int completedOperations});
}

/// @nodoc
class __$$CurrentWorkOrderInfoImplCopyWithImpl<$Res>
    extends _$CurrentWorkOrderInfoCopyWithImpl<$Res, _$CurrentWorkOrderInfoImpl>
    implements _$$CurrentWorkOrderInfoImplCopyWith<$Res> {
  __$$CurrentWorkOrderInfoImplCopyWithImpl(_$CurrentWorkOrderInfoImpl _value,
      $Res Function(_$CurrentWorkOrderInfoImpl) _then)
      : super(_value, _then);

  /// Create a copy of CurrentWorkOrderInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workOrderId = freezed,
    Object? orderNumber = freezed,
    Object? productName = freezed,
    Object? status = freezed,
    Object? totalOperations = null,
    Object? completedOperations = null,
  }) {
    return _then(_$CurrentWorkOrderInfoImpl(
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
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
              as String?,
      totalOperations: null == totalOperations
          ? _value.totalOperations
          : totalOperations // ignore: cast_nullable_to_non_nullable
              as int,
      completedOperations: null == completedOperations
          ? _value.completedOperations
          : completedOperations // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CurrentWorkOrderInfoImpl implements _CurrentWorkOrderInfo {
  const _$CurrentWorkOrderInfoImpl(
      {this.workOrderId,
      this.orderNumber,
      this.productName,
      this.status,
      this.totalOperations = 0,
      this.completedOperations = 0});

  factory _$CurrentWorkOrderInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrentWorkOrderInfoImplFromJson(json);

  @override
  final String? workOrderId;
  @override
  final String? orderNumber;
  @override
  final String? productName;
  @override
  final String? status;
  @override
  @JsonKey()
  final int totalOperations;
  @override
  @JsonKey()
  final int completedOperations;

  @override
  String toString() {
    return 'CurrentWorkOrderInfo(workOrderId: $workOrderId, orderNumber: $orderNumber, productName: $productName, status: $status, totalOperations: $totalOperations, completedOperations: $completedOperations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrentWorkOrderInfoImpl &&
            (identical(other.workOrderId, workOrderId) ||
                other.workOrderId == workOrderId) &&
            (identical(other.orderNumber, orderNumber) ||
                other.orderNumber == orderNumber) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.totalOperations, totalOperations) ||
                other.totalOperations == totalOperations) &&
            (identical(other.completedOperations, completedOperations) ||
                other.completedOperations == completedOperations));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, workOrderId, orderNumber,
      productName, status, totalOperations, completedOperations);

  /// Create a copy of CurrentWorkOrderInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrentWorkOrderInfoImplCopyWith<_$CurrentWorkOrderInfoImpl>
      get copyWith =>
          __$$CurrentWorkOrderInfoImplCopyWithImpl<_$CurrentWorkOrderInfoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrentWorkOrderInfoImplToJson(
      this,
    );
  }
}

abstract class _CurrentWorkOrderInfo implements CurrentWorkOrderInfo {
  const factory _CurrentWorkOrderInfo(
      {final String? workOrderId,
      final String? orderNumber,
      final String? productName,
      final String? status,
      final int totalOperations,
      final int completedOperations}) = _$CurrentWorkOrderInfoImpl;

  factory _CurrentWorkOrderInfo.fromJson(Map<String, dynamic> json) =
      _$CurrentWorkOrderInfoImpl.fromJson;

  @override
  String? get workOrderId;
  @override
  String? get orderNumber;
  @override
  String? get productName;
  @override
  String? get status;
  @override
  int get totalOperations;
  @override
  int get completedOperations;

  /// Create a copy of CurrentWorkOrderInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrentWorkOrderInfoImplCopyWith<_$CurrentWorkOrderInfoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CurrentOperationInfo _$CurrentOperationInfoFromJson(Map<String, dynamic> json) {
  return _CurrentOperationInfo.fromJson(json);
}

/// @nodoc
mixin _$CurrentOperationInfo {
  String? get operationId => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get workOrderNumber => throw _privateConstructorUsedError;
  String? get machineName => throw _privateConstructorUsedError;
  int? get plannedDurationMinutes => throw _privateConstructorUsedError;
  String? get startedAt => throw _privateConstructorUsedError;
  String? get executionStatus => throw _privateConstructorUsedError;

  /// Serializes this CurrentOperationInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CurrentOperationInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrentOperationInfoCopyWith<CurrentOperationInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrentOperationInfoCopyWith<$Res> {
  factory $CurrentOperationInfoCopyWith(CurrentOperationInfo value,
          $Res Function(CurrentOperationInfo) then) =
      _$CurrentOperationInfoCopyWithImpl<$Res, CurrentOperationInfo>;
  @useResult
  $Res call(
      {String? operationId,
      String? name,
      String? workOrderNumber,
      String? machineName,
      int? plannedDurationMinutes,
      String? startedAt,
      String? executionStatus});
}

/// @nodoc
class _$CurrentOperationInfoCopyWithImpl<$Res,
        $Val extends CurrentOperationInfo>
    implements $CurrentOperationInfoCopyWith<$Res> {
  _$CurrentOperationInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CurrentOperationInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? operationId = freezed,
    Object? name = freezed,
    Object? workOrderNumber = freezed,
    Object? machineName = freezed,
    Object? plannedDurationMinutes = freezed,
    Object? startedAt = freezed,
    Object? executionStatus = freezed,
  }) {
    return _then(_value.copyWith(
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderNumber: freezed == workOrderNumber
          ? _value.workOrderNumber
          : workOrderNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      machineName: freezed == machineName
          ? _value.machineName
          : machineName // ignore: cast_nullable_to_non_nullable
              as String?,
      plannedDurationMinutes: freezed == plannedDurationMinutes
          ? _value.plannedDurationMinutes
          : plannedDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      executionStatus: freezed == executionStatus
          ? _value.executionStatus
          : executionStatus // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CurrentOperationInfoImplCopyWith<$Res>
    implements $CurrentOperationInfoCopyWith<$Res> {
  factory _$$CurrentOperationInfoImplCopyWith(_$CurrentOperationInfoImpl value,
          $Res Function(_$CurrentOperationInfoImpl) then) =
      __$$CurrentOperationInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? operationId,
      String? name,
      String? workOrderNumber,
      String? machineName,
      int? plannedDurationMinutes,
      String? startedAt,
      String? executionStatus});
}

/// @nodoc
class __$$CurrentOperationInfoImplCopyWithImpl<$Res>
    extends _$CurrentOperationInfoCopyWithImpl<$Res, _$CurrentOperationInfoImpl>
    implements _$$CurrentOperationInfoImplCopyWith<$Res> {
  __$$CurrentOperationInfoImplCopyWithImpl(_$CurrentOperationInfoImpl _value,
      $Res Function(_$CurrentOperationInfoImpl) _then)
      : super(_value, _then);

  /// Create a copy of CurrentOperationInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? operationId = freezed,
    Object? name = freezed,
    Object? workOrderNumber = freezed,
    Object? machineName = freezed,
    Object? plannedDurationMinutes = freezed,
    Object? startedAt = freezed,
    Object? executionStatus = freezed,
  }) {
    return _then(_$CurrentOperationInfoImpl(
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderNumber: freezed == workOrderNumber
          ? _value.workOrderNumber
          : workOrderNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      machineName: freezed == machineName
          ? _value.machineName
          : machineName // ignore: cast_nullable_to_non_nullable
              as String?,
      plannedDurationMinutes: freezed == plannedDurationMinutes
          ? _value.plannedDurationMinutes
          : plannedDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      executionStatus: freezed == executionStatus
          ? _value.executionStatus
          : executionStatus // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CurrentOperationInfoImpl implements _CurrentOperationInfo {
  const _$CurrentOperationInfoImpl(
      {this.operationId,
      this.name,
      this.workOrderNumber,
      this.machineName,
      this.plannedDurationMinutes,
      this.startedAt,
      this.executionStatus});

  factory _$CurrentOperationInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrentOperationInfoImplFromJson(json);

  @override
  final String? operationId;
  @override
  final String? name;
  @override
  final String? workOrderNumber;
  @override
  final String? machineName;
  @override
  final int? plannedDurationMinutes;
  @override
  final String? startedAt;
  @override
  final String? executionStatus;

  @override
  String toString() {
    return 'CurrentOperationInfo(operationId: $operationId, name: $name, workOrderNumber: $workOrderNumber, machineName: $machineName, plannedDurationMinutes: $plannedDurationMinutes, startedAt: $startedAt, executionStatus: $executionStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrentOperationInfoImpl &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.workOrderNumber, workOrderNumber) ||
                other.workOrderNumber == workOrderNumber) &&
            (identical(other.machineName, machineName) ||
                other.machineName == machineName) &&
            (identical(other.plannedDurationMinutes, plannedDurationMinutes) ||
                other.plannedDurationMinutes == plannedDurationMinutes) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.executionStatus, executionStatus) ||
                other.executionStatus == executionStatus));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      operationId,
      name,
      workOrderNumber,
      machineName,
      plannedDurationMinutes,
      startedAt,
      executionStatus);

  /// Create a copy of CurrentOperationInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrentOperationInfoImplCopyWith<_$CurrentOperationInfoImpl>
      get copyWith =>
          __$$CurrentOperationInfoImplCopyWithImpl<_$CurrentOperationInfoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrentOperationInfoImplToJson(
      this,
    );
  }
}

abstract class _CurrentOperationInfo implements CurrentOperationInfo {
  const factory _CurrentOperationInfo(
      {final String? operationId,
      final String? name,
      final String? workOrderNumber,
      final String? machineName,
      final int? plannedDurationMinutes,
      final String? startedAt,
      final String? executionStatus}) = _$CurrentOperationInfoImpl;

  factory _CurrentOperationInfo.fromJson(Map<String, dynamic> json) =
      _$CurrentOperationInfoImpl.fromJson;

  @override
  String? get operationId;
  @override
  String? get name;
  @override
  String? get workOrderNumber;
  @override
  String? get machineName;
  @override
  int? get plannedDurationMinutes;
  @override
  String? get startedAt;
  @override
  String? get executionStatus;

  /// Create a copy of CurrentOperationInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrentOperationInfoImplCopyWith<_$CurrentOperationInfoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DailyPerformanceInfo _$DailyPerformanceInfoFromJson(Map<String, dynamic> json) {
  return _DailyPerformanceInfo.fromJson(json);
}

/// @nodoc
mixin _$DailyPerformanceInfo {
  int get operationsCompleted => throw _privateConstructorUsedError;
  int get totalQuantityProduced => throw _privateConstructorUsedError;
  double get efficiency => throw _privateConstructorUsedError;
  int get totalActiveMinutes => throw _privateConstructorUsedError;

  /// Serializes this DailyPerformanceInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DailyPerformanceInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DailyPerformanceInfoCopyWith<DailyPerformanceInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyPerformanceInfoCopyWith<$Res> {
  factory $DailyPerformanceInfoCopyWith(DailyPerformanceInfo value,
          $Res Function(DailyPerformanceInfo) then) =
      _$DailyPerformanceInfoCopyWithImpl<$Res, DailyPerformanceInfo>;
  @useResult
  $Res call(
      {int operationsCompleted,
      int totalQuantityProduced,
      double efficiency,
      int totalActiveMinutes});
}

/// @nodoc
class _$DailyPerformanceInfoCopyWithImpl<$Res,
        $Val extends DailyPerformanceInfo>
    implements $DailyPerformanceInfoCopyWith<$Res> {
  _$DailyPerformanceInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DailyPerformanceInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? operationsCompleted = null,
    Object? totalQuantityProduced = null,
    Object? efficiency = null,
    Object? totalActiveMinutes = null,
  }) {
    return _then(_value.copyWith(
      operationsCompleted: null == operationsCompleted
          ? _value.operationsCompleted
          : operationsCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuantityProduced: null == totalQuantityProduced
          ? _value.totalQuantityProduced
          : totalQuantityProduced // ignore: cast_nullable_to_non_nullable
              as int,
      efficiency: null == efficiency
          ? _value.efficiency
          : efficiency // ignore: cast_nullable_to_non_nullable
              as double,
      totalActiveMinutes: null == totalActiveMinutes
          ? _value.totalActiveMinutes
          : totalActiveMinutes // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DailyPerformanceInfoImplCopyWith<$Res>
    implements $DailyPerformanceInfoCopyWith<$Res> {
  factory _$$DailyPerformanceInfoImplCopyWith(_$DailyPerformanceInfoImpl value,
          $Res Function(_$DailyPerformanceInfoImpl) then) =
      __$$DailyPerformanceInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int operationsCompleted,
      int totalQuantityProduced,
      double efficiency,
      int totalActiveMinutes});
}

/// @nodoc
class __$$DailyPerformanceInfoImplCopyWithImpl<$Res>
    extends _$DailyPerformanceInfoCopyWithImpl<$Res, _$DailyPerformanceInfoImpl>
    implements _$$DailyPerformanceInfoImplCopyWith<$Res> {
  __$$DailyPerformanceInfoImplCopyWithImpl(_$DailyPerformanceInfoImpl _value,
      $Res Function(_$DailyPerformanceInfoImpl) _then)
      : super(_value, _then);

  /// Create a copy of DailyPerformanceInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? operationsCompleted = null,
    Object? totalQuantityProduced = null,
    Object? efficiency = null,
    Object? totalActiveMinutes = null,
  }) {
    return _then(_$DailyPerformanceInfoImpl(
      operationsCompleted: null == operationsCompleted
          ? _value.operationsCompleted
          : operationsCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuantityProduced: null == totalQuantityProduced
          ? _value.totalQuantityProduced
          : totalQuantityProduced // ignore: cast_nullable_to_non_nullable
              as int,
      efficiency: null == efficiency
          ? _value.efficiency
          : efficiency // ignore: cast_nullable_to_non_nullable
              as double,
      totalActiveMinutes: null == totalActiveMinutes
          ? _value.totalActiveMinutes
          : totalActiveMinutes // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DailyPerformanceInfoImpl implements _DailyPerformanceInfo {
  const _$DailyPerformanceInfoImpl(
      {this.operationsCompleted = 0,
      this.totalQuantityProduced = 0,
      this.efficiency = 0.0,
      this.totalActiveMinutes = 0});

  factory _$DailyPerformanceInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DailyPerformanceInfoImplFromJson(json);

  @override
  @JsonKey()
  final int operationsCompleted;
  @override
  @JsonKey()
  final int totalQuantityProduced;
  @override
  @JsonKey()
  final double efficiency;
  @override
  @JsonKey()
  final int totalActiveMinutes;

  @override
  String toString() {
    return 'DailyPerformanceInfo(operationsCompleted: $operationsCompleted, totalQuantityProduced: $totalQuantityProduced, efficiency: $efficiency, totalActiveMinutes: $totalActiveMinutes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyPerformanceInfoImpl &&
            (identical(other.operationsCompleted, operationsCompleted) ||
                other.operationsCompleted == operationsCompleted) &&
            (identical(other.totalQuantityProduced, totalQuantityProduced) ||
                other.totalQuantityProduced == totalQuantityProduced) &&
            (identical(other.efficiency, efficiency) ||
                other.efficiency == efficiency) &&
            (identical(other.totalActiveMinutes, totalActiveMinutes) ||
                other.totalActiveMinutes == totalActiveMinutes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, operationsCompleted,
      totalQuantityProduced, efficiency, totalActiveMinutes);

  /// Create a copy of DailyPerformanceInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyPerformanceInfoImplCopyWith<_$DailyPerformanceInfoImpl>
      get copyWith =>
          __$$DailyPerformanceInfoImplCopyWithImpl<_$DailyPerformanceInfoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DailyPerformanceInfoImplToJson(
      this,
    );
  }
}

abstract class _DailyPerformanceInfo implements DailyPerformanceInfo {
  const factory _DailyPerformanceInfo(
      {final int operationsCompleted,
      final int totalQuantityProduced,
      final double efficiency,
      final int totalActiveMinutes}) = _$DailyPerformanceInfoImpl;

  factory _DailyPerformanceInfo.fromJson(Map<String, dynamic> json) =
      _$DailyPerformanceInfoImpl.fromJson;

  @override
  int get operationsCompleted;
  @override
  int get totalQuantityProduced;
  @override
  double get efficiency;
  @override
  int get totalActiveMinutes;

  /// Create a copy of DailyPerformanceInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DailyPerformanceInfoImplCopyWith<_$DailyPerformanceInfoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ShiftInfoResponse _$ShiftInfoResponseFromJson(Map<String, dynamic> json) {
  return _ShiftInfoResponse.fromJson(json);
}

/// @nodoc
mixin _$ShiftInfoResponse {
  String? get shiftId => throw _privateConstructorUsedError;
  String? get shiftName => throw _privateConstructorUsedError;
  String? get startTime => throw _privateConstructorUsedError;
  String? get endTime => throw _privateConstructorUsedError;
  bool get isCurrentlyWorking => throw _privateConstructorUsedError;
  String? get workerShiftId => throw _privateConstructorUsedError;

  /// Serializes this ShiftInfoResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShiftInfoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShiftInfoResponseCopyWith<ShiftInfoResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShiftInfoResponseCopyWith<$Res> {
  factory $ShiftInfoResponseCopyWith(
          ShiftInfoResponse value, $Res Function(ShiftInfoResponse) then) =
      _$ShiftInfoResponseCopyWithImpl<$Res, ShiftInfoResponse>;
  @useResult
  $Res call(
      {String? shiftId,
      String? shiftName,
      String? startTime,
      String? endTime,
      bool isCurrentlyWorking,
      String? workerShiftId});
}

/// @nodoc
class _$ShiftInfoResponseCopyWithImpl<$Res, $Val extends ShiftInfoResponse>
    implements $ShiftInfoResponseCopyWith<$Res> {
  _$ShiftInfoResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShiftInfoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shiftId = freezed,
    Object? shiftName = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? isCurrentlyWorking = null,
    Object? workerShiftId = freezed,
  }) {
    return _then(_value.copyWith(
      shiftId: freezed == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftName: freezed == shiftName
          ? _value.shiftName
          : shiftName // ignore: cast_nullable_to_non_nullable
              as String?,
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String?,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String?,
      isCurrentlyWorking: null == isCurrentlyWorking
          ? _value.isCurrentlyWorking
          : isCurrentlyWorking // ignore: cast_nullable_to_non_nullable
              as bool,
      workerShiftId: freezed == workerShiftId
          ? _value.workerShiftId
          : workerShiftId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ShiftInfoResponseImplCopyWith<$Res>
    implements $ShiftInfoResponseCopyWith<$Res> {
  factory _$$ShiftInfoResponseImplCopyWith(_$ShiftInfoResponseImpl value,
          $Res Function(_$ShiftInfoResponseImpl) then) =
      __$$ShiftInfoResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? shiftId,
      String? shiftName,
      String? startTime,
      String? endTime,
      bool isCurrentlyWorking,
      String? workerShiftId});
}

/// @nodoc
class __$$ShiftInfoResponseImplCopyWithImpl<$Res>
    extends _$ShiftInfoResponseCopyWithImpl<$Res, _$ShiftInfoResponseImpl>
    implements _$$ShiftInfoResponseImplCopyWith<$Res> {
  __$$ShiftInfoResponseImplCopyWithImpl(_$ShiftInfoResponseImpl _value,
      $Res Function(_$ShiftInfoResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of ShiftInfoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? shiftId = freezed,
    Object? shiftName = freezed,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? isCurrentlyWorking = null,
    Object? workerShiftId = freezed,
  }) {
    return _then(_$ShiftInfoResponseImpl(
      shiftId: freezed == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftName: freezed == shiftName
          ? _value.shiftName
          : shiftName // ignore: cast_nullable_to_non_nullable
              as String?,
      startTime: freezed == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String?,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String?,
      isCurrentlyWorking: null == isCurrentlyWorking
          ? _value.isCurrentlyWorking
          : isCurrentlyWorking // ignore: cast_nullable_to_non_nullable
              as bool,
      workerShiftId: freezed == workerShiftId
          ? _value.workerShiftId
          : workerShiftId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ShiftInfoResponseImpl implements _ShiftInfoResponse {
  const _$ShiftInfoResponseImpl(
      {this.shiftId,
      this.shiftName,
      this.startTime,
      this.endTime,
      this.isCurrentlyWorking = false,
      this.workerShiftId});

  factory _$ShiftInfoResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShiftInfoResponseImplFromJson(json);

  @override
  final String? shiftId;
  @override
  final String? shiftName;
  @override
  final String? startTime;
  @override
  final String? endTime;
  @override
  @JsonKey()
  final bool isCurrentlyWorking;
  @override
  final String? workerShiftId;

  @override
  String toString() {
    return 'ShiftInfoResponse(shiftId: $shiftId, shiftName: $shiftName, startTime: $startTime, endTime: $endTime, isCurrentlyWorking: $isCurrentlyWorking, workerShiftId: $workerShiftId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShiftInfoResponseImpl &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId) &&
            (identical(other.shiftName, shiftName) ||
                other.shiftName == shiftName) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.isCurrentlyWorking, isCurrentlyWorking) ||
                other.isCurrentlyWorking == isCurrentlyWorking) &&
            (identical(other.workerShiftId, workerShiftId) ||
                other.workerShiftId == workerShiftId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, shiftId, shiftName, startTime,
      endTime, isCurrentlyWorking, workerShiftId);

  /// Create a copy of ShiftInfoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShiftInfoResponseImplCopyWith<_$ShiftInfoResponseImpl> get copyWith =>
      __$$ShiftInfoResponseImplCopyWithImpl<_$ShiftInfoResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShiftInfoResponseImplToJson(
      this,
    );
  }
}

abstract class _ShiftInfoResponse implements ShiftInfoResponse {
  const factory _ShiftInfoResponse(
      {final String? shiftId,
      final String? shiftName,
      final String? startTime,
      final String? endTime,
      final bool isCurrentlyWorking,
      final String? workerShiftId}) = _$ShiftInfoResponseImpl;

  factory _ShiftInfoResponse.fromJson(Map<String, dynamic> json) =
      _$ShiftInfoResponseImpl.fromJson;

  @override
  String? get shiftId;
  @override
  String? get shiftName;
  @override
  String? get startTime;
  @override
  String? get endTime;
  @override
  bool get isCurrentlyWorking;
  @override
  String? get workerShiftId;

  /// Create a copy of ShiftInfoResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShiftInfoResponseImplCopyWith<_$ShiftInfoResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DailyPerformanceResponse _$DailyPerformanceResponseFromJson(
    Map<String, dynamic> json) {
  return _DailyPerformanceResponse.fromJson(json);
}

/// @nodoc
mixin _$DailyPerformanceResponse {
  String? get workerId => throw _privateConstructorUsedError;
  String? get workerName => throw _privateConstructorUsedError;
  String? get date => throw _privateConstructorUsedError;
  int get operationsStarted => throw _privateConstructorUsedError;
  int get operationsCompleted => throw _privateConstructorUsedError;
  int get operationsPaused => throw _privateConstructorUsedError;
  int get totalQuantityProduced => throw _privateConstructorUsedError;
  int get totalQuantityScrapped => throw _privateConstructorUsedError;
  double get efficiency => throw _privateConstructorUsedError;
  int get totalActiveMinutes => throw _privateConstructorUsedError;
  int get totalIdleMinutes => throw _privateConstructorUsedError;
  int get issuesReported => throw _privateConstructorUsedError;

  /// Serializes this DailyPerformanceResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DailyPerformanceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DailyPerformanceResponseCopyWith<DailyPerformanceResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyPerformanceResponseCopyWith<$Res> {
  factory $DailyPerformanceResponseCopyWith(DailyPerformanceResponse value,
          $Res Function(DailyPerformanceResponse) then) =
      _$DailyPerformanceResponseCopyWithImpl<$Res, DailyPerformanceResponse>;
  @useResult
  $Res call(
      {String? workerId,
      String? workerName,
      String? date,
      int operationsStarted,
      int operationsCompleted,
      int operationsPaused,
      int totalQuantityProduced,
      int totalQuantityScrapped,
      double efficiency,
      int totalActiveMinutes,
      int totalIdleMinutes,
      int issuesReported});
}

/// @nodoc
class _$DailyPerformanceResponseCopyWithImpl<$Res,
        $Val extends DailyPerformanceResponse>
    implements $DailyPerformanceResponseCopyWith<$Res> {
  _$DailyPerformanceResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DailyPerformanceResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = freezed,
    Object? workerName = freezed,
    Object? date = freezed,
    Object? operationsStarted = null,
    Object? operationsCompleted = null,
    Object? operationsPaused = null,
    Object? totalQuantityProduced = null,
    Object? totalQuantityScrapped = null,
    Object? efficiency = null,
    Object? totalActiveMinutes = null,
    Object? totalIdleMinutes = null,
    Object? issuesReported = null,
  }) {
    return _then(_value.copyWith(
      workerId: freezed == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String?,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      operationsStarted: null == operationsStarted
          ? _value.operationsStarted
          : operationsStarted // ignore: cast_nullable_to_non_nullable
              as int,
      operationsCompleted: null == operationsCompleted
          ? _value.operationsCompleted
          : operationsCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      operationsPaused: null == operationsPaused
          ? _value.operationsPaused
          : operationsPaused // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuantityProduced: null == totalQuantityProduced
          ? _value.totalQuantityProduced
          : totalQuantityProduced // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuantityScrapped: null == totalQuantityScrapped
          ? _value.totalQuantityScrapped
          : totalQuantityScrapped // ignore: cast_nullable_to_non_nullable
              as int,
      efficiency: null == efficiency
          ? _value.efficiency
          : efficiency // ignore: cast_nullable_to_non_nullable
              as double,
      totalActiveMinutes: null == totalActiveMinutes
          ? _value.totalActiveMinutes
          : totalActiveMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      totalIdleMinutes: null == totalIdleMinutes
          ? _value.totalIdleMinutes
          : totalIdleMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      issuesReported: null == issuesReported
          ? _value.issuesReported
          : issuesReported // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DailyPerformanceResponseImplCopyWith<$Res>
    implements $DailyPerformanceResponseCopyWith<$Res> {
  factory _$$DailyPerformanceResponseImplCopyWith(
          _$DailyPerformanceResponseImpl value,
          $Res Function(_$DailyPerformanceResponseImpl) then) =
      __$$DailyPerformanceResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? workerId,
      String? workerName,
      String? date,
      int operationsStarted,
      int operationsCompleted,
      int operationsPaused,
      int totalQuantityProduced,
      int totalQuantityScrapped,
      double efficiency,
      int totalActiveMinutes,
      int totalIdleMinutes,
      int issuesReported});
}

/// @nodoc
class __$$DailyPerformanceResponseImplCopyWithImpl<$Res>
    extends _$DailyPerformanceResponseCopyWithImpl<$Res,
        _$DailyPerformanceResponseImpl>
    implements _$$DailyPerformanceResponseImplCopyWith<$Res> {
  __$$DailyPerformanceResponseImplCopyWithImpl(
      _$DailyPerformanceResponseImpl _value,
      $Res Function(_$DailyPerformanceResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of DailyPerformanceResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = freezed,
    Object? workerName = freezed,
    Object? date = freezed,
    Object? operationsStarted = null,
    Object? operationsCompleted = null,
    Object? operationsPaused = null,
    Object? totalQuantityProduced = null,
    Object? totalQuantityScrapped = null,
    Object? efficiency = null,
    Object? totalActiveMinutes = null,
    Object? totalIdleMinutes = null,
    Object? issuesReported = null,
  }) {
    return _then(_$DailyPerformanceResponseImpl(
      workerId: freezed == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String?,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      operationsStarted: null == operationsStarted
          ? _value.operationsStarted
          : operationsStarted // ignore: cast_nullable_to_non_nullable
              as int,
      operationsCompleted: null == operationsCompleted
          ? _value.operationsCompleted
          : operationsCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      operationsPaused: null == operationsPaused
          ? _value.operationsPaused
          : operationsPaused // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuantityProduced: null == totalQuantityProduced
          ? _value.totalQuantityProduced
          : totalQuantityProduced // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuantityScrapped: null == totalQuantityScrapped
          ? _value.totalQuantityScrapped
          : totalQuantityScrapped // ignore: cast_nullable_to_non_nullable
              as int,
      efficiency: null == efficiency
          ? _value.efficiency
          : efficiency // ignore: cast_nullable_to_non_nullable
              as double,
      totalActiveMinutes: null == totalActiveMinutes
          ? _value.totalActiveMinutes
          : totalActiveMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      totalIdleMinutes: null == totalIdleMinutes
          ? _value.totalIdleMinutes
          : totalIdleMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      issuesReported: null == issuesReported
          ? _value.issuesReported
          : issuesReported // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DailyPerformanceResponseImpl implements _DailyPerformanceResponse {
  const _$DailyPerformanceResponseImpl(
      {this.workerId,
      this.workerName,
      this.date,
      this.operationsStarted = 0,
      this.operationsCompleted = 0,
      this.operationsPaused = 0,
      this.totalQuantityProduced = 0,
      this.totalQuantityScrapped = 0,
      this.efficiency = 0.0,
      this.totalActiveMinutes = 0,
      this.totalIdleMinutes = 0,
      this.issuesReported = 0});

  factory _$DailyPerformanceResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DailyPerformanceResponseImplFromJson(json);

  @override
  final String? workerId;
  @override
  final String? workerName;
  @override
  final String? date;
  @override
  @JsonKey()
  final int operationsStarted;
  @override
  @JsonKey()
  final int operationsCompleted;
  @override
  @JsonKey()
  final int operationsPaused;
  @override
  @JsonKey()
  final int totalQuantityProduced;
  @override
  @JsonKey()
  final int totalQuantityScrapped;
  @override
  @JsonKey()
  final double efficiency;
  @override
  @JsonKey()
  final int totalActiveMinutes;
  @override
  @JsonKey()
  final int totalIdleMinutes;
  @override
  @JsonKey()
  final int issuesReported;

  @override
  String toString() {
    return 'DailyPerformanceResponse(workerId: $workerId, workerName: $workerName, date: $date, operationsStarted: $operationsStarted, operationsCompleted: $operationsCompleted, operationsPaused: $operationsPaused, totalQuantityProduced: $totalQuantityProduced, totalQuantityScrapped: $totalQuantityScrapped, efficiency: $efficiency, totalActiveMinutes: $totalActiveMinutes, totalIdleMinutes: $totalIdleMinutes, issuesReported: $issuesReported)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyPerformanceResponseImpl &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.workerName, workerName) ||
                other.workerName == workerName) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.operationsStarted, operationsStarted) ||
                other.operationsStarted == operationsStarted) &&
            (identical(other.operationsCompleted, operationsCompleted) ||
                other.operationsCompleted == operationsCompleted) &&
            (identical(other.operationsPaused, operationsPaused) ||
                other.operationsPaused == operationsPaused) &&
            (identical(other.totalQuantityProduced, totalQuantityProduced) ||
                other.totalQuantityProduced == totalQuantityProduced) &&
            (identical(other.totalQuantityScrapped, totalQuantityScrapped) ||
                other.totalQuantityScrapped == totalQuantityScrapped) &&
            (identical(other.efficiency, efficiency) ||
                other.efficiency == efficiency) &&
            (identical(other.totalActiveMinutes, totalActiveMinutes) ||
                other.totalActiveMinutes == totalActiveMinutes) &&
            (identical(other.totalIdleMinutes, totalIdleMinutes) ||
                other.totalIdleMinutes == totalIdleMinutes) &&
            (identical(other.issuesReported, issuesReported) ||
                other.issuesReported == issuesReported));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      workerId,
      workerName,
      date,
      operationsStarted,
      operationsCompleted,
      operationsPaused,
      totalQuantityProduced,
      totalQuantityScrapped,
      efficiency,
      totalActiveMinutes,
      totalIdleMinutes,
      issuesReported);

  /// Create a copy of DailyPerformanceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyPerformanceResponseImplCopyWith<_$DailyPerformanceResponseImpl>
      get copyWith => __$$DailyPerformanceResponseImplCopyWithImpl<
          _$DailyPerformanceResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DailyPerformanceResponseImplToJson(
      this,
    );
  }
}

abstract class _DailyPerformanceResponse implements DailyPerformanceResponse {
  const factory _DailyPerformanceResponse(
      {final String? workerId,
      final String? workerName,
      final String? date,
      final int operationsStarted,
      final int operationsCompleted,
      final int operationsPaused,
      final int totalQuantityProduced,
      final int totalQuantityScrapped,
      final double efficiency,
      final int totalActiveMinutes,
      final int totalIdleMinutes,
      final int issuesReported}) = _$DailyPerformanceResponseImpl;

  factory _DailyPerformanceResponse.fromJson(Map<String, dynamic> json) =
      _$DailyPerformanceResponseImpl.fromJson;

  @override
  String? get workerId;
  @override
  String? get workerName;
  @override
  String? get date;
  @override
  int get operationsStarted;
  @override
  int get operationsCompleted;
  @override
  int get operationsPaused;
  @override
  int get totalQuantityProduced;
  @override
  int get totalQuantityScrapped;
  @override
  double get efficiency;
  @override
  int get totalActiveMinutes;
  @override
  int get totalIdleMinutes;
  @override
  int get issuesReported;

  /// Create a copy of DailyPerformanceResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DailyPerformanceResponseImplCopyWith<_$DailyPerformanceResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AttendanceResponse _$AttendanceResponseFromJson(Map<String, dynamic> json) {
  return _AttendanceResponse.fromJson(json);
}

/// @nodoc
mixin _$AttendanceResponse {
  String? get id => throw _privateConstructorUsedError;
  String? get workerId => throw _privateConstructorUsedError;
  String? get date => throw _privateConstructorUsedError;
  String? get shiftId => throw _privateConstructorUsedError;
  String? get shiftName => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get clockIn => throw _privateConstructorUsedError;
  String? get clockOut => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this AttendanceResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceResponseCopyWith<AttendanceResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceResponseCopyWith<$Res> {
  factory $AttendanceResponseCopyWith(
          AttendanceResponse value, $Res Function(AttendanceResponse) then) =
      _$AttendanceResponseCopyWithImpl<$Res, AttendanceResponse>;
  @useResult
  $Res call(
      {String? id,
      String? workerId,
      String? date,
      String? shiftId,
      String? shiftName,
      String? status,
      String? clockIn,
      String? clockOut,
      String? notes});
}

/// @nodoc
class _$AttendanceResponseCopyWithImpl<$Res, $Val extends AttendanceResponse>
    implements $AttendanceResponseCopyWith<$Res> {
  _$AttendanceResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workerId = freezed,
    Object? date = freezed,
    Object? shiftId = freezed,
    Object? shiftName = freezed,
    Object? status = freezed,
    Object? clockIn = freezed,
    Object? clockOut = freezed,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      workerId: freezed == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String?,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftId: freezed == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftName: freezed == shiftName
          ? _value.shiftName
          : shiftName // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      clockIn: freezed == clockIn
          ? _value.clockIn
          : clockIn // ignore: cast_nullable_to_non_nullable
              as String?,
      clockOut: freezed == clockOut
          ? _value.clockOut
          : clockOut // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AttendanceResponseImplCopyWith<$Res>
    implements $AttendanceResponseCopyWith<$Res> {
  factory _$$AttendanceResponseImplCopyWith(_$AttendanceResponseImpl value,
          $Res Function(_$AttendanceResponseImpl) then) =
      __$$AttendanceResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? workerId,
      String? date,
      String? shiftId,
      String? shiftName,
      String? status,
      String? clockIn,
      String? clockOut,
      String? notes});
}

/// @nodoc
class __$$AttendanceResponseImplCopyWithImpl<$Res>
    extends _$AttendanceResponseCopyWithImpl<$Res, _$AttendanceResponseImpl>
    implements _$$AttendanceResponseImplCopyWith<$Res> {
  __$$AttendanceResponseImplCopyWithImpl(_$AttendanceResponseImpl _value,
      $Res Function(_$AttendanceResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of AttendanceResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workerId = freezed,
    Object? date = freezed,
    Object? shiftId = freezed,
    Object? shiftName = freezed,
    Object? status = freezed,
    Object? clockIn = freezed,
    Object? clockOut = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$AttendanceResponseImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      workerId: freezed == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String?,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftId: freezed == shiftId
          ? _value.shiftId
          : shiftId // ignore: cast_nullable_to_non_nullable
              as String?,
      shiftName: freezed == shiftName
          ? _value.shiftName
          : shiftName // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      clockIn: freezed == clockIn
          ? _value.clockIn
          : clockIn // ignore: cast_nullable_to_non_nullable
              as String?,
      clockOut: freezed == clockOut
          ? _value.clockOut
          : clockOut // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceResponseImpl implements _AttendanceResponse {
  const _$AttendanceResponseImpl(
      {this.id,
      this.workerId,
      this.date,
      this.shiftId,
      this.shiftName,
      this.status,
      this.clockIn,
      this.clockOut,
      this.notes});

  factory _$AttendanceResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttendanceResponseImplFromJson(json);

  @override
  final String? id;
  @override
  final String? workerId;
  @override
  final String? date;
  @override
  final String? shiftId;
  @override
  final String? shiftName;
  @override
  final String? status;
  @override
  final String? clockIn;
  @override
  final String? clockOut;
  @override
  final String? notes;

  @override
  String toString() {
    return 'AttendanceResponse(id: $id, workerId: $workerId, date: $date, shiftId: $shiftId, shiftName: $shiftName, status: $status, clockIn: $clockIn, clockOut: $clockOut, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.shiftId, shiftId) || other.shiftId == shiftId) &&
            (identical(other.shiftName, shiftName) ||
                other.shiftName == shiftName) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.clockIn, clockIn) || other.clockIn == clockIn) &&
            (identical(other.clockOut, clockOut) ||
                other.clockOut == clockOut) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, workerId, date, shiftId,
      shiftName, status, clockIn, clockOut, notes);

  /// Create a copy of AttendanceResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceResponseImplCopyWith<_$AttendanceResponseImpl> get copyWith =>
      __$$AttendanceResponseImplCopyWithImpl<_$AttendanceResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceResponseImplToJson(
      this,
    );
  }
}

abstract class _AttendanceResponse implements AttendanceResponse {
  const factory _AttendanceResponse(
      {final String? id,
      final String? workerId,
      final String? date,
      final String? shiftId,
      final String? shiftName,
      final String? status,
      final String? clockIn,
      final String? clockOut,
      final String? notes}) = _$AttendanceResponseImpl;

  factory _AttendanceResponse.fromJson(Map<String, dynamic> json) =
      _$AttendanceResponseImpl.fromJson;

  @override
  String? get id;
  @override
  String? get workerId;
  @override
  String? get date;
  @override
  String? get shiftId;
  @override
  String? get shiftName;
  @override
  String? get status;
  @override
  String? get clockIn;
  @override
  String? get clockOut;
  @override
  String? get notes;

  /// Create a copy of AttendanceResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceResponseImplCopyWith<_$AttendanceResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
