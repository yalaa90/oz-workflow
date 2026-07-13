package com.production.manager.application.dto.request;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.PositiveOrZero;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

public record CreateProductionPlanRequest(
        @NotNull UUID workOrderId,
        @NotNull LocalDate plannedDate,
        @NotNull @PositiveOrZero BigDecimal plannedQuantity,
        @NotNull UUID shiftId,
        @NotNull UUID stationId,
        String notes
) {}
