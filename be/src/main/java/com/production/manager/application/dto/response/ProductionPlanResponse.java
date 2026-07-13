package com.production.manager.application.dto.response;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

public record ProductionPlanResponse(
        UUID id,
        UUID workOrderId,
        LocalDate plannedDate,
        BigDecimal plannedQuantity,
        UUID shiftId,
        UUID stationId,
        BigDecimal actualQuantity,
        BigDecimal variance,
        String notes
) {}
