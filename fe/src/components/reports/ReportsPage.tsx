import { useAuthStore } from "@/stores/authStore";
import { REPORT_DEFINITIONS } from "@/data/reports";
import { useReportExport } from "@/hooks/useReportExport";
import { PageHeader } from "@/components/shared/PageHeader";
import { Card } from "@/components/shared/Card";
import { Lock } from "lucide-react";

const PRIORITY_COLORS: Record<string, string> = {
  High: "#FF4D4F",
  Medium: "#F4A621",
  Low: "#24C78B",
};

const REPORT_TYPE_MAP: Record<string, string> = {
  "exec-summary": "worker-productivity",
  bottleneck: "bottleneck",
  shortage: "bottleneck",
  "workflow-regularity": "plan-vs-actual",
  "plan-vs-actual": "plan-vs-actual",
  "wh-gap": "worker-productivity",
  "machine-util": "bottleneck",
  "worker-prod": "worker-productivity",
  "quality-rework": "bottleneck",
  "corrective-action": "plan-vs-actual",
};

export function ReportsPage() {
  const { currentRole } = useAuthStore();
  const { downloadReport } = useReportExport();

  const accessibleCount = REPORT_DEFINITIONS.filter((r) =>
    currentRole ? r.roles.includes(currentRole) : false,
  ).length;

  return (
    <div>
      <PageHeader
        title="Reports Center"
        subtitle="Decision-focused reports — current status, main issue, impact, recommended action, responsible owner"
      />

      <div className="mb-6 rounded-xl border border-oz-border bg-oz-surface px-4 py-3 text-[13px] text-oz-sub">
        Your role has access to {accessibleCount} of {REPORT_DEFINITIONS.length}{" "}
        report types.
      </div>

      <div className="grid grid-cols-2 gap-4">
        {REPORT_DEFINITIONS.map((report) => {
          const isAllowed = currentRole
            ? report.roles.includes(currentRole)
            : false;
          const pc = PRIORITY_COLORS[report.priority] || "#5A6478";

          return (
            <Card
              key={report.id}
              className={`transition-opacity ${isAllowed ? "" : "opacity-35"}`}
              style={{
                borderLeft: `3px solid ${isAllowed ? pc : "var(--color-oz-border)"}`,
              }}
            >
              <div className="mb-3 flex items-center justify-between">
                <div className="flex items-center gap-3">
                  <span className="text-lg">
                    {isAllowed ? (
                      report.icon
                    ) : (
                      <Lock size={16} className="text-oz-muted" />
                    )}
                  </span>
                  <span
                    className={`text-[15px] font-bold ${isAllowed ? "text-oz-text" : "text-oz-muted"}`}
                  >
                    {report.title}
                  </span>
                </div>
                <span
                  className="rounded-full border px-2.5 py-0.5 text-[11px] font-bold"
                  style={{
                    color: pc,
                    borderColor: `${pc}40`,
                    background: `${pc}10`,
                  }}
                >
                  {report.priority}
                </span>
              </div>

              {isAllowed ? (
                <div className="space-y-2">
                  <div className="text-[13px] text-oz-sub">
                    <span className="font-semibold text-oz-muted">Status: </span>
                    {report.status}
                  </div>
                  <div className="text-[13px] text-oz-sub">
                    <span className="font-semibold text-oz-muted">Issue: </span>
                    {report.issue}
                  </div>
                  <div className="text-[13px] text-oz-sub">
                    <span className="font-semibold text-oz-muted">Impact: </span>
                    {report.impact}
                  </div>
                  <div className="text-[13px] text-oz-accent">
                    <span className="font-semibold text-oz-muted">Action: </span>
                    {report.action}
                  </div>
                  <div className="text-[13px] text-oz-sub">
                    <span className="font-semibold text-oz-muted">Owner: </span>
                    {report.owner}
                  </div>
                  <button
                    onClick={() => {
                      const reportType = REPORT_TYPE_MAP[report.id] || report.id;
                      downloadReport(reportType);
                    }}
                    className="mt-3 rounded-xl border border-oz-accent/40 bg-oz-accent/15 px-4 py-2 text-[13px] font-semibold text-oz-accent transition-all hover:bg-oz-accent/25"
                  >
                    Generate Report
                  </button>
                </div>
              ) : (
                <div className="text-[13px] text-oz-red">
                  Not authorized for your role
                </div>
              )}
            </Card>
          );
        })}
      </div>
    </div>
  );
}
