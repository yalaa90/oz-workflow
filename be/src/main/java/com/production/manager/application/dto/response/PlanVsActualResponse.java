package com.production.manager.application.dto.response;

import java.math.BigDecimal;
import java.time.LocalDate;

public record PlanVsActualResponse(
        LocalDate date,
        BigDecimal plannedQuantity,
        BigDecimal actualQuantity,
        BigDecimal variance,
        BigDecimal variancePercentage
) {}
