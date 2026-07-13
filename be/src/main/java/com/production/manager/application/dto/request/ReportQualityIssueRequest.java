package com.production.manager.application.dto.request;

import com.production.manager.domain.model.DefectSeverity;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.math.BigDecimal;
import java.util.UUID;

public record ReportQualityIssueRequest(
        @NotNull UUID workerId,
        @NotNull UUID operationId,
        @NotBlank String defectType,
        String description,
        BigDecimal quantityAffected,
        @NotNull DefectSeverity severity,
        UUID machineId
) {}
