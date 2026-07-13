package com.production.manager.application.dto.request;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.PositiveOrZero;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

public record RecordActualProductionRequest(
        @NotNull UUID workOrderId,
        UUID operationId,
        @NotNull LocalDate producedDate,
        @NotNull UUID shiftId,
        @NotNull @PositiveOrZero BigDecimal quantityProduced,
        @PositiveOrZero BigDecimal quantityScrapped,
        @NotNull UUID workerId,
        @NotNull UUID machineId,
        @PositiveOrZero BigDecimal cycleTimeMinutes
) {}
