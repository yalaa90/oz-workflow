package com.production.manager.application.dto.response;

import com.production.manager.domain.model.OperationStatus;
import com.production.manager.domain.model.OperationType;

import java.math.BigDecimal;
import java.util.UUID;

public record OperationResponse(
        UUID id,
        UUID workOrderId,
        String name,
        String description,
        Integer sequenceNumber,
        OperationType operationType,
        Integer plannedDurationMinutes,
        Integer actualDurationMinutes,
        OperationStatus status,
        UUID machineId,
        String machineName,
        UUID workerId,
        String workerName,
        BigDecimal quantity,
        BigDecimal defectQuantity,
        boolean isBottleneck
) {}
