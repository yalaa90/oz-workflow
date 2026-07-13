package com.production.manager.application.mapper;

import com.production.manager.application.dto.response.AuditLogResponse;
import com.production.manager.domain.model.AuditAction;
import com.production.manager.domain.model.AuditLog;
import java.time.LocalDateTime;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class AuditLogMapperImpl implements AuditLogMapper {

    @Override
    public AuditLogResponse toResponse(AuditLog auditLog) {
        if ( auditLog == null ) {
            return null;
        }

        UUID id = null;
        String entityName = null;
        UUID entityId = null;
        AuditAction action = null;
        String oldValues = null;
        String newValues = null;
        String performedBy = null;
        LocalDateTime performedAt = null;
        String ipAddress = null;

        id = auditLog.getId();
        entityName = auditLog.getEntityName();
        entityId = auditLog.getEntityId();
        action = auditLog.getAction();
        oldValues = auditLog.getOldValues();
        newValues = auditLog.getNewValues();
        performedBy = auditLog.getPerformedBy();
        performedAt = auditLog.getPerformedAt();
        ipAddress = auditLog.getIpAddress();

        AuditLogResponse auditLogResponse = new AuditLogResponse( id, entityName, entityId, action, oldValues, newValues, performedBy, performedAt, ipAddress );

        return auditLogResponse;
    }
}
