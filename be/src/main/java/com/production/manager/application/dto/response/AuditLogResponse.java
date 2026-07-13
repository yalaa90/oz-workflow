package com.production.manager.application.dto.response;

import com.production.manager.domain.model.AuditAction;

import java.time.LocalDateTime;
import java.util.UUID;

public record AuditLogResponse(
        UUID id,
        String entityName,
        UUID entityId,
        AuditAction action,
        String oldValues,
        String newValues,
        String performedBy,
        LocalDateTime performedAt,
        String ipAddress
) {}
