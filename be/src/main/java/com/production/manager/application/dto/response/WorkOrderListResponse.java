package com.production.manager.application.dto.response;

import com.production.manager.domain.model.Priority;
import com.production.manager.domain.model.WorkOrderStatus;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

public record WorkOrderListResponse(
        UUID id,
        String orderNumber,
        String productName,
        WorkOrderStatus status,
        Priority priority,
        LocalDateTime plannedStartDate,
        LocalDateTime plannedEndDate,
        BigDecimal quantity
) {}
