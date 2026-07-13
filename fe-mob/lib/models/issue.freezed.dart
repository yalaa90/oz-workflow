// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'issue.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Issue _$IssueFromJson(Map<String, dynamic> json) {
  return _Issue.fromJson(json);
}

/// @nodoc
mixin _$Issue {
  String? get id => throw _privateConstructorUsedError;
  String? get workerId => throw _privateConstructorUsedError;
  String? get workerName => throw _privateConstructorUsedError;
  String? get operationId => throw _privateConstructorUsedError;
  String? get operationName => throw _privateConstructorUsedError;
  String? get workOrderId => throw _privateConstructorUsedError;
  String? get machineId => throw _privateConstructorUsedError;
  String? get machineName => throw _privateConstructorUsedError;
  IssueType? get type => throw _privateConstructorUsedError;
  IssuePriority? get priority => throw _privateConstructorUsedError;
  IssueStatus? get status => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get resolution => throw _privateConstructorUsedError;
  String? get reportedAt => throw _privateConstructorUsedError;
  String? get resolvedAt => throw _privateConstructorUsedError;
  String? get assignedToId => throw _privateConstructorUsedError;
  String? get assignedToName => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Issue to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Issue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IssueCopyWith<Issue> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IssueCopyWith<$Res> {
  factory $IssueCopyWith(Issue value, $Res Function(Issue) then) =
      _$IssueCopyWithImpl<$Res, Issue>;
  @useResult
  $Res call(
      {String? id,
      String? workerId,
      String? workerName,
      String? operationId,
      String? operationName,
      String? workOrderId,
      String? machineId,
      String? machineName,
      IssueType? type,
      IssuePriority? priority,
      IssueStatus? status,
      String? title,
      String? description,
      String? resolution,
      String? reportedAt,
      String? resolvedAt,
      String? assignedToId,
      String? assignedToName,
      String? createdAt});
}

/// @nodoc
class _$IssueCopyWithImpl<$Res, $Val extends Issue>
    implements $IssueCopyWith<$Res> {
  _$IssueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Issue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workerId = freezed,
    Object? workerName = freezed,
    Object? operationId = freezed,
    Object? operationName = freezed,
    Object? workOrderId = freezed,
    Object? machineId = freezed,
    Object? machineName = freezed,
    Object? type = freezed,
    Object? priority = freezed,
    Object? status = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? resolution = freezed,
    Object? reportedAt = freezed,
    Object? resolvedAt = freezed,
    Object? assignedToId = freezed,
    Object? assignedToName = freezed,
    Object? createdAt = freezed,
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
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      operationName: freezed == operationName
          ? _value.operationName
          : operationName // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineName: freezed == machineName
          ? _value.machineName
          : machineName // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as IssueType?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as IssuePriority?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as IssueStatus?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      resolution: freezed == resolution
          ? _value.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
      reportedAt: freezed == reportedAt
          ? _value.reportedAt
          : reportedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      assignedToId: freezed == assignedToId
          ? _value.assignedToId
          : assignedToId // ignore: cast_nullable_to_non_nullable
              as String?,
      assignedToName: freezed == assignedToName
          ? _value.assignedToName
          : assignedToName // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IssueImplCopyWith<$Res> implements $IssueCopyWith<$Res> {
  factory _$$IssueImplCopyWith(
          _$IssueImpl value, $Res Function(_$IssueImpl) then) =
      __$$IssueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? workerId,
      String? workerName,
      String? operationId,
      String? operationName,
      String? workOrderId,
      String? machineId,
      String? machineName,
      IssueType? type,
      IssuePriority? priority,
      IssueStatus? status,
      String? title,
      String? description,
      String? resolution,
      String? reportedAt,
      String? resolvedAt,
      String? assignedToId,
      String? assignedToName,
      String? createdAt});
}

/// @nodoc
class __$$IssueImplCopyWithImpl<$Res>
    extends _$IssueCopyWithImpl<$Res, _$IssueImpl>
    implements _$$IssueImplCopyWith<$Res> {
  __$$IssueImplCopyWithImpl(
      _$IssueImpl _value, $Res Function(_$IssueImpl) _then)
      : super(_value, _then);

  /// Create a copy of Issue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workerId = freezed,
    Object? workerName = freezed,
    Object? operationId = freezed,
    Object? operationName = freezed,
    Object? workOrderId = freezed,
    Object? machineId = freezed,
    Object? machineName = freezed,
    Object? type = freezed,
    Object? priority = freezed,
    Object? status = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? resolution = freezed,
    Object? reportedAt = freezed,
    Object? resolvedAt = freezed,
    Object? assignedToId = freezed,
    Object? assignedToName = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$IssueImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      workerId: freezed == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String?,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      operationName: freezed == operationName
          ? _value.operationName
          : operationName // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineName: freezed == machineName
          ? _value.machineName
          : machineName // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as IssueType?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as IssuePriority?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as IssueStatus?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      resolution: freezed == resolution
          ? _value.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
      reportedAt: freezed == reportedAt
          ? _value.reportedAt
          : reportedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      assignedToId: freezed == assignedToId
          ? _value.assignedToId
          : assignedToId // ignore: cast_nullable_to_non_nullable
              as String?,
      assignedToName: freezed == assignedToName
          ? _value.assignedToName
          : assignedToName // ignore: cast_nullable_to_non_nullable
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
class _$IssueImpl implements _Issue {
  const _$IssueImpl(
      {this.id,
      this.workerId,
      this.workerName,
      this.operationId,
      this.operationName,
      this.workOrderId,
      this.machineId,
      this.machineName,
      this.type,
      this.priority,
      this.status,
      this.title,
      this.description,
      this.resolution,
      this.reportedAt,
      this.resolvedAt,
      this.assignedToId,
      this.assignedToName,
      this.createdAt});

  factory _$IssueImpl.fromJson(Map<String, dynamic> json) =>
      _$$IssueImplFromJson(json);

  @override
  final String? id;
  @override
  final String? workerId;
  @override
  final String? workerName;
  @override
  final String? operationId;
  @override
  final String? operationName;
  @override
  final String? workOrderId;
  @override
  final String? machineId;
  @override
  final String? machineName;
  @override
  final IssueType? type;
  @override
  final IssuePriority? priority;
  @override
  final IssueStatus? status;
  @override
  final String? title;
  @override
  final String? description;
  @override
  final String? resolution;
  @override
  final String? reportedAt;
  @override
  final String? resolvedAt;
  @override
  final String? assignedToId;
  @override
  final String? assignedToName;
  @override
  final String? createdAt;

  @override
  String toString() {
    return 'Issue(id: $id, workerId: $workerId, workerName: $workerName, operationId: $operationId, operationName: $operationName, workOrderId: $workOrderId, machineId: $machineId, machineName: $machineName, type: $type, priority: $priority, status: $status, title: $title, description: $description, resolution: $resolution, reportedAt: $reportedAt, resolvedAt: $resolvedAt, assignedToId: $assignedToId, assignedToName: $assignedToName, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IssueImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.workerName, workerName) ||
                other.workerName == workerName) &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.operationName, operationName) ||
                other.operationName == operationName) &&
            (identical(other.workOrderId, workOrderId) ||
                other.workOrderId == workOrderId) &&
            (identical(other.machineId, machineId) ||
                other.machineId == machineId) &&
            (identical(other.machineName, machineName) ||
                other.machineName == machineName) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.resolution, resolution) ||
                other.resolution == resolution) &&
            (identical(other.reportedAt, reportedAt) ||
                other.reportedAt == reportedAt) &&
            (identical(other.resolvedAt, resolvedAt) ||
                other.resolvedAt == resolvedAt) &&
            (identical(other.assignedToId, assignedToId) ||
                other.assignedToId == assignedToId) &&
            (identical(other.assignedToName, assignedToName) ||
                other.assignedToName == assignedToName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        workerId,
        workerName,
        operationId,
        operationName,
        workOrderId,
        machineId,
        machineName,
        type,
        priority,
        status,
        title,
        description,
        resolution,
        reportedAt,
        resolvedAt,
        assignedToId,
        assignedToName,
        createdAt
      ]);

  /// Create a copy of Issue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IssueImplCopyWith<_$IssueImpl> get copyWith =>
      __$$IssueImplCopyWithImpl<_$IssueImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IssueImplToJson(
      this,
    );
  }
}

