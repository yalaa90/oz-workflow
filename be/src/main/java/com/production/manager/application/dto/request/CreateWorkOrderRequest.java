package com.production.manager.application.dto.request;

import com.production.manager.domain.model.Priority;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.Size;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

public record CreateWorkOrderRequest(
        @NotBlank @Size(max = 255) String productName,
        @Size(max = 1000) String description,
        @NotNull @Positive BigDecimal quantity,
        @NotBlank @Size(max = 50) String unitOfMeasure,
        @NotNull Priority priority,
        @NotNull LocalDateTime plannedStartDate,
        @NotNull LocalDateTime plannedEndDate,
        @NotNull UUID departmentId,
        UUID stationId,
        UUID supervisorId,
        UUID materialId,
        BigDecimal requiredMaterialQuantity,
        @Size(max = 100) String sapOrderReference
) {}
