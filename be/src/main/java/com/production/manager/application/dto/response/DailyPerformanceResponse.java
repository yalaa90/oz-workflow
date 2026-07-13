package com.production.manager.application.dto.response;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

public record DailyPerformanceResponse(
        UUID workerId,
        String workerName,
        LocalDate date,
        int operationsStarted,
        int operationsCompleted,
        int operationsPaused,
        BigDecimal totalQuantityProduced,
        BigDecimal totalQuantityScrapped,
        BigDecimal efficiency,
        long totalActiveMinutes,
        long totalIdleMinutes,
        int issuesReported
) {}
