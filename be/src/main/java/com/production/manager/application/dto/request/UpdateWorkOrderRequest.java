package com.production.manager.application.dto.request;

import com.production.manager.domain.model.Priority;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

public record UpdateWorkOrderRequest(
        String productName,
        String description,
        BigDecimal quantity,
        String unitOfMeasure,
        Priority priority,
        LocalDateTime plannedStartDate,
        LocalDateTime plannedEndDate,
        UUID departmentId,
        UUID stationId,
        UUID supervisorId,
        UUID materialId,
        BigDecimal requiredMaterialQuantity,
        String sapOrderReference
) {}
