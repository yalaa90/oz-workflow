import { useAuthStore } from "@/stores/authStore";
import { ROLES, PAGE_META } from "@/types/role";
import { Bell } from "lucide-react";

export function Topbar() {
  const { currentRole, currentPage } = useAuthStore();

  if (!currentRole) return null;

  const role = ROLES[currentRole];

  return (
    <div className="flex h-[56px] flex-shrink-0 items-center justify-between border-b border-oz-border bg-oz-surface px-6">
      <div className="flex items-center gap-3">
        <span className="text-[13px] font-semibold text-oz-amber">
          Geyoushi Motors — Machinery Factory
        </span>
        <span className="text-oz-border">|</span>
        <span className="text-[13px] text-oz-sub">
          Metal Parts Supply for Bus Assembly
        </span>
        <span className="text-oz-border">›</span>
        <span className="text-[14px] font-semibold text-oz-text">
          {PAGE_META[currentPage] || currentPage}
        </span>
      </div>
      <div className="flex items-center gap-3">
        <div className="rounded-lg bg-white/5 px-3 py-1.5 text-[12px] text-oz-muted">
          Morning Shift · 06 Jun 2026
        </div>
        <div className="relative">
          <button className="rounded-lg bg-white/5 p-2 px-2.5 text-[14px] text-oz-muted transition-all hover:bg-white/8 hover:text-oz-text">
            <Bell size={16} />
            <span className="absolute -top-1 -right-1 flex h-5 min-w-5 items-center justify-center rounded-full bg-oz-red px-1 text-[10px] font-bold text-white">
              4
            </span>
          </button>
        </div>
        <div
          className="rounded-lg px-3 py-1.5 text-[12px] font-bold"
          style={{
            background: `${role.color}18`,
            border: `1px solid ${role.color}30`,
            color: role.color,
          }}
        >
          {role.icon} {role.badge}
        </div>
      </div>
    </div>
  );
}
