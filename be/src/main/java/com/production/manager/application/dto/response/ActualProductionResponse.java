package com.production.manager.application.dto.response;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

public record ActualProductionResponse(
        UUID id,
        UUID workOrderId,
        UUID operationId,
        LocalDate producedDate,
        UUID shiftId,
        BigDecimal quantityProduced,
        BigDecimal quantityScrapped,
        BigDecimal goodQuantity,
        UUID workerId,
        UUID machineId,
        BigDecimal cycleTimeMinutes
) {}
