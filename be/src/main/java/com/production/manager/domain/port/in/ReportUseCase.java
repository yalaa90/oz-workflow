package com.production.manager.domain.port.in;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

public interface ReportUseCase {

    WorkerProductivityReport getWorkerProductivityReport(LocalDate from, LocalDate to);

    BottleneckReport getBottleneckReport(LocalDate from, LocalDate to);

    PlanVsActualReport getPlanVsActualReport(LocalDate from, LocalDate to);

    byte[] exportToPdf(String reportType, LocalDate from, LocalDate to);

    byte[] exportToExcel(String reportType, LocalDate from, LocalDate to);

    record WorkerProductivityReport(
            LocalDate fromDate,
            LocalDate toDate,
            List<WorkerProductivityEntry> entries
    ) {}

    record WorkerProductivityEntry(
            UUID workerId,
            String workerName,
            int totalOperationsCompleted,
            int totalQuantityProduced,
            double averageCycleTimeMinutes,
            double efficiencyPercentage
    ) {}

    record BottleneckReport(
            LocalDate fromDate,
            LocalDate toDate,
            List<BottleneckEntry> entries
    ) {}

    record BottleneckEntry(
            UUID machineId,
            String machineName,
            long totalDowntimeMinutes,
            int downtimeOccurrences,
            String primaryReason
    ) {}

    record PlanVsActualReport(
            LocalDate fromDate,
            LocalDate toDate,
            List<PlanVsActualEntry> entries
    ) {}

    record PlanVsActualEntry(
            UUID workOrderId,
            String orderNumber,
            int plannedQuantity,
            int actualQuantity,
            double variancePercentage,
            int delayDays
    ) {}
}
