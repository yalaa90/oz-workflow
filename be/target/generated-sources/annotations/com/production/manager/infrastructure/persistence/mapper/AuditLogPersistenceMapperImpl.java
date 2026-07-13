package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.AuditLog;
import com.production.manager.infrastructure.persistence.entity.AuditLogJpa;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class AuditLogPersistenceMapperImpl implements AuditLogPersistenceMapper {

    @Override
    public AuditLog toDomain(AuditLogJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        AuditLog.AuditLogBuilder auditLog = AuditLog.builder();

        auditLog.entityName( jpa.getEntityName() );
        auditLog.entityId( jpa.getEntityId() );
        auditLog.action( jpa.getAction() );
        auditLog.oldValues( jpa.getOldValues() );
        auditLog.newValues( jpa.getNewValues() );
        auditLog.performedBy( jpa.getPerformedBy() );
        auditLog.performedAt( jpa.getPerformedAt() );
        auditLog.ipAddress( jpa.getIpAddress() );

        return auditLog.build();
    }

    @Override
    public AuditLogJpa toJpa(AuditLog domain) {
        if ( domain == null ) {
            return null;
        }

        AuditLogJpa.AuditLogJpaBuilder auditLogJpa = AuditLogJpa.builder();

        auditLogJpa.entityName( domain.getEntityName() );
        auditLogJpa.entityId( domain.getEntityId() );
        auditLogJpa.action( domain.getAction() );
        auditLogJpa.oldValues( domain.getOldValues() );
        auditLogJpa.newValues( domain.getNewValues() );
        auditLogJpa.performedBy( domain.getPerformedBy() );
        auditLogJpa.performedAt( domain.getPerformedAt() );
        auditLogJpa.ipAddress( domain.getIpAddress() );

        return auditLogJpa.build();
    }
}
