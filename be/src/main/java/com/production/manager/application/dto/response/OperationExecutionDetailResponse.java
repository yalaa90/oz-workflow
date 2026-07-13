package com.production.manager.application.dto.response;

import com.production.manager.domain.model.OperationExecutionStatus;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

public record OperationExecutionDetailResponse(
        UUID id,
        UUID operationId,
        UUID workerId,
        String workerName,
        UUID machineId,
        String machineName,
        LocalDateTime startTime,
        LocalDateTime endTime,
        BigDecimal quantityProduced,
        BigDecimal quantityScrapped,
        OperationExecutionStatus status,
        String notes,
        Long durationMinutes
) {}
