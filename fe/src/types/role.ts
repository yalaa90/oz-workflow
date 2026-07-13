export type RoleKey =
  | "system_admin"
  | "top_management"
  | "production_manager"
  | "production_engineer"
  | "station_supervisor"
  | "quality_supervisor"
  | "worker";

export interface Role {
  label: string;
  icon: string;
  color: string;
  badge: string;
  station: string | null;
  pages: string[];
  actions: string[];
}

export const ROLES: Record<RoleKey, Role> = {
  system_admin: {
    label: "System Admin",
    icon: "S",
    color: "#8B5CF6",
    badge: "System Admin",
    station: null,
    pages: [
      "dashboard",
      "workflow",
      "workorders",
      "wodetail",
      "material",
      "quality",
      "analytics",
      "reports",
      "audit",
      "sap",
      "settings",
      "permissions",
    ],
    actions: [
      "start_op",
      "hold_op",
      "finish_op",
      "approve_quality",
      "reject_quality",
      "rework_quality",
      "change_priority",
      "escalate",
      "manage_users",
      "manage_sap",
      "view_exec_kpi",
      "view_worker_perf",
      "assign_worker",
    ],
  },
  top_management: {
    label: "Top Management",
    icon: "T",
    color: "#F59E0B",
    badge: "Top Management View",
    station: null,
    pages: ["dashboard", "workflow", "analytics", "reports"],
    actions: ["view_exec_kpi"],
  },
  production_manager: {
    label: "Production Manager",
    icon: "PM",
    color: "#0EA5E9",
    badge: "Production Manager View",
    station: null,
    pages: [
      "dashboard",
      "workflow",
      "workorders",
      "wodetail",
      "material",
      "analytics",
      "reports",
      "audit",
    ],
    actions: [
      "change_priority",
      "escalate",
      "view_exec_kpi",
      "view_worker_perf",
    ],
  },
  production_engineer: {
    label: "Production Engineer",
    icon: "PE",
    color: "#10B981",
    badge: "Production Engineer View",
    station: null,
    pages: ["workflow", "workorders", "wodetail", "material", "analytics", "reports"],
    actions: ["escalate", "view_worker_perf", "add_tech_note"],
  },
  station_supervisor: {
    label: "Station Supervisor",
    icon: "SS",
    color: "#F97316",
    badge: "Supervisor — Welding",
    station: "Welding",
    pages: ["station", "material"],
    actions: [
      "start_op",
      "hold_op",
      "finish_op",
      "assign_location",
      "notify_next",
      "assign_worker",
      "confirm_material",
    ],
  },
  quality_supervisor: {
    label: "Quality Supervisor",
    icon: "QS",
    color: "#10B981",
    badge: "Quality Supervisor View",
    station: null,
    pages: ["quality", "reports"],
    actions: ["approve_quality", "reject_quality", "rework_quality"],
  },
  worker: {
    label: "Worker / Operator",
    icon: "W",
    color: "#6E7681",
    badge: "Worker View",
    station: "Welding",
    pages: ["worker"],
    actions: ["start_op", "hold_op", "finish_op"],
  },
};

export const PAGE_META: Record<string, string> = {
  dashboard: "Executive Dashboard",
  workflow: "Live Workflow Map",
  workorders: "Work Orders",
  wodetail: "WO Detail",
  material: "Material Tracking",
  quality: "Quality Control",
  analytics: "Analytics",
  reports: "Reports",
  audit: "Audit Log",
  sap: "SAP Integration",
  settings: "Settings",
  permissions: "Permissions Matrix",
  station: "Station Dashboard",
  worker: "My Tasks",
};

export const ACTION_LABELS: Record<string, string> = {
  start_op: "Start Operation",
  hold_op: "Hold Operation",
  finish_op: "Finish Operation",
  approve_quality: "Approve Quality",
  reject_quality: "Reject Quality",
  rework_quality: "Request Rework",
  change_priority: "Change WO Priority",
  escalate: "Escalate Delay",
  manage_users: "Manage Users",
  manage_sap: "Manage SAP",
  view_exec_kpi: "View Exec KPIs",
  view_worker_perf: "View Worker Perf",
  add_tech_note: "Add Technical Note",
  assign_location: "Assign Pallet/Location",
  notify_next: "Notify Next Station",
  assign_worker: "Assign Worker",
  confirm_material: "Confirm Material Received",
};
