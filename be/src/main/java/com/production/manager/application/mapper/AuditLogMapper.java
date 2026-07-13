package com.production.manager.application.mapper;

import com.production.manager.application.dto.response.AuditLogResponse;
import com.production.manager.domain.model.AuditLog;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring")
public interface AuditLogMapper {

    AuditLogResponse toResponse(AuditLog auditLog);
}