abstract class _Issue implements Issue {
  const factory _Issue(
      {final String? id,
      final String? workerId,
      final String? workerName,
      final String? operationId,
      final String? operationName,
      final String? workOrderId,
      final String? machineId,
      final String? machineName,
      final IssueType? type,
      final IssuePriority? priority,
      final IssueStatus? status,
      final String? title,
      final String? description,
      final String? resolution,
      final String? reportedAt,
      final String? resolvedAt,
      final String? assignedToId,
      final String? assignedToName,
      final String? createdAt}) = _$IssueImpl;

  factory _Issue.fromJson(Map<String, dynamic> json) = _$IssueImpl.fromJson;

  @override
  String? get id;
  @override
  String? get workerId;
  @override
  String? get workerName;
  @override
  String? get operationId;
  @override
  String? get operationName;
  @override
  String? get workOrderId;
  @override
  String? get machineId;
  @override
  String? get machineName;
  @override
  IssueType? get type;
  @override
  IssuePriority? get priority;
  @override
  IssueStatus? get status;
  @override
  String? get title;
  @override
  String? get description;
  @override
  String? get resolution;
  @override
  String? get reportedAt;
  @override
  String? get resolvedAt;
  @override
  String? get assignedToId;
  @override
  String? get assignedToName;
  @override
  String? get createdAt;

