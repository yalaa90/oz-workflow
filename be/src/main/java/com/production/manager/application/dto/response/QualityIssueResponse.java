package com.production.manager.application.dto.response;

import com.production.manager.domain.model.DefectSeverity;
import com.production.manager.domain.model.IssueStatus;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

public record QualityIssueResponse(
        UUID id,
        UUID workerId,
        String workerName,
        UUID operationId,
        String operationName,
        UUID workOrderId,
        UUID machineId,
        String machineName,
        String defectType,
        String description,
        BigDecimal quantityAffected,
        DefectSeverity severity,
        IssueStatus status,
        String correctiveAction,
        LocalDateTime reportedAt,
        LocalDateTime resolvedAt,
        LocalDateTime createdAt
) {}
