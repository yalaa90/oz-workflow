import { useQuery } from "@tanstack/react-query";
import { api } from "@/lib/api";
import type { WorkOrderResponse } from "@/types/api";

export function useWorkOrderDetail(id: string | null) {
  return useQuery({
    queryKey: ["workOrder", id],
    queryFn: async () => {
      const { data } = await api.get<WorkOrderResponse>(`/work-orders/${id}`);
      return data;
    },
    enabled: !!id,
    staleTime: 30_000,
  });
}
