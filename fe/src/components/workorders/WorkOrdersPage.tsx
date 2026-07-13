import { useMemo, useState } from "react";
import {
  useReactTable,
  getCoreRowModel,
  getSortedRowModel,
  getFilteredRowModel,
  flexRender,
  createColumnHelper,
  type SortingState,
  type ColumnFiltersState,
} from "@tanstack/react-table";
import { useAuthStore } from "@/stores/authStore";
import { useWorkOrders } from "@/hooks/useWorkOrders";
import { adaptWorkOrderList } from "@/lib/adapters";
import { MOCK_WORK_ORDERS } from "@/data/work-orders";
import type { WorkOrder } from "@/types/work-order";
import { STATUS_COLORS } from "@/types/work-order";
import { PageHeader } from "@/components/shared/PageHeader";
import { ProgressBar } from "@/components/shared/ProgressBar";
import { StatusBadge } from "@/components/shared/StatusBadge";
import { Card } from "@/components/shared/Card";
import { Search, FileDown, ChevronUp, ChevronDown } from "lucide-react";

const columnHelper = createColumnHelper<WorkOrder>();

const STATUS_OPTIONS = [
  "In Progress",
  "Delayed",
  "On Hold",
  "Waiting Quality",
  "Rework Required",
  "Completed",
  "Approved",
  "Waiting Material",
] as const;