  /// Create a copy of Issue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IssueImplCopyWith<_$IssueImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

IssueResponse _$IssueResponseFromJson(Map<String, dynamic> json) {
  return _IssueResponse.fromJson(json);
}

/// @nodoc
mixin _$IssueResponse {
  String? get id => throw _privateConstructorUsedError;
  String? get workerId => throw _privateConstructorUsedError;
  String? get workerName => throw _privateConstructorUsedError;
  String? get operationId => throw _privateConstructorUsedError;
  String? get operationName => throw _privateConstructorUsedError;
  String? get workOrderId => throw _privateConstructorUsedError;
  String? get machineId => throw _privateConstructorUsedError;
  String? get machineName => throw _privateConstructorUsedError;
  IssueType? get type => throw _privateConstructorUsedError;
  IssuePriority? get priority => throw _privateConstructorUsedError;
  IssueStatus? get status => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get resolution => throw _privateConstructorUsedError;
  String? get reportedAt => throw _privateConstructorUsedError;
  String? get resolvedAt => throw _privateConstructorUsedError;
  String? get assignedToId => throw _privateConstructorUsedError;
  String? get assignedToName => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this IssueResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IssueResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IssueResponseCopyWith<IssueResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IssueResponseCopyWith<$Res> {
  factory $IssueResponseCopyWith(
          IssueResponse value, $Res Function(IssueResponse) then) =
      _$IssueResponseCopyWithImpl<$Res, IssueResponse>;
  @useResult
  $Res call(
      {String? id,
      String? workerId,
      String? workerName,
      String? operationId,
      String? operationName,
      String? workOrderId,
      String? machineId,
      String? machineName,
      IssueType? type,
      IssuePriority? priority,
      IssueStatus? status,
      String? title,
      String? description,
      String? resolution,
      String? reportedAt,
      String? resolvedAt,
      String? assignedToId,
      String? assignedToName,
      String? createdAt});
}

/// @nodoc
class _$IssueResponseCopyWithImpl<$Res, $Val extends IssueResponse>
    implements $IssueResponseCopyWith<$Res> {
  _$IssueResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IssueResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workerId = freezed,
    Object? workerName = freezed,
    Object? operationId = freezed,
    Object? operationName = freezed,
    Object? workOrderId = freezed,
    Object? machineId = freezed,
    Object? machineName = freezed,
    Object? type = freezed,
    Object? priority = freezed,
    Object? status = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? resolution = freezed,
    Object? reportedAt = freezed,
    Object? resolvedAt = freezed,
    Object? assignedToId = freezed,
    Object? assignedToName = freezed,
    Object? createdAt = freezed,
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
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      operationName: freezed == operationName
          ? _value.operationName
          : operationName // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineName: freezed == machineName
          ? _value.machineName
          : machineName // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as IssueType?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as IssuePriority?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as IssueStatus?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      resolution: freezed == resolution
          ? _value.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
      reportedAt: freezed == reportedAt
          ? _value.reportedAt
          : reportedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      assignedToId: freezed == assignedToId
          ? _value.assignedToId
          : assignedToId // ignore: cast_nullable_to_non_nullable
              as String?,
      assignedToName: freezed == assignedToName
          ? _value.assignedToName
          : assignedToName // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IssueResponseImplCopyWith<$Res>
    implements $IssueResponseCopyWith<$Res> {
  factory _$$IssueResponseImplCopyWith(
          _$IssueResponseImpl value, $Res Function(_$IssueResponseImpl) then) =
      __$$IssueResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? workerId,
      String? workerName,
      String? operationId,
      String? operationName,
      String? workOrderId,
      String? machineId,
      String? machineName,
      IssueType? type,
      IssuePriority? priority,
      IssueStatus? status,
      String? title,
      String? description,
      String? resolution,
      String? reportedAt,
      String? resolvedAt,
      String? assignedToId,
      String? assignedToName,
      String? createdAt});
}

/// @nodoc
class __$$IssueResponseImplCopyWithImpl<$Res>
    extends _$IssueResponseCopyWithImpl<$Res, _$IssueResponseImpl>
    implements _$$IssueResponseImplCopyWith<$Res> {
  __$$IssueResponseImplCopyWithImpl(
      _$IssueResponseImpl _value, $Res Function(_$IssueResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of IssueResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workerId = freezed,
    Object? workerName = freezed,
    Object? operationId = freezed,
    Object? operationName = freezed,
    Object? workOrderId = freezed,
    Object? machineId = freezed,
    Object? machineName = freezed,
    Object? type = freezed,
    Object? priority = freezed,
    Object? status = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? resolution = freezed,
    Object? reportedAt = freezed,
    Object? resolvedAt = freezed,
    Object? assignedToId = freezed,
    Object? assignedToName = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$IssueResponseImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      workerId: freezed == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String?,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      operationName: freezed == operationName
          ? _value.operationName
          : operationName // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineName: freezed == machineName
          ? _value.machineName
          : machineName // ignore: cast_nullable_to_non_nullable
              as String?,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as IssueType?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as IssuePriority?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as IssueStatus?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      resolution: freezed == resolution
          ? _value.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
      reportedAt: freezed == reportedAt
          ? _value.reportedAt
          : reportedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      assignedToId: freezed == assignedToId
          ? _value.assignedToId
          : assignedToId // ignore: cast_nullable_to_non_nullable
              as String?,
      assignedToName: freezed == assignedToName
          ? _value.assignedToName
          : assignedToName // ignore: cast_nullable_to_non_nullable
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
class _$IssueResponseImpl implements _IssueResponse {
  const _$IssueResponseImpl(
      {this.id,
      this.workerId,
      this.workerName,
      this.operationId,
      this.operationName,
      this.workOrderId,
      this.machineId,
      this.machineName,
      this.type,
      this.priority,
      this.status,
      this.title,
      this.description,
      this.resolution,
      this.reportedAt,
      this.resolvedAt,
      this.assignedToId,
      this.assignedToName,
      this.createdAt});

  factory _$IssueResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$IssueResponseImplFromJson(json);

  @override
  final String? id;
  @override
  final String? workerId;
  @override
  final String? workerName;
  @override
  final String? operationId;
  @override
  final String? operationName;
  @override
  final String? workOrderId;
  @override
  final String? machineId;
  @override
  final String? machineName;
  @override
  final IssueType? type;
  @override
  final IssuePriority? priority;
  @override
  final IssueStatus? status;
  @override
  final String? title;
  @override
  final String? description;
  @override
  final String? resolution;
  @override
  final String? reportedAt;
  @override
  final String? resolvedAt;
  @override
  final String? assignedToId;
  @override
  final String? assignedToName;
  @override
  final String? createdAt;

  @override
  String toString() {
    return 'IssueResponse(id: $id, workerId: $workerId, workerName: $workerName, operationId: $operationId, operationName: $operationName, workOrderId: $workOrderId, machineId: $machineId, machineName: $machineName, type: $type, priority: $priority, status: $status, title: $title, description: $description, resolution: $resolution, reportedAt: $reportedAt, resolvedAt: $resolvedAt, assignedToId: $assignedToId, assignedToName: $assignedToName, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IssueResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.workerName, workerName) ||
                other.workerName == workerName) &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.operationName, operationName) ||
                other.operationName == operationName) &&
            (identical(other.workOrderId, workOrderId) ||
                other.workOrderId == workOrderId) &&
            (identical(other.machineId, machineId) ||
                other.machineId == machineId) &&
            (identical(other.machineName, machineName) ||
                other.machineName == machineName) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.resolution, resolution) ||
                other.resolution == resolution) &&
            (identical(other.reportedAt, reportedAt) ||
                other.reportedAt == reportedAt) &&
            (identical(other.resolvedAt, resolvedAt) ||
                other.resolvedAt == resolvedAt) &&
            (identical(other.assignedToId, assignedToId) ||
                other.assignedToId == assignedToId) &&
            (identical(other.assignedToName, assignedToName) ||
                other.assignedToName == assignedToName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        workerId,
        workerName,
        operationId,
        operationName,
        workOrderId,
        machineId,
        machineName,
        type,
        priority,
        status,
        title,
        description,
        resolution,
        reportedAt,
        resolvedAt,
        assignedToId,
        assignedToName,
        createdAt
      ]);

  /// Create a copy of IssueResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IssueResponseImplCopyWith<_$IssueResponseImpl> get copyWith =>
      __$$IssueResponseImplCopyWithImpl<_$IssueResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IssueResponseImplToJson(
      this,
    );
  }
}

abstract class _IssueResponse implements IssueResponse {
  const factory _IssueResponse(
      {final String? id,
      final String? workerId,
      final String? workerName,
      final String? operationId,
      final String? operationName,
      final String? workOrderId,
      final String? machineId,
      final String? machineName,
      final IssueType? type,
      final IssuePriority? priority,
      final IssueStatus? status,
      final String? title,
      final String? description,
      final String? resolution,
      final String? reportedAt,
      final String? resolvedAt,
      final String? assignedToId,
      final String? assignedToName,
      final String? createdAt}) = _$IssueResponseImpl;

  factory _IssueResponse.fromJson(Map<String, dynamic> json) =
      _$IssueResponseImpl.fromJson;

