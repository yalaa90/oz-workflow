import 'package:json_annotation/json_annotation.dart';

enum WorkOrderStatus {
  @JsonValue('DRAFT')
  draft,
  @JsonValue('PLANNED')
  planned,
  @JsonValue('SCHEDULED')
  scheduled,
  @JsonValue('IN_PROGRESS')
  inProgress,
  @JsonValue('ON_HOLD')
  onHold,
  @JsonValue('COMPLETED')
  completed,
  @JsonValue('CANCELLED')
  cancelled;

  String get displayName {
    return switch (this) {
      WorkOrderStatus.draft => 'Draft',
      WorkOrderStatus.planned => 'Planned',
      WorkOrderStatus.scheduled => 'Scheduled',
      WorkOrderStatus.inProgress => 'In Progress',
      WorkOrderStatus.onHold => 'On Hold',
      WorkOrderStatus.completed => 'Completed',
      WorkOrderStatus.cancelled => 'Cancelled',
    };
  }

  String get apiValue => name;
}

enum Priority {
  @JsonValue('LOW')
  low,
  @JsonValue('MEDIUM')
  medium,
  @JsonValue('HIGH')
  high,
  @JsonValue('CRITICAL')
  critical;

  String get displayName {
    return switch (this) {
      Priority.low => 'Low',
      Priority.medium => 'Medium',
      Priority.high => 'High',
      Priority.critical => 'Critical',
    };
  }
}

enum OperationType {
  @JsonValue('CUTTING')
  cutting,
  @JsonValue('ASSEMBLING')
  assembling,
  @JsonValue('MACHINING')
  machining,
  @JsonValue('WELDING')
  welding,
  @JsonValue('PAINTING')
  painting,
  @JsonValue('PACKAGING')
  packaging,
  @JsonValue('QUALITY_CHECK')
  qualityCheck,
  @JsonValue('OTHER')
  other;

  String get displayName {
    return switch (this) {
      OperationType.cutting => 'Cutting',
      OperationType.assembling => 'Assembling',
      OperationType.machining => 'Machining',
      OperationType.welding => 'Welding',
      OperationType.painting => 'Painting',
      OperationType.packaging => 'Packaging',
      OperationType.qualityCheck => 'Quality Check',
      OperationType.other => 'Other',
    };
  }
}

enum OperationStatus {
  @JsonValue('PENDING')
  pending,
  @JsonValue('IN_PROGRESS')
  inProgress,
  @JsonValue('COMPLETED')
  completed,
  @JsonValue('ON_HOLD')
  onHold,
  @JsonValue('CANCELLED')
  cancelled;

  String get displayName {
    return switch (this) {
      OperationStatus.pending => 'Pending',
      OperationStatus.inProgress => 'In Progress',
      OperationStatus.completed => 'Completed',
      OperationStatus.onHold => 'On Hold',
      OperationStatus.cancelled => 'Cancelled',
    };
  }
}

enum OperationExecutionStatus {
  @JsonValue('STARTED')
  started,
  @JsonValue('PAUSED')
  paused,
  @JsonValue('COMPLETED')
  completed,
  @JsonValue('ABORTED')
  aborted;

  String get displayName {
    return switch (this) {
      OperationExecutionStatus.started => 'Started',
      OperationExecutionStatus.paused => 'Paused',
      OperationExecutionStatus.completed => 'Completed',
      OperationExecutionStatus.aborted => 'Aborted',
    };
  }
}

enum WorkerRole {
  @JsonValue('OPERATOR')
  operator,
  @JsonValue('SUPERVISOR')
  supervisor,
  @JsonValue('TECHNICIAN')
  technician,
  @JsonValue('QUALITY_INSPECTOR')
  qualityInspector,
  @JsonValue('MAINTENANCE_ENGINEER')
  maintenanceEngineer;

  String get displayName {
    return switch (this) {
      WorkerRole.operator => 'Operator',
      WorkerRole.supervisor => 'Supervisor',
      WorkerRole.technician => 'Technician',
      WorkerRole.qualityInspector => 'Quality Inspector',
      WorkerRole.maintenanceEngineer => 'Maintenance Engineer',
    };
  }
}

