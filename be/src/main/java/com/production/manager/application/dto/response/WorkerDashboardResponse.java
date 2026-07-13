package com.production.manager.application.dto.response;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

public record WorkerDashboardResponse(
        UUID workerId,
        String workerName,
        String currentShift,
        AssignedWorkOrderSummary currentWorkOrder,
        CurrentOperationSummary currentOperation,
        List<AssignedWorkOrderSummary> assignedWorkOrders,
        DailyPerformanceSummary dailyPerformance,
        int openIssues,
        int todayCompletedOperations
) {
    public record AssignedWorkOrderSummary(
            UUID workOrderId,
            String orderNumber,
            String productName,
            String status,
            int totalOperations,
            int completedOperations
    ) {}

    public record CurrentOperationSummary(
            UUID operationId,
            String name,
            String workOrderNumber,
            String machineName,
            Integer plannedDurationMinutes,
            LocalDateTime startedAt,
            String executionStatus
    ) {}

    public record DailyPerformanceSummary(
            int operationsCompleted,
            java.math.BigDecimal totalQuantityProduced,
            java.math.BigDecimal efficiency,
            long totalActiveMinutes
    ) {}
}
