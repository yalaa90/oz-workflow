abstract class ApiPaths {
  static const String authLogin = '/api/auth/login';
  static const String authRefresh = '/api/auth/refresh';
  static const String authMe = '/api/auth/me';

  // Worker Portal
  static String workerDashboard(String workerId) =>
      '/worker-portal/$workerId/dashboard';
  static String workerAssignments(String workerId) =>
      '/worker-portal/$workerId/work-orders';
  static String workerCurrentOperation(String workerId) =>
      '/worker-portal/$workerId/current-operation';
  static String workerPerformance(String workerId) =>
      '/worker-portal/$workerId/performance';
  static String workerShiftInfo(String workerId) =>
      '/worker-portal/$workerId/shift-info';
  static String workerAttendance(String workerId) =>
      '/worker-portal/$workerId/attendance';
  static String workerClockOut(String workerId) =>
      '/worker-portal/$workerId/attendance/clock-out';

  // Operations
  static String startOperation(String operationId) =>
      '/worker-portal/operations/$operationId/start';
  static String pauseOperation(String operationId) =>
      '/worker-portal/operations/$operationId/pause';
  static String resumeOperation(String operationId) =>
      '/worker-portal/operations/$operationId/resume';
  static String finishOperation(String operationId) =>
      '/worker-portal/operations/$operationId/finish';
  static String scanBarcode(String operationId) =>
      '/worker-portal/operations/$operationId/scan-barcode';
  static String scanQr(String operationId) =>
      '/worker-portal/operations/$operationId/scan-qr';
  static String confirmMaterial(String operationId) =>
      '/worker-portal/operations/$operationId/confirm-material';
  static String reportIssue(String operationId) =>
      '/worker-portal/operations/$operationId/report-issue';
  static String reportMachineBreakdown(String operationId) =>
      '/worker-portal/operations/$operationId/machine-breakdown';
  static String reportQualityIssue(String operationId) =>
      '/worker-portal/operations/$operationId/quality-issue';
  static String uploadAttachment(String operationId) =>
      '/worker-portal/operations/$operationId/attachments';
  static String addNote(String operationId) =>
      '/worker-portal/operations/$operationId/notes';
  static String operationInstructions(String operationId) =>
      '/worker-portal/operations/$operationId/instructions';
  static String operationDrawings(String operationId) =>
      '/worker-portal/operations/$operationId/drawings';
  static String operationHistory(String operationId) =>
      '/worker-portal/operations/$operationId/history';

  // Issues
  static const String issues = '/worker-portal/issues';
  static String resolveIssue(String issueId) =>
      '/worker-portal/issues/$issueId/resolve';

  // Work Orders
  static const String workOrders = '/work-orders';
  static String workOrderDetail(String id) => '/work-orders/$id';

  // Machines
  static const String machines = '/machines';
  static const String availableMachines = '/machines/available';

  // Materials
  static const String materials = '/materials';

  // Stations
  static const String stations = '/stations';
}
