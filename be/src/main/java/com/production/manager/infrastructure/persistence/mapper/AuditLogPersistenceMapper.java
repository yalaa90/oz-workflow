package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.AuditLog;
import com.production.manager.infrastructure.persistence.entity.AuditLogJpa;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface AuditLogPersistenceMapper {

    AuditLog toDomain(AuditLogJpa jpa);

    AuditLogJpa toJpa(AuditLog domain);
}