enum MachineStatus {
  @JsonValue('AVAILABLE')
  available,
  @JsonValue('IN_USE')
  inUse,
  @JsonValue('UNDER_MAINTENANCE')
  underMaintenance,
  @JsonValue('OUT_OF_SERVICE')
  outOfService;

  String get displayName {
    return switch (this) {
      MachineStatus.available => 'Available',
      MachineStatus.inUse => 'In Use',
      MachineStatus.underMaintenance => 'Under Maintenance',
      MachineStatus.outOfService => 'Out of Service',
    };
  }
}

enum IssueType {
  @JsonValue('EQUIPMENT')
  equipment,
  @JsonValue('MATERIAL')
  material,
  @JsonValue('SAFETY')
  safety,
  @JsonValue('PROCESS')
  process,
  @JsonValue('QUALITY')
  quality,
  @JsonValue('ENVIRONMENT')
  environment,
  @JsonValue('OTHER')
  other;

  String get displayName {
    return switch (this) {
      IssueType.equipment => 'Machine Failure',
      IssueType.material => 'Material Missing',
      IssueType.safety => 'Safety Issue',
      IssueType.process => 'Supervisor Needed',
      IssueType.quality => 'Quality Issue',
      IssueType.environment => 'Tool Missing',
      IssueType.other => 'Other',
    };
  }
}

enum IssuePriority {
  @JsonValue('LOW')
  low,
  @JsonValue('MEDIUM')
  medium,
  @JsonValue('HIGH')
  high,
  @JsonValue('CRITICAL')
  critical;

  String get displayName {
    return switch (this) {
      IssuePriority.low => 'Low',
      IssuePriority.medium => 'Medium',
      IssuePriority.high => 'High',
      IssuePriority.critical => 'Critical',
    };
  }
}

enum IssueStatus {
  @JsonValue('OPEN')
  open,
  @JsonValue('IN_PROGRESS')
  inProgress,
  @JsonValue('RESOLVED')
  resolved,
  @JsonValue('CLOSED')
  closed;

  String get displayName {
    return switch (this) {
      IssueStatus.open => 'Open',
      IssueStatus.inProgress => 'In Progress',
      IssueStatus.resolved => 'Resolved',
      IssueStatus.closed => 'Closed',
    };
  }
}

enum QualityResult {
  @JsonValue('PASS')
  pass,
  @JsonValue('FAIL')
  fail,
  @JsonValue('CONDITIONAL_PASS')
  conditionalPass;

  String get displayName {
    return switch (this) {
      QualityResult.pass => 'Pass',
      QualityResult.fail => 'Fail',
      QualityResult.conditionalPass => 'Conditional Pass',
    };
  }
}

enum DowntimeReason {
  @JsonValue('MECHANICAL_FAILURE')
  mechanicalFailure,
  @JsonValue('ELECTRICAL_FAILURE')
  electricalFailure,
  @JsonValue('PLANNED_MAINTENANCE')
  plannedMaintenance,
  @JsonValue('MATERIAL_SHORTAGE')
  materialShortage,
  @JsonValue('CHANGEOVER')
  changeover,
  @JsonValue('OPERATOR_ABSENCE')
  operatorAbsence,
  @JsonValue('QUALITY_ISSUE')
  qualityIssue,
  @JsonValue('OTHER')
  other;

  String get displayName {
    return switch (this) {
      DowntimeReason.mechanicalFailure => 'Mechanical Failure',
      DowntimeReason.electricalFailure => 'Electrical Failure',
      DowntimeReason.plannedMaintenance => 'Planned Maintenance',
      DowntimeReason.materialShortage => 'Material Shortage',
      DowntimeReason.changeover => 'Changeover',
      DowntimeReason.operatorAbsence => 'Operator Absence',
      DowntimeReason.qualityIssue => 'Quality Issue',
      DowntimeReason.other => 'Other',
    };
  }
}
