package com.production.manager.application.dto.response;

import java.math.BigDecimal;

public record DashboardKPIResponse(
        long totalWorkOrders,
        long inProgressWorkOrders,
        long completedWorkOrders,
        BigDecimal averageOEE,
        BigDecimal machineUtilization,
        BigDecimal workerProductivity,
        BigDecimal onTimeCompletionRate,
        BigDecimal defectRate
) {}
