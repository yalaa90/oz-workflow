package com.production.manager.application.dto.request;

import com.production.manager.domain.model.OperationType;

import java.math.BigDecimal;
import java.util.UUID;

public record UpdateOperationRequest(
        String name,
        String description,
        Integer sequenceNumber,
        OperationType operationType,
        Integer plannedDurationMinutes,
        UUID machineId,
        UUID workerId,
        BigDecimal quantity
) {}
