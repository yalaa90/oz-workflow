import { useQuery } from "@tanstack/react-query";
import { api } from "@/lib/api";
import type { Page, WorkOrderListResponse } from "@/types/api";

interface UseWorkOrdersParams {
  page: number;
  size: number;
  status?: string;
}

export function useWorkOrders({ page, size, status }: UseWorkOrdersParams) {
  return useQuery({
    queryKey: ["workOrders", page, size, status],
    queryFn: async () => {
      const params: Record<string, string | number> = { page, size };
      if (status) params.status = status;
      const { data } = await api.get<Page<WorkOrderListResponse>>(
        "/work-orders",
        { params },
      );
      return data;
    },
    staleTime: 30_000,
  });
}
