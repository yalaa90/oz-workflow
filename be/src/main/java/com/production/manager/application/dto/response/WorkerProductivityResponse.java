package com.production.manager.application.dto.response;

import java.math.BigDecimal;
import java.util.UUID;

public record WorkerProductivityResponse(
        UUID workerId,
        String workerName,
        int tasksCompleted,
        BigDecimal totalQuantity,
        BigDecimal averageCycleTime,
        BigDecimal efficiency
) {}
