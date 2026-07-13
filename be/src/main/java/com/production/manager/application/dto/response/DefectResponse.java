package com.production.manager.application.dto.response;

import com.production.manager.domain.model.DefectSeverity;

import java.math.BigDecimal;
import java.util.UUID;

public record DefectResponse(
        UUID id,
        UUID qualityInspectionId,
        String defectType,
        String description,
        BigDecimal quantity,
        DefectSeverity severity,
        String correctiveAction,
        UUID reportedById
) {}
