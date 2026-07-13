package com.production.manager.application.dto.response;

import com.production.manager.domain.model.Priority;
import com.production.manager.domain.model.WorkOrderStatus;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

public record WorkOrderResponse(
        UUID id,
        String orderNumber,
        String productName,
        String description,
        BigDecimal quantity,
        String unitOfMeasure,
        WorkOrderStatus status,
        Priority priority,
        LocalDateTime plannedStartDate,
        LocalDateTime plannedEndDate,
        LocalDateTime actualStartDate,
        LocalDateTime actualEndDate,
        UUID departmentId,
        String departmentName,
        UUID stationId,
        String stationName,
        UUID supervisorId,
        String supervisorName,
        UUID materialId,
        BigDecimal requiredMaterialQuantity,
        BigDecimal allocatedMaterialQuantity,
        String sapOrderReference,
        Long version,
        List<OperationResponse> operations,
        LocalDateTime createdAt,
        LocalDateTime updatedAt
) {}
