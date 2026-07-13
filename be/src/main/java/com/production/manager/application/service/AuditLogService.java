package com.production.manager.application.service;

import com.production.manager.application.dto.response.AuditLogResponse;
import com.production.manager.domain.model.AuditLog;
import com.production.manager.domain.port.out.AuditLogRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class AuditLogService {

    private final AuditLogRepository auditLogRepository;

    @Transactional(readOnly = true)
    public List<AuditLogResponse> findAll() {
        return auditLogRepository.findByPerformedAtBetween(
                LocalDateTime.now().minusYears(10), LocalDateTime.now()
        ).stream().map(this::toResponse).toList();
    }

    @Transactional(readOnly = true)
    public List<AuditLogResponse> findByEntityNameAndEntityId(String entityName, UUID entityId) {
        return auditLogRepository.findByEntityNameAndEntityId(entityName, entityId).stream()
                .map(this::toResponse).toList();
    }

    @Transactional(readOnly = true)
    public List<AuditLogResponse> findByDateRange(LocalDateTime from, LocalDateTime to) {
        return auditLogRepository.findByPerformedAtBetween(from, to).stream()
                .map(this::toResponse).toList();
    }

    @Transactional(readOnly = true)
    public List<AuditLogResponse> findByFilters(String entityName, UUID entityId, LocalDateTime from, LocalDateTime to) {
        if (entityName != null && entityId != null) {
            return findByEntityNameAndEntityId(entityName, entityId);
        }
        if (from != null && to != null) {
            return findByDateRange(from, to);
        }
        return findAll();
    }

    private AuditLogResponse toResponse(AuditLog auditLog) {
        return new AuditLogResponse(
                auditLog.getId(),
                auditLog.getEntityName(),
                auditLog.getEntityId(),
                auditLog.getAction(),
                auditLog.getOldValues(),
                auditLog.getNewValues(),
                auditLog.getPerformedBy(),
                auditLog.getPerformedAt(),
                auditLog.getIpAddress()
        );
    }
}