  @override
  String? get id;
  @override
  String? get workerId;
  @override
  String? get workerName;
  @override
  String? get operationId;
  @override
  String? get operationName;
  @override
  String? get workOrderId;
  @override
  String? get machineId;
  @override
  String? get machineName;
  @override
  IssueType? get type;
  @override
  IssuePriority? get priority;
  @override
  IssueStatus? get status;
  @override
  String? get title;
  @override
  String? get description;
  @override
  String? get resolution;
  @override
  String? get reportedAt;
  @override
  String? get resolvedAt;
  @override
  String? get assignedToId;
  @override
  String? get assignedToName;
  @override
  String? get createdAt;

  /// Create a copy of IssueResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IssueResponseImplCopyWith<_$IssueResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReportIssueRequest _$ReportIssueRequestFromJson(Map<String, dynamic> json) {
  return _ReportIssueRequest.fromJson(json);
}

/// @nodoc
mixin _$ReportIssueRequest {
  String get workerId => throw _privateConstructorUsedError;
  String? get operationId => throw _privateConstructorUsedError;
  IssueType get type => throw _privateConstructorUsedError;
  IssuePriority get priority => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get machineId => throw _privateConstructorUsedError;

  /// Serializes this ReportIssueRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReportIssueRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReportIssueRequestCopyWith<ReportIssueRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportIssueRequestCopyWith<$Res> {
  factory $ReportIssueRequestCopyWith(
          ReportIssueRequest value, $Res Function(ReportIssueRequest) then) =
      _$ReportIssueRequestCopyWithImpl<$Res, ReportIssueRequest>;
  @useResult
  $Res call(
      {String workerId,
      String? operationId,
      IssueType type,
      IssuePriority priority,
      String title,
      String? description,
      String? machineId});
}

