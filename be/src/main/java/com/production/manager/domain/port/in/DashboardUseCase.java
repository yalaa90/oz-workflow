package com.production.manager.domain.port.in;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public interface DashboardUseCase {

    DashboardKPI getDashboardKPIs();

    List<BottleneckInfo> getCurrentBottlenecks();

    List<PlanVsActualInfo> getPlanVsActual(LocalDate from, LocalDate to);

    record DashboardKPI(
            long totalActiveWorkOrders,
            long completedWorkOrders,
            long delayedWorkOrders,
            double overallEfficiency,
            double qualityPassRate,
            double machineUtilization,
            long totalDowntimeMinutes
    ) {}

    record BottleneckInfo(
            UUID machineId,
            String machineName,
            long queueLength,
            long downtimeMinutes,
            String reason
    ) {}

    record PlanVsActualInfo(
            LocalDate date,
            int plannedQuantity,
            int actualQuantity,
            double variancePercentage
    ) {}
}
