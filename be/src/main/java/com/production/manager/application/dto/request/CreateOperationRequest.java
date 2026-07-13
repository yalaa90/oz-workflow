package com.production.manager.application.dto.request;

import com.production.manager.domain.model.OperationType;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;

import java.math.BigDecimal;
import java.util.UUID;

public record CreateOperationRequest(
        @NotNull UUID workOrderId,
        @NotBlank String name,
        String description,
        @NotNull @Positive Integer sequenceNumber,
        @NotNull OperationType operationType,
        @NotNull @Positive Integer plannedDurationMinutes,
        UUID machineId,
        UUID workerId,
        @NotNull @Positive BigDecimal quantity
) {}
