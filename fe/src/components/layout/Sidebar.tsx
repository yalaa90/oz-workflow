import { useAuthStore } from "@/stores/authStore";
import { ROLES, PAGE_META } from "@/types/role";

const NAV_ICONS: Record<string, string> = {
  dashboard: "📊",
  workflow: "🔀",
  workorders: "📋",
  wodetail: "📑",
  material: "📦",
  quality: "🔍",
  analytics: "📈",
  reports: "📄",
  audit: "📝",
  sap: "🔗",
  settings: "⚙️",
  permissions: "🔐",
  station: "🏭",
  worker: "👷",
};

export function Sidebar() {
  const { currentRole, currentPage, setPage, logout } = useAuthStore();

  if (!currentRole) return null;

  const role = ROLES[currentRole];

  return (
    <div className="flex h-screen w-[240px] flex-shrink-0 flex-col border-r border-oz-border bg-oz-surface">
      <div className="border-b border-oz-border p-4">
        <div className="mb-3 flex items-center gap-3">
          <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-oz-accent to-oz-green text-[13px] font-black text-oz-bg">
            OZ
          </div>
          <div>
            <div className="text-[16px] font-bold tracking-tight text-oz-text">
              OZ-Flow
            </div>
            <div className="text-[10px] uppercase tracking-widest text-oz-sub">
              Workflow Intelligence
            </div>
          </div>
        </div>
        <div className="mb-2 rounded-lg border border-amber-500/20 bg-amber-500/8 p-2 px-3">
          <div className="text-[11px] font-bold text-oz-amber">
            Geyoushi Motors
          </div>
          <div className="text-[10px] text-oz-sub">Machinery Factory</div>
        </div>
        <div
          className="rounded-lg p-2 px-3 text-[11px] font-bold"
          style={{
            background: `${role.color}12`,
            border: `1px solid ${role.color}30`,
            color: role.color,
          }}
        >
          {role.icon} {role.badge}
        </div>
      </div>

      <nav className="flex-1 overflow-y-auto px-3 py-3">
        {role.pages.map((page) => {
          const isActive = currentPage === page;
          return (
            <button
              key={page}
              onClick={() => setPage(page)}
              className={`mb-0.5 flex w-full items-center gap-3 whitespace-nowrap rounded-lg px-3 py-2.5 text-[14px] transition-all ${
                isActive
                  ? "font-semibold"
                  : "text-oz-muted hover:bg-white/5 hover:text-oz-text"
              }`}
              style={
                isActive
                  ? {
                      background: `${role.color}15`,
                      color: role.color,
                    }
                  : undefined
              }
            >
              <span className="w-5 flex-shrink-0 text-center text-[14px]">
                {NAV_ICONS[page] || "·"}
              </span>
              {PAGE_META[page] || page}
            </button>
          );
        })}
      </nav>

      <div className="border-t border-oz-border p-3">
        <button
          onClick={logout}
          className="mb-2 w-full rounded-lg border border-oz-border bg-white/5 px-3 py-2 text-[13px] font-semibold text-oz-muted transition-all hover:bg-white/8 hover:text-oz-text"
        >
          ↩ Switch Role
        </button>
        <div className="text-center text-[10px] text-oz-sub">
          v3.0 · © 2026 Geyoushi Motors
        </div>
      </div>
    </div>
  );
}
