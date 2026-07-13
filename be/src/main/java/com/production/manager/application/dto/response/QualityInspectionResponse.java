package com.production.manager.application.dto.response;

import com.production.manager.domain.model.QualityResult;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

public record QualityInspectionResponse(
        UUID id,
        UUID workOrderId,
        UUID operationId,
        UUID inspectorId,
        LocalDateTime inspectionDate,
        QualityResult result,
        BigDecimal totalInspected,
        BigDecimal totalAccepted,
        BigDecimal totalRejected,
        String comments
) {}