export function WorkOrdersPage() {
  const { selectWorkOrder } = useAuthStore();
  const [search, setSearch] = useState("");
  const [statusFilter, setStatusFilter] = useState("");
  const [sorting, setSorting] = useState<SortingState>([]);
  const [columnFilters, setColumnFilters] = useState<ColumnFiltersState>([]);
  const [page, setPage] = useState(0);
  const pageSize = 20;

  const backendStatusMap: Record<string, string> = {
    "In Progress": "IN_PROGRESS",
    Delayed: "ON_HOLD",
    "On Hold": "ON_HOLD",
    "Waiting Quality": "IN_PROGRESS",
    "Rework Required": "ON_HOLD",
    Completed: "COMPLETED",
    Approved: "COMPLETED",
    "Waiting Material": "PLANNED",
  };

  const { data, isLoading, isError } = useWorkOrders({
    page,
    size: pageSize,
    status: statusFilter ? backendStatusMap[statusFilter] : undefined,
  });

  const apiData = useMemo(() => {
    if (!data?.content) return null;
    return data.content.map((item) => adaptWorkOrderList(item));
  }, [data]);

  const tableData = useMemo(() => {
    if (apiData && apiData.length > 0) return apiData;
    return MOCK_WORK_ORDERS;
  }, [apiData]);

  const filteredData = useMemo(() => {
    let result = tableData;
    if (statusFilter) {
      result = result.filter((w) => w.status === statusFilter);
    }
    if (search) {
      const q = search.toLowerCase();
      result = result.filter(
        (w) =>
          w.id.toLowerCase().includes(q) ||
          w.part.toLowerCase().includes(q) ||
          w.batch.toLowerCase().includes(q) ||
          w.project.toLowerCase().includes(q) ||
          w.station.toLowerCase().includes(q) ||
          w.pallet.toLowerCase().includes(q) ||
          w.shelf.toLowerCase().includes(q),
      );
    }
    return result;
  }, [search, statusFilter, tableData]);

  const columns = useMemo(
    () => [
      columnHelper.accessor("id", {
        header: "Work Order",
        cell: (info) => (
          <span className="font-mono text-[14px] font-bold text-oz-accent">
            {info.getValue()}
          </span>
        ),
        size: 150,
      }),
      columnHelper.accessor("part", {
        header: "Part",
        cell: (info) => (
          <span className="font-medium text-oz-text">{info.getValue()}</span>
        ),
        size: 200,
      }),
      columnHelper.accessor("project", {
        header: "Project",
        size: 170,
      }),
      columnHelper.accessor("station", {
        header: "Station",
        cell: (info) => (
          <span className="text-oz-text">{info.getValue()}</span>
        ),
        size: 130,
      }),
      columnHelper.accessor("pallet", {
        header: "Pallet",
        cell: (info) => (
          <span className="font-mono text-[13px] text-oz-amber">{info.getValue()}</span>
        ),
        size: 140,
      }),
      columnHelper.accessor("shelf", {
        header: "Shelf / Rack",
        cell: (info) => (
          <span className="font-mono text-[13px] text-oz-sub">{info.getValue()}</span>
        ),
        size: 140,
      }),
      columnHelper.accessor("prevSt", {
        header: "Prev Station",
        cell: (info) => (
          <span className="text-oz-sub">{info.getValue()}</span>
        ),
        size: 120,
      }),
      columnHelper.accessor("nextSt", {
        header: "Next Station",
        cell: (info) => (
          <span className="text-oz-sub">{info.getValue()}</span>
        ),
        size: 120,
      }),
      columnHelper.accessor("progress", {
        header: "Progress",
        cell: (info) => {
          const row = info.row.original;
          return (
            <ProgressBar
              value={info.getValue()}
              color={STATUS_COLORS[row.status] || "#00A3FF"}
            />
          );
        },
        size: 150,
      }),
      columnHelper.accessor("status", {
        header: "Status",
        cell: (info) => <StatusBadge status={info.getValue()} />,
        size: 150,
      }),
      columnHelper.accessor("priority", {
        header: "Priority",
        cell: (info) => {
          const val = info.getValue();
          const color =
            val === "High" ? "#FF4D4F" : val === "Medium" ? "#F4A621" : "#5A6478";
          return (
            <span className="text-[13px] font-bold" style={{ color }}>
              {val}
            </span>
          );
        },
        size: 90,
      }),
      columnHelper.accessor("delay", {
        header: "Delay",
        cell: (info) => {
          const val = info.getValue();
          return (
            <span
              className="font-mono text-[13px] font-bold"
              style={{ color: val > 0 ? "#FF4D4F" : "#5A6478" }}
            >
              {val > 0 ? `+${val}h` : "—"}
            </span>
          );
        },
        size: 80,
      }),
    ],
    [],
  );

  const table = useReactTable({
    data: filteredData,
    columns,
    state: { sorting, columnFilters },
    onSortingChange: setSorting,
    onColumnFiltersChange: setColumnFilters,
    getCoreRowModel: getCoreRowModel(),
    getSortedRowModel: getSortedRowModel(),
    getFilteredRowModel: getFilteredRowModel(),
  });

  if (isError && !MOCK_WORK_ORDERS.length) {
    return (
      <div className="mt-16 text-center text-oz-muted">
        Failed to load work orders. Make sure the backend is running on port 8080.
      </div>
    );
  }

  return (
    <div>
      <PageHeader
        title="Work Orders"
        subtitle="Live tracking — batch location, pallet, shelf, station position, movement status"
        actions={
          <button className="flex items-center gap-2 rounded-xl border border-oz-border bg-oz-surface px-4 py-2.5 text-[13px] font-semibold text-oz-muted transition-all hover:bg-white/5 hover:text-oz-text">
            <FileDown size={14} />
            Export
          </button>
        }
      />

      <div className="mb-6 flex flex-wrap items-center gap-3">
        <div className="relative">
          <Search
            size={16}
            className="absolute top-1/2 left-3 -translate-y-1/2 text-oz-sub"
          />
          <input
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            placeholder="Search WO, part, pallet..."
            className="h-11 w-[280px] rounded-xl border border-oz-border bg-oz-surface pl-10 pr-4 text-[14px] text-oz-text outline-none placeholder:text-oz-sub focus:border-oz-accent/50"
          />
        </div>
        <select
          value={statusFilter}
          onChange={(e) => {
            setStatusFilter(e.target.value);
            setPage(0);
          }}
          className="h-11 w-[200px] rounded-xl border border-oz-border bg-oz-surface px-4 text-[14px] text-oz-text outline-none focus:border-oz-accent/50"
        >
          <option value="">All Statuses</option>
          {STATUS_OPTIONS.map((s) => (
            <option key={s} value={s}>
              {s}
            </option>
          ))}
        </select>
      </div>

      <Card padding={false} className="overflow-hidden">
        {isLoading ? (
          <div className="flex items-center justify-center py-20">
            <span className="text-[14px] text-oz-sub">Loading work orders...</span>
          </div>
        ) : (
          <div className="overflow-x-auto">
            <table className="w-full border-collapse">
              <thead>
                {table.getHeaderGroups().map((hg) => (
                  <tr key={hg.id}>
                    {hg.headers.map((header) => {
                      const isSorted = header.column.getIsSorted();
                      return (
                        <th
                          key={header.id}
                          onClick={header.column.getToggleSortingHandler()}
                          className="cursor-pointer whitespace-nowrap border-b border-oz-border bg-oz-surface/50 px-4 py-3 text-left text-[12px] font-semibold uppercase tracking-wider text-oz-muted select-none transition-colors hover:text-oz-text"
                          style={{ width: header.column.getSize() }}
                        >
                          <div className="flex items-center gap-1.5">
                            {flexRender(
                              header.column.columnDef.header,
                              header.getContext(),
                            )}
                            {isSorted === "asc" ? (
                              <ChevronUp size={14} className="text-oz-accent" />
                            ) : isSorted === "desc" ? (
                              <ChevronDown size={14} className="text-oz-accent" />
                            ) : null}
                          </div>
                        </th>
                      );
                    })}
                  </tr>
                ))}
              </thead>
              <tbody>
                {table.getRowModel().rows.map((row) => (
                  <tr
                    key={row.id}
                    onClick={() => selectWorkOrder(row.original.id)}
                    className="cursor-pointer border-b border-oz-border/50 transition-colors last:border-b-0 hover:bg-white/3"
                  >
                    {row.getVisibleCells().map((cell) => (
                      <td
                        key={cell.id}
                        className="px-4 py-3 text-[14px] text-oz-sub"
                      >
                        {flexRender(
                          cell.column.columnDef.cell,
                          cell.getContext(),
                        )}
                      </td>
                    ))}
                  </tr>
                ))}
                {table.getRowModel().rows.length === 0 && (
                  <tr>
                    <td
                      colSpan={columns.length}
                      className="px-4 py-16 text-center text-[14px] text-oz-sub"
                    >
                      No work orders found matching your criteria.
                    </td>
                  </tr>
                )}
              </tbody>
            </table>
          </div>
        )}

        <div className="flex items-center justify-between border-t border-oz-border px-6 py-3">
          <span className="text-[13px] text-oz-sub">
            {filteredData.length} work orders
          </span>
          <div className="flex items-center gap-2">
            <button
              onClick={() => setPage((p) => Math.max(0, p - 1))}
              disabled={page === 0}
              className="rounded-lg border border-oz-border bg-oz-surface px-3 py-1.5 text-[13px] text-oz-muted transition-all hover:bg-white/5 hover:text-oz-text disabled:opacity-30"
            >
              ◀ Prev
            </button>
            <span className="px-3 font-mono text-[13px] text-oz-sub">
              {page + 1} / {data?.totalPages ?? 1}
            </span>
            <button
              onClick={() =>
                setPage((p) => Math.min((data?.totalPages ?? 1) - 1, p + 1))
              }
              disabled={page >= (data?.totalPages ?? 1) - 1}
              className="rounded-lg border border-oz-border bg-oz-surface px-3 py-1.5 text-[13px] text-oz-muted transition-all hover:bg-white/5 hover:text-oz-text disabled:opacity-30"
            >
              Next ▶
            </button>
          </div>
        </div>
      </Card>
    </div>
  );
}
