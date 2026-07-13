package com.production.manager.application.dto.response;

import com.production.manager.domain.model.IssuePriority;
import com.production.manager.domain.model.IssueStatus;
import com.production.manager.domain.model.IssueType;

import java.time.LocalDateTime;
import java.util.UUID;

public record IssueResponse(
        UUID id,
        UUID workerId,
        String workerName,
        UUID operationId,
        String operationName,
        UUID workOrderId,
        UUID machineId,
        String machineName,
        IssueType type,
        IssuePriority priority,
        IssueStatus status,
        String title,
        String description,
        String resolution,
        LocalDateTime reportedAt,
        LocalDateTime resolvedAt,
        UUID assignedToId,
        String assignedToName,
        LocalDateTime createdAt
) {}
