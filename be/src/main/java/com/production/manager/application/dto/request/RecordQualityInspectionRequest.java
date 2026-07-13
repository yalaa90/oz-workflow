package com.production.manager.application.dto.request;

import com.production.manager.domain.model.QualityResult;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.PositiveOrZero;

import java.math.BigDecimal;
import java.util.UUID;

public record RecordQualityInspectionRequest(
        @NotNull UUID workOrderId,
        UUID operationId,
        @NotNull UUID inspectorId,
        @NotNull QualityResult result,
        @NotNull @PositiveOrZero BigDecimal totalInspected,
        @NotNull @PositiveOrZero BigDecimal totalAccepted,
        @NotNull @PositiveOrZero BigDecimal totalRejected,
        String comments
) {}
