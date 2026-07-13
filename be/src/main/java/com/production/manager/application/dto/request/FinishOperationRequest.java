package com.production.manager.application.dto.request;

import jakarta.validation.constraints.NotNull;

import java.math.BigDecimal;

public record FinishOperationRequest(
        @NotNull BigDecimal quantityProduced,
        BigDecimal quantityScrapped,
        String notes
) {}
