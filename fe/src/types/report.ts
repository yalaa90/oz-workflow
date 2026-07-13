import type { RoleKey } from "./role";

export type ReportPriority = "High" | "Medium" | "Low";

export interface ReportDefinition {
  id: string;
  title: string;
  icon: string;
  roles: RoleKey[];
  status: string;
  issue: string;
  impact: string;
  action: string;
  owner: string;
  priority: ReportPriority;
}
