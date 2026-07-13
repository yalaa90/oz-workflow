package com.production.manager.application.dto.response;

import com.production.manager.domain.model.WorkerAssignmentStatus;

import java.time.LocalDateTime;
import java.util.UUID;

public record WorkerAssignmentResponse(
        UUID id,
        UUID workerId,
        String workerName,
        UUID workOrderId,
        String workOrderNumber,
        UUID operationId,
        String operationName,
        WorkerAssignmentStatus status,
        LocalDateTime assignedAt,
        LocalDateTime startedAt,
        LocalDateTime completedAt,
        String notes
) {}
