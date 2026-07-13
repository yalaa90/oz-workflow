import { useAuthStore } from "@/stores/authStore";
import { ROLES, type RoleKey } from "@/types/role";
import {
  Shield,
  TrendingUp,
  ClipboardList,
  Wrench,
  Users,
  ShieldCheck,
  User,
  Factory,
  type LucideIcon,
} from "lucide-react";

const ROLE_ICONS: Record<RoleKey, LucideIcon> = {
  system_admin: Shield,
  top_management: TrendingUp,
  production_manager: ClipboardList,
  production_engineer: Wrench,
  station_supervisor: Users,
  quality_supervisor: ShieldCheck,
  worker: User,
};

export function LoginPage() {
  const { login } = useAuthStore();

  const roles = Object.entries(ROLES) as [RoleKey, (typeof ROLES)[RoleKey]][];

  return (
    <main className="flex min-h-screen flex-col items-center justify-center">
      <div className="mx-auto w-full max-w-7xl px-6 py-16 sm:px-8 lg:px-12">
        <section className="mb-10 flex flex-col items-center text-center">
          <div className="mb-4 flex h-16 w-16 items-center justify-center rounded-2xl bg-gradient-to-br from-oz-accent to-oz-green text-[26px] font-black text-oz-bg">
            OZ
          </div>

          <h1 className="mb-2 text-5xl font-bold tracking-tight text-oz-text">
            OZ-Flow
          </h1>

          <p className="mb-10 text-xs uppercase tracking-[4px] text-oz-sub">
            Production Workflow Intelligence
          </p>

          <div
            className="mb-8 flex items-center gap-3 rounded-xl border border-oz-border bg-oz-card/60 px-5 py-3"
            role="status"
            aria-label="Factory information"
          >
            <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-oz-amber/15 text-oz-amber">
              <Factory className="h-4 w-4" />
            </div>
            <div className="text-left">
              <span className="text-sm font-semibold text-oz-amber">
                Geyoushi Motors
              </span>
              <span className="text-sm text-oz-muted">
                {" \u2014 Machinery Factory \u00B7 Metal Parts Supply for Bus Assembly"}
              </span>
            </div>
          </div>

          <h2 className="text-lg font-medium text-oz-muted">
            Select your role to access the platform
          </h2>
        </section>

        <section aria-label="Role selection">
          <div className="grid grid-cols-1 gap-6 sm:grid-cols-2 xl:grid-cols-4">
            {roles.map(([key, role]) => {
              const Icon = ROLE_ICONS[key];
              return (
                <button
                  key={key}
                  onClick={() => login(key)}
                  className="role-card group rounded-2xl border-2 border-oz-border bg-oz-card p-5 text-left transition-all duration-200 hover:-translate-y-0.5 hover:shadow-lg focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-oz-accent focus-visible:ring-offset-2 focus-visible:ring-offset-oz-bg"
                  style={
                    {
                      "--role-color": role.color,
                    } as React.CSSProperties
                  }
                  aria-label={`Login as ${role.label}`}
                >
                  <div
                    className="mb-3 flex h-12 w-12 items-center justify-center rounded-xl"
                    style={{
                      backgroundColor: `${role.color}20`,
                      color: role.color,
                    }}
                  >
                    {Icon && <Icon className="h-5 w-5" strokeWidth={2} />}
                  </div>

                  <div className="mb-1 text-[22px] font-semibold leading-tight text-oz-text">
                    {role.label}
                  </div>

                  <div className="text-sm text-oz-muted">
                    {role.pages.length} Pages
                    <span className="mx-1.5 opacity-40">·</span>
                    {role.actions.length} Features
                  </div>
                </button>
              );
            })}
          </div>
        </section>
      </div>
    </main>
  );
}
