import type {
  WorkOrderListResponse,
  WorkOrderResponse,
  OperationResponse,
  BackendWorkOrderStatus,
  BackendPriority,
  BackendOperationStatus,
} from "@/types/api";
import type {
  WorkOrder,
  WorkOrderStatus,
  WorkOrderPriority,
  OperationStep,
} from "@/types/work-order";

const STATUS_MAP: Record<BackendWorkOrderStatus, WorkOrderStatus> = {
  DRAFT: "On Hold",
  PLANNED: "Waiting Material",
  SCHEDULED: "Waiting Material",
  IN_PROGRESS: "In Progress",
  ON_HOLD: "On Hold",
  COMPLETED: "Completed",
  CANCELLED: "On Hold",
};

const PRIORITY_MAP: Record<BackendPriority, WorkOrderPriority> = {
  LOW: "Low",
  MEDIUM: "Medium",
  HIGH: "High",
  CRITICAL: "High",
};

const OP_STATUS_MAP: Record<BackendOperationStatus, string> = {
  PENDING: "Waiting",
  IN_PROGRESS: "In Progress",
  COMPLETED: "Completed",
  ON_HOLD: "On Hold",
  CANCELLED: "Cancelled",
};

function computeProgress(
  status: BackendWorkOrderStatus,
  operations: OperationResponse[],
  plannedStart: string,
  plannedEnd: string,
): number {
  if (status === "COMPLETED") return 100;
  if (status === "CANCELLED") return 0;

  if (operations.length > 0) {
    const completed = operations.filter((o) => o.status === "COMPLETED").length;
    return Math.round((completed / operations.length) * 100);
  }

  const now = new Date().getTime();
  const start = new Date(plannedStart).getTime();
  const end = new Date(plannedEnd).getTime();
  if (now <= start) return 0;
  if (now >= end) return 100;
  return Math.round(((now - start) / (end - start)) * 100);
}

function computeDelay(
  status: BackendWorkOrderStatus,
  plannedEnd: string,
): number {
  if (status === "COMPLETED" || status === "CANCELLED") return 0;
  const now = new Date().getTime();
  const planned = new Date(plannedEnd).getTime();
  const diffHours = (now - planned) / (1000 * 60 * 60);
  return diffHours > 0 ? Math.round(diffHours * 10) / 10 : 0;
}

function computeMoveStatus(
  status: BackendWorkOrderStatus,
  operations: OperationResponse[],
  departmentName: string,
  stationName: string,
): string {
  if (status === "COMPLETED") return "Completed — transferred to warehouse";
  if (status === "ON_HOLD") return "On hold — awaiting resolution";
  if (status === "PLANNED" || status === "SCHEDULED")
    return "Scheduled — not yet started";
  if (status === "DRAFT") return "Draft — pending planning";

  const inProgressOp = operations.find((o) => o.status === "IN_PROGRESS");
  if (inProgressOp) {
    const machine = inProgressOp.machineName
      ? ` on ${inProgressOp.machineName}`
      : "";
    return `${inProgressOp.name}${machine} in progress`;
  }

  return `At ${stationName}, ${departmentName}`;
}

export function adaptWorkOrderList(
  dto: WorkOrderListResponse,
  allOps?: OperationResponse[],
): WorkOrder {
  const ops = allOps || [];
  return {
    id: dto.id,
    batch: dto.orderNumber,
    part: dto.productName,
    project: dto.orderNumber,
    qty: dto.quantity,
    station: "",
    pallet: "",
    shelf: "",
    location: "",
    prevSt: "",
    nextSt: "",
    moveStatus: computeMoveStatus(dto.status, ops, "", ""),
    status: STATUS_MAP[dto.status],
    progress: computeProgress(dto.status, ops, dto.plannedStartDate, dto.plannedEndDate),
    priority: PRIORITY_MAP[dto.priority],
    delay: computeDelay(dto.status, dto.plannedEndDate),
    sap: dto.orderNumber,
    supervisor: "",
    timeline: [],
  };
}

export function adaptWorkOrderDetail(dto: WorkOrderResponse): WorkOrder {
  const sortedOps = [...dto.operations].sort(
    (a, b) => a.sequenceNumber - b.sequenceNumber,
  );

  return {
    id: dto.orderNumber,
    batch: dto.orderNumber,
    part: dto.productName,
    project: dto.description || dto.orderNumber,
    qty: dto.quantity,
    station: dto.stationName || "",
    pallet: "",
    shelf: "",
    location: dto.departmentName
      ? `${dto.departmentName} — ${dto.stationName}`
      : dto.stationName || "",
    prevSt: "",
    nextSt: "",
    moveStatus: computeMoveStatus(
      dto.status,
      sortedOps,
      dto.departmentName,
      dto.stationName,
    ),
    status: STATUS_MAP[dto.status],
    progress: computeProgress(
      dto.status,
      sortedOps,
      dto.plannedStartDate,
      dto.plannedEndDate,
    ),
    priority: PRIORITY_MAP[dto.priority],
    delay: computeDelay(dto.status, dto.plannedEndDate),
    sap: dto.sapOrderReference || dto.orderNumber,
    supervisor: dto.supervisorName || "",
    timeline: sortedOps.map(adaptOperationToTimeline),
  };
}

function adaptOperationToTimeline(op: OperationResponse): OperationStep {
  return {
    step: op.name,
    planStart: op.plannedDurationMinutes
      ? `${op.plannedDurationMinutes} min planned`
      : "—",
    planEnd: "",
    actualStart: op.actualDurationMinutes
      ? `${op.actualDurationMinutes} min actual`
      : null,
    actualEnd: null,
    status: OP_STATUS_MAP[op.status],
    machine: op.machineName || "—",
    worker: op.workerName || "—",
    delay:
      op.actualDurationMinutes && op.plannedDurationMinutes
        ? Math.max(0, op.actualDurationMinutes - op.plannedDurationMinutes)
        : 0,
    reason: op.isBottleneck ? "Bottleneck operation" : undefined,
  };
}
