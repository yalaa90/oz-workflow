export type WorkOrderStatus =
  | "In Progress"
  | "Delayed"
  | "On Hold"
  | "Waiting Quality"
  | "Rework Required"
  | "Completed"
  | "Approved"
  | "Waiting Material";

export type WorkOrderPriority = "High" | "Medium" | "Low";

export interface OperationStep {
  step: string;
  planStart: string;
  planEnd: string;
  actualStart: string | null;
  actualEnd: string | null;
  status: string;
  machine: string;
  worker: string;
  delay: number;
  reason?: string;
}

export interface WorkOrder {
  id: string;
  batch: string;
  part: string;
  project: string;
  qty: number;
  station: string;
  pallet: string;
  shelf: string;
  location: string;
  prevSt: string;
  nextSt: string;
  moveStatus: string;
  status: WorkOrderStatus;
  progress: number;
  priority: WorkOrderPriority;
  delay: number;
  sap: string;
  supervisor: string;
  timeline: OperationStep[];
}

export const STATUS_COLORS: Record<string, string> = {
  "In Progress": "#0EA5E9",
  Delayed: "#EF4444",
  "On Hold": "#F97316",
  "Waiting Quality": "#F59E0B",
  "Rework Required": "#8B5CF6",
  Completed: "#10B981",
  Approved: "#10B981",
  "On Time": "#10B981",
  "Waiting Material": "#F59E0B",
  Active: "#0EA5E9",
  Overloaded: "#F97316",
  Maintenance: "#F59E0B",
  Idle: "#6E7681",
  "Alert Sent": "#EF4444",
  Urgent: "#EF4444",
  Escalated: "#EF4444",
  Ready: "#10B981",
};