/// @nodoc
class _$ReportIssueRequestCopyWithImpl<$Res, $Val extends ReportIssueRequest>
    implements $ReportIssueRequestCopyWith<$Res> {
  _$ReportIssueRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReportIssueRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? operationId = freezed,
    Object? type = null,
    Object? priority = null,
    Object? title = null,
    Object? description = freezed,
    Object? machineId = freezed,
  }) {
    return _then(_value.copyWith(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as IssueType,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as IssuePriority,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReportIssueRequestImplCopyWith<$Res>
    implements $ReportIssueRequestCopyWith<$Res> {
  factory _$$ReportIssueRequestImplCopyWith(_$ReportIssueRequestImpl value,
          $Res Function(_$ReportIssueRequestImpl) then) =
      __$$ReportIssueRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String workerId,
      String? operationId,
      IssueType type,
      IssuePriority priority,
      String title,
      String? description,
      String? machineId});
}

/// @nodoc
class __$$ReportIssueRequestImplCopyWithImpl<$Res>
    extends _$ReportIssueRequestCopyWithImpl<$Res, _$ReportIssueRequestImpl>
    implements _$$ReportIssueRequestImplCopyWith<$Res> {
  __$$ReportIssueRequestImplCopyWithImpl(_$ReportIssueRequestImpl _value,
      $Res Function(_$ReportIssueRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of ReportIssueRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? operationId = freezed,
    Object? type = null,
    Object? priority = null,
    Object? title = null,
    Object? description = freezed,
    Object? machineId = freezed,
  }) {
    return _then(_$ReportIssueRequestImpl(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as IssueType,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as IssuePriority,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReportIssueRequestImpl implements _ReportIssueRequest {
  const _$ReportIssueRequestImpl(
      {required this.workerId,
      this.operationId,
      required this.type,
      required this.priority,
      required this.title,
      this.description,
      this.machineId});

  factory _$ReportIssueRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReportIssueRequestImplFromJson(json);

  @override
  final String workerId;
  @override
  final String? operationId;
  @override
  final IssueType type;
  @override
  final IssuePriority priority;
  @override
  final String title;
  @override
  final String? description;
  @override
  final String? machineId;

  @override
  String toString() {
    return 'ReportIssueRequest(workerId: $workerId, operationId: $operationId, type: $type, priority: $priority, title: $title, description: $description, machineId: $machineId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportIssueRequestImpl &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.machineId, machineId) ||
                other.machineId == machineId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, workerId, operationId, type,
      priority, title, description, machineId);

  /// Create a copy of ReportIssueRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportIssueRequestImplCopyWith<_$ReportIssueRequestImpl> get copyWith =>
      __$$ReportIssueRequestImplCopyWithImpl<_$ReportIssueRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReportIssueRequestImplToJson(
      this,
    );
  }
}

abstract class _ReportIssueRequest implements ReportIssueRequest {
  const factory _ReportIssueRequest(
      {required final String workerId,
      final String? operationId,
      required final IssueType type,
      required final IssuePriority priority,
      required final String title,
      final String? description,
      final String? machineId}) = _$ReportIssueRequestImpl;

  factory _ReportIssueRequest.fromJson(Map<String, dynamic> json) =
      _$ReportIssueRequestImpl.fromJson;

  @override
  String get workerId;
  @override
  String? get operationId;
  @override
  IssueType get type;
  @override
  IssuePriority get priority;
  @override
  String get title;
  @override
  String? get description;
  @override
  String? get machineId;

  /// Create a copy of ReportIssueRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReportIssueRequestImplCopyWith<_$ReportIssueRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReportMachineBreakdownRequest _$ReportMachineBreakdownRequestFromJson(
    Map<String, dynamic> json) {
  return _ReportMachineBreakdownRequest.fromJson(json);
}

/// @nodoc
mixin _$ReportMachineBreakdownRequest {
  String get workerId => throw _privateConstructorUsedError;
  String get machineId => throw _privateConstructorUsedError;
  String? get operationId => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get severity => throw _privateConstructorUsedError;

  /// Serializes this ReportMachineBreakdownRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReportMachineBreakdownRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReportMachineBreakdownRequestCopyWith<ReportMachineBreakdownRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportMachineBreakdownRequestCopyWith<$Res> {
  factory $ReportMachineBreakdownRequestCopyWith(
          ReportMachineBreakdownRequest value,
          $Res Function(ReportMachineBreakdownRequest) then) =
      _$ReportMachineBreakdownRequestCopyWithImpl<$Res,
          ReportMachineBreakdownRequest>;
  @useResult
  $Res call(
      {String workerId,
      String machineId,
      String? operationId,
      String? description,
      String? severity});
}

/// @nodoc
class _$ReportMachineBreakdownRequestCopyWithImpl<$Res,
        $Val extends ReportMachineBreakdownRequest>
    implements $ReportMachineBreakdownRequestCopyWith<$Res> {
  _$ReportMachineBreakdownRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReportMachineBreakdownRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? machineId = null,
    Object? operationId = freezed,
    Object? description = freezed,
    Object? severity = freezed,
  }) {
    return _then(_value.copyWith(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      machineId: null == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      severity: freezed == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReportMachineBreakdownRequestImplCopyWith<$Res>
    implements $ReportMachineBreakdownRequestCopyWith<$Res> {
  factory _$$ReportMachineBreakdownRequestImplCopyWith(
          _$ReportMachineBreakdownRequestImpl value,
          $Res Function(_$ReportMachineBreakdownRequestImpl) then) =
      __$$ReportMachineBreakdownRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String workerId,
      String machineId,
      String? operationId,
      String? description,
      String? severity});
}

/// @nodoc
class __$$ReportMachineBreakdownRequestImplCopyWithImpl<$Res>
    extends _$ReportMachineBreakdownRequestCopyWithImpl<$Res,
        _$ReportMachineBreakdownRequestImpl>
    implements _$$ReportMachineBreakdownRequestImplCopyWith<$Res> {
  __$$ReportMachineBreakdownRequestImplCopyWithImpl(
      _$ReportMachineBreakdownRequestImpl _value,
      $Res Function(_$ReportMachineBreakdownRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of ReportMachineBreakdownRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? machineId = null,
    Object? operationId = freezed,
    Object? description = freezed,
    Object? severity = freezed,
  }) {
    return _then(_$ReportMachineBreakdownRequestImpl(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      machineId: null == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      severity: freezed == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReportMachineBreakdownRequestImpl
    implements _ReportMachineBreakdownRequest {
  const _$ReportMachineBreakdownRequestImpl(
      {required this.workerId,
      required this.machineId,
      this.operationId,
      this.description,
      this.severity});

  factory _$ReportMachineBreakdownRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ReportMachineBreakdownRequestImplFromJson(json);

  @override
  final String workerId;
  @override
  final String machineId;
  @override
  final String? operationId;
  @override
  final String? description;
  @override
  final String? severity;

  @override
  String toString() {
    return 'ReportMachineBreakdownRequest(workerId: $workerId, machineId: $machineId, operationId: $operationId, description: $description, severity: $severity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportMachineBreakdownRequestImpl &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.machineId, machineId) ||
                other.machineId == machineId) &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.severity, severity) ||
                other.severity == severity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, workerId, machineId, operationId, description, severity);

  /// Create a copy of ReportMachineBreakdownRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportMachineBreakdownRequestImplCopyWith<
          _$ReportMachineBreakdownRequestImpl>
      get copyWith => __$$ReportMachineBreakdownRequestImplCopyWithImpl<
          _$ReportMachineBreakdownRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReportMachineBreakdownRequestImplToJson(
      this,
    );
  }
}

abstract class _ReportMachineBreakdownRequest
    implements ReportMachineBreakdownRequest {
  const factory _ReportMachineBreakdownRequest(
      {required final String workerId,
      required final String machineId,
      final String? operationId,
      final String? description,
      final String? severity}) = _$ReportMachineBreakdownRequestImpl;

  factory _ReportMachineBreakdownRequest.fromJson(Map<String, dynamic> json) =
      _$ReportMachineBreakdownRequestImpl.fromJson;

  @override
  String get workerId;
  @override
  String get machineId;
  @override
  String? get operationId;
  @override
  String? get description;
  @override
  String? get severity;

  /// Create a copy of ReportMachineBreakdownRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReportMachineBreakdownRequestImplCopyWith<
          _$ReportMachineBreakdownRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ReportQualityIssueRequest _$ReportQualityIssueRequestFromJson(
    Map<String, dynamic> json) {
  return _ReportQualityIssueRequest.fromJson(json);
}

/// @nodoc
mixin _$ReportQualityIssueRequest {
  String get workerId => throw _privateConstructorUsedError;
  String? get operationId => throw _privateConstructorUsedError;
  String? get defectType => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  double? get quantityAffected => throw _privateConstructorUsedError;
  String? get severity => throw _privateConstructorUsedError;
  String? get machineId => throw _privateConstructorUsedError;

  /// Serializes this ReportQualityIssueRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReportQualityIssueRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReportQualityIssueRequestCopyWith<ReportQualityIssueRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportQualityIssueRequestCopyWith<$Res> {
  factory $ReportQualityIssueRequestCopyWith(ReportQualityIssueRequest value,
          $Res Function(ReportQualityIssueRequest) then) =
      _$ReportQualityIssueRequestCopyWithImpl<$Res, ReportQualityIssueRequest>;
  @useResult
  $Res call(
      {String workerId,
      String? operationId,
      String? defectType,
      String? description,
      double? quantityAffected,
      String? severity,
      String? machineId});
}

/// @nodoc
class _$ReportQualityIssueRequestCopyWithImpl<$Res,
        $Val extends ReportQualityIssueRequest>
    implements $ReportQualityIssueRequestCopyWith<$Res> {
  _$ReportQualityIssueRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReportQualityIssueRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? operationId = freezed,
    Object? defectType = freezed,
    Object? description = freezed,
    Object? quantityAffected = freezed,
    Object? severity = freezed,
    Object? machineId = freezed,
  }) {
    return _then(_value.copyWith(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      defectType: freezed == defectType
          ? _value.defectType
          : defectType // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      quantityAffected: freezed == quantityAffected
          ? _value.quantityAffected
          : quantityAffected // ignore: cast_nullable_to_non_nullable
              as double?,
      severity: freezed == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReportQualityIssueRequestImplCopyWith<$Res>
    implements $ReportQualityIssueRequestCopyWith<$Res> {
  factory _$$ReportQualityIssueRequestImplCopyWith(
          _$ReportQualityIssueRequestImpl value,
          $Res Function(_$ReportQualityIssueRequestImpl) then) =
      __$$ReportQualityIssueRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String workerId,
      String? operationId,
      String? defectType,
      String? description,
      double? quantityAffected,
      String? severity,
      String? machineId});
}

/// @nodoc
class __$$ReportQualityIssueRequestImplCopyWithImpl<$Res>
    extends _$ReportQualityIssueRequestCopyWithImpl<$Res,
        _$ReportQualityIssueRequestImpl>
    implements _$$ReportQualityIssueRequestImplCopyWith<$Res> {
  __$$ReportQualityIssueRequestImplCopyWithImpl(
      _$ReportQualityIssueRequestImpl _value,
      $Res Function(_$ReportQualityIssueRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of ReportQualityIssueRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? workerId = null,
    Object? operationId = freezed,
    Object? defectType = freezed,
    Object? description = freezed,
    Object? quantityAffected = freezed,
    Object? severity = freezed,
    Object? machineId = freezed,
  }) {
    return _then(_$ReportQualityIssueRequestImpl(
      workerId: null == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      defectType: freezed == defectType
          ? _value.defectType
          : defectType // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      quantityAffected: freezed == quantityAffected
          ? _value.quantityAffected
          : quantityAffected // ignore: cast_nullable_to_non_nullable
              as double?,
      severity: freezed == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReportQualityIssueRequestImpl implements _ReportQualityIssueRequest {
  const _$ReportQualityIssueRequestImpl(
      {required this.workerId,
      this.operationId,
      this.defectType,
      this.description,
      this.quantityAffected,
      this.severity,
      this.machineId});

  factory _$ReportQualityIssueRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReportQualityIssueRequestImplFromJson(json);

  @override
  final String workerId;
  @override
  final String? operationId;
  @override
  final String? defectType;
  @override
  final String? description;
  @override
  final double? quantityAffected;
  @override
  final String? severity;
  @override
  final String? machineId;

  @override
  String toString() {
    return 'ReportQualityIssueRequest(workerId: $workerId, operationId: $operationId, defectType: $defectType, description: $description, quantityAffected: $quantityAffected, severity: $severity, machineId: $machineId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportQualityIssueRequestImpl &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.defectType, defectType) ||
                other.defectType == defectType) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quantityAffected, quantityAffected) ||
                other.quantityAffected == quantityAffected) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.machineId, machineId) ||
                other.machineId == machineId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, workerId, operationId,
      defectType, description, quantityAffected, severity, machineId);

  /// Create a copy of ReportQualityIssueRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportQualityIssueRequestImplCopyWith<_$ReportQualityIssueRequestImpl>
      get copyWith => __$$ReportQualityIssueRequestImplCopyWithImpl<
          _$ReportQualityIssueRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReportQualityIssueRequestImplToJson(
      this,
    );
  }
}

abstract class _ReportQualityIssueRequest implements ReportQualityIssueRequest {
  const factory _ReportQualityIssueRequest(
      {required final String workerId,
      final String? operationId,
      final String? defectType,
      final String? description,
      final double? quantityAffected,
      final String? severity,
      final String? machineId}) = _$ReportQualityIssueRequestImpl;

  factory _ReportQualityIssueRequest.fromJson(Map<String, dynamic> json) =
      _$ReportQualityIssueRequestImpl.fromJson;

  @override
  String get workerId;
  @override
  String? get operationId;
  @override
  String? get defectType;
  @override
  String? get description;
  @override
  double? get quantityAffected;
  @override
  String? get severity;
  @override
  String? get machineId;

  /// Create a copy of ReportQualityIssueRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReportQualityIssueRequestImplCopyWith<_$ReportQualityIssueRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

QualityIssueResponse _$QualityIssueResponseFromJson(Map<String, dynamic> json) {
  return _QualityIssueResponse.fromJson(json);
}

/// @nodoc
mixin _$QualityIssueResponse {
  String? get id => throw _privateConstructorUsedError;
  String? get workerId => throw _privateConstructorUsedError;
  String? get workerName => throw _privateConstructorUsedError;
  String? get operationId => throw _privateConstructorUsedError;
  String? get operationName => throw _privateConstructorUsedError;
  String? get workOrderId => throw _privateConstructorUsedError;
  String? get machineId => throw _privateConstructorUsedError;
  String? get machineName => throw _privateConstructorUsedError;
  String? get defectType => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  double? get quantityAffected => throw _privateConstructorUsedError;
  String? get severity => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get correctiveAction => throw _privateConstructorUsedError;
  String? get reportedAt => throw _privateConstructorUsedError;
  String? get resolvedAt => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this QualityIssueResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QualityIssueResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QualityIssueResponseCopyWith<QualityIssueResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QualityIssueResponseCopyWith<$Res> {
  factory $QualityIssueResponseCopyWith(QualityIssueResponse value,
          $Res Function(QualityIssueResponse) then) =
      _$QualityIssueResponseCopyWithImpl<$Res, QualityIssueResponse>;
  @useResult
  $Res call(
      {String? id,
      String? workerId,
      String? workerName,
      String? operationId,
      String? operationName,
      String? workOrderId,
      String? machineId,
      String? machineName,
      String? defectType,
      String? description,
      double? quantityAffected,
      String? severity,
      String? status,
      String? correctiveAction,
      String? reportedAt,
      String? resolvedAt,
      String? createdAt});
}

/// @nodoc
class _$QualityIssueResponseCopyWithImpl<$Res,
        $Val extends QualityIssueResponse>
    implements $QualityIssueResponseCopyWith<$Res> {
  _$QualityIssueResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QualityIssueResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workerId = freezed,
    Object? workerName = freezed,
    Object? operationId = freezed,
    Object? operationName = freezed,
    Object? workOrderId = freezed,
    Object? machineId = freezed,
    Object? machineName = freezed,
    Object? defectType = freezed,
    Object? description = freezed,
    Object? quantityAffected = freezed,
    Object? severity = freezed,
    Object? status = freezed,
    Object? correctiveAction = freezed,
    Object? reportedAt = freezed,
    Object? resolvedAt = freezed,
    Object? createdAt = freezed,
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
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      operationName: freezed == operationName
          ? _value.operationName
          : operationName // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineName: freezed == machineName
          ? _value.machineName
          : machineName // ignore: cast_nullable_to_non_nullable
              as String?,
      defectType: freezed == defectType
          ? _value.defectType
          : defectType // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      quantityAffected: freezed == quantityAffected
          ? _value.quantityAffected
          : quantityAffected // ignore: cast_nullable_to_non_nullable
              as double?,
      severity: freezed == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      correctiveAction: freezed == correctiveAction
          ? _value.correctiveAction
          : correctiveAction // ignore: cast_nullable_to_non_nullable
              as String?,
      reportedAt: freezed == reportedAt
          ? _value.reportedAt
          : reportedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QualityIssueResponseImplCopyWith<$Res>
    implements $QualityIssueResponseCopyWith<$Res> {
  factory _$$QualityIssueResponseImplCopyWith(_$QualityIssueResponseImpl value,
          $Res Function(_$QualityIssueResponseImpl) then) =
      __$$QualityIssueResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? id,
      String? workerId,
      String? workerName,
      String? operationId,
      String? operationName,
      String? workOrderId,
      String? machineId,
      String? machineName,
      String? defectType,
      String? description,
      double? quantityAffected,
      String? severity,
      String? status,
      String? correctiveAction,
      String? reportedAt,
      String? resolvedAt,
      String? createdAt});
}

/// @nodoc
class __$$QualityIssueResponseImplCopyWithImpl<$Res>
    extends _$QualityIssueResponseCopyWithImpl<$Res, _$QualityIssueResponseImpl>
    implements _$$QualityIssueResponseImplCopyWith<$Res> {
  __$$QualityIssueResponseImplCopyWithImpl(_$QualityIssueResponseImpl _value,
      $Res Function(_$QualityIssueResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of QualityIssueResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? workerId = freezed,
    Object? workerName = freezed,
    Object? operationId = freezed,
    Object? operationName = freezed,
    Object? workOrderId = freezed,
    Object? machineId = freezed,
    Object? machineName = freezed,
    Object? defectType = freezed,
    Object? description = freezed,
    Object? quantityAffected = freezed,
    Object? severity = freezed,
    Object? status = freezed,
    Object? correctiveAction = freezed,
    Object? reportedAt = freezed,
    Object? resolvedAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$QualityIssueResponseImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      workerId: freezed == workerId
          ? _value.workerId
          : workerId // ignore: cast_nullable_to_non_nullable
              as String?,
      workerName: freezed == workerName
          ? _value.workerName
          : workerName // ignore: cast_nullable_to_non_nullable
              as String?,
      operationId: freezed == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String?,
      operationName: freezed == operationName
          ? _value.operationName
          : operationName // ignore: cast_nullable_to_non_nullable
              as String?,
      workOrderId: freezed == workOrderId
          ? _value.workOrderId
          : workOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineId: freezed == machineId
          ? _value.machineId
          : machineId // ignore: cast_nullable_to_non_nullable
              as String?,
      machineName: freezed == machineName
          ? _value.machineName
          : machineName // ignore: cast_nullable_to_non_nullable
              as String?,
      defectType: freezed == defectType
          ? _value.defectType
          : defectType // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      quantityAffected: freezed == quantityAffected
          ? _value.quantityAffected
          : quantityAffected // ignore: cast_nullable_to_non_nullable
              as double?,
      severity: freezed == severity
          ? _value.severity
          : severity // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      correctiveAction: freezed == correctiveAction
          ? _value.correctiveAction
          : correctiveAction // ignore: cast_nullable_to_non_nullable
              as String?,
      reportedAt: freezed == reportedAt
          ? _value.reportedAt
          : reportedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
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
class _$QualityIssueResponseImpl implements _QualityIssueResponse {
  const _$QualityIssueResponseImpl(
      {this.id,
      this.workerId,
      this.workerName,
      this.operationId,
      this.operationName,
      this.workOrderId,
      this.machineId,
      this.machineName,
      this.defectType,
      this.description,
      this.quantityAffected,
      this.severity,
      this.status,
      this.correctiveAction,
      this.reportedAt,
      this.resolvedAt,
      this.createdAt});

  factory _$QualityIssueResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$QualityIssueResponseImplFromJson(json);

  @override
  final String? id;
  @override
  final String? workerId;
  @override
  final String? workerName;
  @override
  final String? operationId;
  @override
  final String? operationName;
  @override
  final String? workOrderId;
  @override
  final String? machineId;
  @override
  final String? machineName;
  @override
  final String? defectType;
  @override
  final String? description;
  @override
  final double? quantityAffected;
  @override
  final String? severity;
  @override
  final String? status;
  @override
  final String? correctiveAction;
  @override
  final String? reportedAt;
  @override
  final String? resolvedAt;
  @override
  final String? createdAt;

  @override
  String toString() {
    return 'QualityIssueResponse(id: $id, workerId: $workerId, workerName: $workerName, operationId: $operationId, operationName: $operationName, workOrderId: $workOrderId, machineId: $machineId, machineName: $machineName, defectType: $defectType, description: $description, quantityAffected: $quantityAffected, severity: $severity, status: $status, correctiveAction: $correctiveAction, reportedAt: $reportedAt, resolvedAt: $resolvedAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QualityIssueResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.workerId, workerId) ||
                other.workerId == workerId) &&
            (identical(other.workerName, workerName) ||
                other.workerName == workerName) &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.operationName, operationName) ||
                other.operationName == operationName) &&
            (identical(other.workOrderId, workOrderId) ||
                other.workOrderId == workOrderId) &&
            (identical(other.machineId, machineId) ||
                other.machineId == machineId) &&
            (identical(other.machineName, machineName) ||
                other.machineName == machineName) &&
            (identical(other.defectType, defectType) ||
                other.defectType == defectType) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quantityAffected, quantityAffected) ||
                other.quantityAffected == quantityAffected) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.correctiveAction, correctiveAction) ||
                other.correctiveAction == correctiveAction) &&
            (identical(other.reportedAt, reportedAt) ||
                other.reportedAt == reportedAt) &&
            (identical(other.resolvedAt, resolvedAt) ||
                other.resolvedAt == resolvedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      workerId,
      workerName,
      operationId,
      operationName,
      workOrderId,
      machineId,
      machineName,
      defectType,
      description,
      quantityAffected,
      severity,
      status,
      correctiveAction,
      reportedAt,
      resolvedAt,
      createdAt);

  /// Create a copy of QualityIssueResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QualityIssueResponseImplCopyWith<_$QualityIssueResponseImpl>
      get copyWith =>
          __$$QualityIssueResponseImplCopyWithImpl<_$QualityIssueResponseImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QualityIssueResponseImplToJson(
      this,
    );
  }
}

abstract class _QualityIssueResponse implements QualityIssueResponse {
  const factory _QualityIssueResponse(
      {final String? id,
      final String? workerId,
      final String? workerName,
      final String? operationId,
      final String? operationName,
      final String? workOrderId,
      final String? machineId,
      final String? machineName,
      final String? defectType,
      final String? description,
      final double? quantityAffected,
      final String? severity,
      final String? status,
      final String? correctiveAction,
      final String? reportedAt,
      final String? resolvedAt,
      final String? createdAt}) = _$QualityIssueResponseImpl;

  factory _QualityIssueResponse.fromJson(Map<String, dynamic> json) =
      _$QualityIssueResponseImpl.fromJson;

  @override
  String? get id;
  @override
  String? get workerId;
  @override
  String? get workerName;
  @override
  String? get operationId;
  @override
  String? get operationName;
  @override
  String? get workOrderId;
  @override
  String? get machineId;
  @override
  String? get machineName;
  @override
  String? get defectType;
  @override
  String? get description;
  @override
  double? get quantityAffected;
  @override
  String? get severity;
  @override
  String? get status;
  @override
  String? get correctiveAction;
  @override
  String? get reportedAt;
  @override
  String? get resolvedAt;
  @override
  String? get createdAt;

  /// Create a copy of QualityIssueResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QualityIssueResponseImplCopyWith<_$QualityIssueResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UploadImageRequest _$UploadImageRequestFromJson(Map<String, dynamic> json) {
  return _UploadImageRequest.fromJson(json);
}

/// @nodoc
mixin _$UploadImageRequest {
  String get operationId => throw _privateConstructorUsedError;
  String get fileName => throw _privateConstructorUsedError;
  String get fileType => throw _privateConstructorUsedError;
  int? get fileSize => throw _privateConstructorUsedError;
  String? get base64Data => throw _privateConstructorUsedError;

  /// Serializes this UploadImageRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UploadImageRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UploadImageRequestCopyWith<UploadImageRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UploadImageRequestCopyWith<$Res> {
  factory $UploadImageRequestCopyWith(
          UploadImageRequest value, $Res Function(UploadImageRequest) then) =
      _$UploadImageRequestCopyWithImpl<$Res, UploadImageRequest>;
  @useResult
  $Res call(
      {String operationId,
      String fileName,
      String fileType,
      int? fileSize,
      String? base64Data});
}

/// @nodoc
class _$UploadImageRequestCopyWithImpl<$Res, $Val extends UploadImageRequest>
    implements $UploadImageRequestCopyWith<$Res> {
  _$UploadImageRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UploadImageRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? operationId = null,
    Object? fileName = null,
    Object? fileType = null,
    Object? fileSize = freezed,
    Object? base64Data = freezed,
  }) {
    return _then(_value.copyWith(
      operationId: null == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String,
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
      fileType: null == fileType
          ? _value.fileType
          : fileType // ignore: cast_nullable_to_non_nullable
              as String,
      fileSize: freezed == fileSize
          ? _value.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int?,
      base64Data: freezed == base64Data
          ? _value.base64Data
          : base64Data // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UploadImageRequestImplCopyWith<$Res>
    implements $UploadImageRequestCopyWith<$Res> {
  factory _$$UploadImageRequestImplCopyWith(_$UploadImageRequestImpl value,
          $Res Function(_$UploadImageRequestImpl) then) =
      __$$UploadImageRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String operationId,
      String fileName,
      String fileType,
      int? fileSize,
      String? base64Data});
}

/// @nodoc
class __$$UploadImageRequestImplCopyWithImpl<$Res>
    extends _$UploadImageRequestCopyWithImpl<$Res, _$UploadImageRequestImpl>
    implements _$$UploadImageRequestImplCopyWith<$Res> {
  __$$UploadImageRequestImplCopyWithImpl(_$UploadImageRequestImpl _value,
      $Res Function(_$UploadImageRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of UploadImageRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? operationId = null,
    Object? fileName = null,
    Object? fileType = null,
    Object? fileSize = freezed,
    Object? base64Data = freezed,
  }) {
    return _then(_$UploadImageRequestImpl(
      operationId: null == operationId
          ? _value.operationId
          : operationId // ignore: cast_nullable_to_non_nullable
              as String,
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
      fileType: null == fileType
          ? _value.fileType
          : fileType // ignore: cast_nullable_to_non_nullable
              as String,
      fileSize: freezed == fileSize
          ? _value.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int?,
      base64Data: freezed == base64Data
          ? _value.base64Data
          : base64Data // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UploadImageRequestImpl implements _UploadImageRequest {
  const _$UploadImageRequestImpl(
      {required this.operationId,
      required this.fileName,
      required this.fileType,
      this.fileSize,
      this.base64Data});

  factory _$UploadImageRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UploadImageRequestImplFromJson(json);

  @override
  final String operationId;
  @override
  final String fileName;
  @override
  final String fileType;
  @override
  final int? fileSize;
  @override
  final String? base64Data;

  @override
  String toString() {
    return 'UploadImageRequest(operationId: $operationId, fileName: $fileName, fileType: $fileType, fileSize: $fileSize, base64Data: $base64Data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadImageRequestImpl &&
            (identical(other.operationId, operationId) ||
                other.operationId == operationId) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.fileType, fileType) ||
                other.fileType == fileType) &&
            (identical(other.fileSize, fileSize) ||
                other.fileSize == fileSize) &&
            (identical(other.base64Data, base64Data) ||
                other.base64Data == base64Data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, operationId, fileName, fileType, fileSize, base64Data);

  /// Create a copy of UploadImageRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadImageRequestImplCopyWith<_$UploadImageRequestImpl> get copyWith =>
      __$$UploadImageRequestImplCopyWithImpl<_$UploadImageRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UploadImageRequestImplToJson(
      this,
    );
  }
}

abstract class _UploadImageRequest implements UploadImageRequest {
  const factory _UploadImageRequest(
      {required final String operationId,
      required final String fileName,
      required final String fileType,
      final int? fileSize,
      final String? base64Data}) = _$UploadImageRequestImpl;

  factory _UploadImageRequest.fromJson(Map<String, dynamic> json) =
      _$UploadImageRequestImpl.fromJson;

  @override
  String get operationId;
  @override
  String get fileName;
  @override
  String get fileType;
  @override
  int? get fileSize;
  @override
  String? get base64Data;

  /// Create a copy of UploadImageRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UploadImageRequestImplCopyWith<_$UploadImageRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
