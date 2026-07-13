import { useAuthStore } from "@/stores/authStore";
import { useWorkOrderDetail } from "@/hooks/useWorkOrderDetail";
import { MOCK_WORK_ORDERS } from "@/data/work-orders";
import { adaptWorkOrderDetail } from "@/lib/adapters";
import { Card } from "@/components/shared/Card";
import { StatusBadge } from "@/components/shared/StatusBadge";

export function WorkOrderDetailPage() {
  const { selectedWoId, setPage } = useAuthStore();
  const { data, isLoading, isError } = useWorkOrderDetail(selectedWoId);

  let w;
  if (data && !isError) {
    w = adaptWorkOrderDetail(data);
  } else {
    w = MOCK_WORK_ORDERS.find((wo) => wo.id === selectedWoId);
  }

  if (isLoading) {
    return (
      <div className="mt-20 text-center text-oz-sub">
        Loading work order details...
      </div>
    );
  }

  if (!w) {
    return (
      <div className="mt-20 text-center text-oz-muted">
        {selectedWoId
          ? "Failed to load work order."
          : "Select a work order from the Work Orders page."}
      </div>
    );
  }

  const canEscalate = useAuthStore.getState().canDo("change_priority");

  const infoPairs: [string, string, boolean?][] = [
    ["Work Order", w.id, true],
    ["Batch", w.batch, true],
    ["SAP Ref", w.sap, true],
    ["Part", w.part],
    ["Project", w.project],
    ["Quantity", String(w.qty), true],
    ["Supervisor", w.supervisor || "—"],
  ];

  const locationPairs: [string, string][] = [
    ["Current Station", w.station],
    ["Current Pallet", w.pallet],
    ["Current Shelf/Rack", w.shelf],
    ["Physical Location", w.location],
    ["Previous Station", w.prevSt],
    ["Next Station", w.nextSt],
    ["Line Position", `After ${w.prevSt} / Before ${w.nextSt}`],
    ["Movement Status", w.moveStatus],
  ];

  return (
    <div>
      <button
        onClick={() => setPage("workorders")}
        className="mb-4 rounded-xl border border-oz-border bg-oz-surface px-4 py-2 text-[14px] font-semibold text-oz-muted transition-all hover:bg-white/5 hover:text-oz-text"
      >
        ← Back to Work Orders
      </button>

      <div className="mb-6">
        <h1 className="text-[36px] font-bold leading-tight text-oz-text">
          Work Order {w.id}
        </h1>
        <p className="mt-1 text-[15px] text-oz-muted">
          {w.part} — {w.project}
        </p>
      </div>

      <div className="mb-6 grid grid-cols-2 gap-6">
        <Card>
          <div className="mb-4 text-[12px] font-semibold uppercase tracking-wider text-oz-muted">
            Work Order Information
          </div>
          <div className="grid grid-cols-3 gap-4">
            {infoPairs.map(([label, value, mono]) => (
              <div key={label}>
                <div className="mb-1 text-[11px] font-semibold uppercase tracking-wider text-oz-sub">
                  {label}
                </div>
                <div
                  className={`text-[15px] font-semibold text-oz-text ${mono ? "font-mono" : ""}`}
                >
                  {value}
                </div>
              </div>
            ))}
          </div>
        </Card>

        <Card>
          <div className="mb-4 text-[12px] font-semibold uppercase tracking-wider text-oz-muted">
            Batch Location & Movement
          </div>
          <div className="space-y-0">
            {locationPairs.map(([label, value]) => (
              <div
                key={label}
                className="flex items-center justify-between border-b border-oz-border/50 py-2 text-[13px] last:border-b-0"
              >
                <span className="text-oz-sub">{label}</span>
                <span className="max-w-[240px] text-right font-mono text-[13px] font-semibold text-oz-text">
                  {value}
                </span>
              </div>
            ))}
          </div>
          <div className="mt-4 flex items-center justify-between">
            <span className="text-[13px] text-oz-sub">Status</span>
            <StatusBadge status={w.status} />
          </div>
          <div className="mt-2 flex items-center justify-between">
            <span className="text-[13px] text-oz-sub">Total Delay</span>
            <span
              className="font-mono text-[14px] font-bold"
              style={{ color: w.delay > 0 ? "#FF4D4F" : "#24C78B" }}
            >
              {w.delay > 0 ? `+${w.delay}h` : "On Time"}
            </span>
          </div>
          {canEscalate && (
            <button className="mt-4 w-full rounded-xl border border-oz-red/40 bg-oz-red/15 px-4 py-2.5 text-[14px] font-semibold text-oz-red transition-all hover:bg-oz-red/25">
              🔺 Escalate This Order
            </button>
          )}
        </Card>
      </div>

      {w.timeline.length > 0 ? (
        <Card>
          <div className="mb-4 text-[12px] font-semibold uppercase tracking-wider text-oz-muted">
            Operation Timeline — Planned vs Actual
          </div>
          <div className="overflow-x-auto">
            <table className="w-full border-collapse">
              <thead>
                <tr>
                  {[
                    "Step",
                    "Plan Start",
                    "Plan End",
                    "Actual Start",
                    "Actual End",
                    "Delay",
                    "Machine",
                    "Worker",
                    "Status",
                    "Reason",
                  ].map((h) => (
                    <th
                      key={h}
                      className="whitespace-nowrap border-b border-oz-border bg-oz-surface/50 px-4 py-3 text-left text-[12px] font-semibold uppercase tracking-wider text-oz-muted"
                    >
                      {h}
                    </th>
                  ))}
                </tr>
              </thead>
              <tbody>
                {w.timeline.map((t, i) => (
                  <tr
                    key={i}
                    className="border-b border-oz-border/50 transition-colors last:border-b-0 hover:bg-white/3"
                  >
                    <td className="px-4 py-3 text-[14px] font-semibold text-oz-text">
                      {t.step}
                    </td>
                    <td className="px-4 py-3 font-mono text-[14px] text-oz-sub">
                      {t.planStart}
                    </td>
                    <td className="px-4 py-3 font-mono text-[14px] text-oz-sub">
                      {t.planEnd}
                    </td>
                    <td className="px-4 py-3 font-mono text-[14px] text-oz-text">
                      {t.actualStart || "—"}
                    </td>
                    <td className="px-4 py-3 font-mono text-[14px] text-oz-text">
                      {t.actualEnd || "—"}
                    </td>
                    <td className="px-4 py-3 font-mono text-[14px] font-bold">
                      <span
                        style={{
                          color: t.delay > 0 ? "#FF4D4F" : "#24C78B",
                        }}
                      >
                        {t.delay > 0 ? `+${t.delay}min` : "—"}
                      </span>
                    </td>
                    <td className="px-4 py-3 text-[14px] text-oz-sub">
                      {t.machine}
                    </td>
                    <td className="px-4 py-3 text-[14px] text-oz-sub">
                      {t.worker}
                    </td>
                    <td className="px-4 py-3">
                      <StatusBadge status={t.status} />
                    </td>
                    <td className="max-w-[200px] px-4 py-3 text-[13px] text-oz-orange">
                      {t.reason || "—"}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </Card>
      ) : (
        <Card>
          <div className="py-14 text-center text-[14px] italic text-oz-sub">
            No operation timeline data available for this work order.
          </div>
        </Card>
      )}
    </div>
  );
}
