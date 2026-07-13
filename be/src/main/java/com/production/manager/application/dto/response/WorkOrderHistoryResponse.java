package com.production.manager.application.dto.response;

import com.production.manager.domain.model.WorkOrderStatus;

import java.time.LocalDateTime;
import java.util.UUID;

public record WorkOrderHistoryResponse(
        UUID id,
        UUID workOrderId,
        String action,
        WorkOrderStatus previousStatus,
        WorkOrderStatus newStatus,
        UUID changedBy,
        LocalDateTime changedAt,
        String comments
) {}
