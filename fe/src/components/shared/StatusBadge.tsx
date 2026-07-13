import { STATUS_COLORS } from "@/types/work-order";

interface StatusBadgeProps {
  status: string;
  className?: string;
}

export function StatusBadge({ status, className = "" }: StatusBadgeProps) {
  const color = STATUS_COLORS[status] || "#5A6478";

  return (
    <span
      className={`inline-flex items-center rounded-full px-2.5 py-0.5 text-[12px] font-semibold whitespace-nowrap border ${className}`}
      style={{
        background: `${color}18`,
        color: color,
        borderColor: `${color}30`,
      }}
    >
      {status}
    </span>
  );
}
