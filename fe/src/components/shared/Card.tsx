import type { ReactNode } from "react";
import { cn } from "@/lib/utils";

interface CardProps {
  children: ReactNode;
  className?: string;
  padding?: boolean;
  style?: React.CSSProperties;
}

export function Card({ children, className, padding = true, style }: CardProps) {
  return (
    <div
      className={cn(
        "rounded-xl border border-oz-border bg-oz-card",
        padding && "p-6",
        className
      )}
      style={style}
    >
      {children}
    </div>
  );
}

export function CardSmall({
  children,
  className,
  style,
}: {
  children: ReactNode;
  className?: string;
  style?: React.CSSProperties;
}) {
  return (
    <div
      className={cn(
        "rounded-xl border border-oz-border bg-oz-surface p-4",
        className
      )}
      style={style}
    >
      {children}
    </div>
  );
}

interface KpiCardProps {
  label: string;
  value: string | number;
  suffix?: string;
  color: string;
  trend?: string;
  trendColor?: string;
}

export function KpiCard({
  label,
  value,
  suffix,
  color,
  trend,
  trendColor,
}: KpiCardProps) {
  return (
    <div className="relative overflow-hidden rounded-xl border border-oz-border bg-oz-card p-5">
      <div
        className="absolute top-0 left-0 h-full w-1"
        style={{ background: color }}
      />
      <div className="pl-3">
        <div className="mb-1 text-[12px] font-medium uppercase tracking-wider text-oz-muted">
          {label}
        </div>
        <div className="font-mono text-[28px] font-bold text-oz-text">
          {value}
          {suffix && <span className="text-[14px]">{suffix}</span>}
        </div>
        {trend && (
          <div className="mt-1 text-[12px]" style={{ color: trendColor || "#5A6478" }}>
            {trend}
          </div>
        )}
      </div>
    </div>
  );
}
