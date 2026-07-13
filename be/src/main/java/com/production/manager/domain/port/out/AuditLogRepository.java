package com.production.manager.domain.port.out;

import com.production.manager.domain.model.AuditLog;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface AuditLogRepository {

    AuditLog save(AuditLog auditLog);

    Optional<AuditLog> findById(UUID id);

    List<AuditLog> findByEntityNameAndEntityId(String entityName, UUID entityId);

    List<AuditLog> findByPerformedAtBetween(LocalDateTime from, LocalDateTime to);
}
