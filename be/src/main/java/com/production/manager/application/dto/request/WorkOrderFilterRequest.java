package com.production.manager.application.dto.request;

import com.production.manager.domain.model.Priority;
import com.production.manager.domain.model.WorkOrderStatus;

import java.time.LocalDateTime;
import java.util.UUID;

public record WorkOrderFilterRequest(
        WorkOrderStatus status,
        Priority priority,
        UUID departmentId,
        UUID supervisorId,
        LocalDateTime dateFrom,
        LocalDateTime dateTo,
        String search
) {}
