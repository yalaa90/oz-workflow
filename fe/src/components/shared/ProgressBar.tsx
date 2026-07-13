interface ProgressBarProps {
  value: number;
  color?: string;
  showLabel?: boolean;
}

export function ProgressBar({
  value,
  color = "#00A3FF",
  showLabel = true,
}: ProgressBarProps) {
  return (
    <div className="flex items-center gap-2">
      <div className="h-2 w-16 overflow-hidden rounded-full bg-white/5">
        <div
          className="animate-progress h-full rounded-full"
          style={{ width: `${value}%`, background: color }}
        />
      </div>
      {showLabel && (
        <span className="font-mono text-[13px] font-medium text-oz-muted">{value}%</span>
      )}
    </div>
  );
}
