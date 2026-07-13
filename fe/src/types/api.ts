export type BackendWorkOrderStatus =
  | "DRAFT"
  | "PLANNED"
  | "SCHEDULED"
  | "IN_PROGRESS"
  | "ON_HOLD"
  | "COMPLETED"
  | "CANCELLED";

export type BackendPriority = "LOW" | "MEDIUM" | "HIGH" | "CRITICAL";

export type BackendOperationStatus =
  | "PENDING"
  | "IN_PROGRESS"
  | "COMPLETED"
  | "ON_HOLD"
  | "CANCELLED";

export type BackendOperationType =
  | "CUTTING"
  | "ASSEMBLING"
  | "MACHINING"
  | "WELDING"
  | "PAINTING"
  | "PACKAGING"
  | "QUALITY_CHECK"
  | "OTHER";

export interface WorkOrderListResponse {
  id: string;
  orderNumber: string;
  productName: string;
  status: BackendWorkOrderStatus;
  priority: BackendPriority;
  plannedStartDate: string;
  plannedEndDate: string;
  quantity: number;
}

export interface WorkOrderResponse {
  id: string;
  orderNumber: string;
  productName: string;
  description: string;
  quantity: number;
  unitOfMeasure: string;
  status: BackendWorkOrderStatus;
  priority: BackendPriority;
  plannedStartDate: string;
  plannedEndDate: string;
  actualStartDate: string | null;
  actualEndDate: string | null;
  departmentId: string;
  departmentName: string;
  stationId: string;
  stationName: string;
  supervisorId: string;
  supervisorName: string;
  materialId: string;
  requiredMaterialQuantity: number;
  allocatedMaterialQuantity: number;
  sapOrderReference: string;
  version: number;
  operations: OperationResponse[];
  createdAt: string;
  updatedAt: string;
}

export interface OperationResponse {
  id: string;
  workOrderId: string;
  name: string;
  description: string;
  sequenceNumber: number;
  operationType: BackendOperationType;
  plannedDurationMinutes: number;
  actualDurationMinutes: number | null;
  status: BackendOperationStatus;
  machineId: string | null;
  machineName: string | null;
  workerId: string | null;
  workerName: string | null;
  quantity: number;
  defectQuantity: number;
  isBottleneck: boolean;
}

export interface Page<T> {
  content: T[];
  totalElements: number;
  totalPages: number;
  number: number;
  size: number;
  empty: boolean;
  first: boolean;
  last: boolean;
}
