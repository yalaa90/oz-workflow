package com.production.manager.infrastructure.event;

import com.production.manager.domain.event.DomainEvent;
import com.production.manager.domain.model.AuditAction;
import com.production.manager.domain.model.AuditLog;
import com.production.manager.domain.port.out.AuditLogRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.UUID;

@Slf4j
@Service
@RequiredArgsConstructor
public class EventAuditService {

    private final AuditLogRepository auditLogRepository;

    @Transactional
    public void storeEvent(DomainEvent event) {
        try {
            AuditLog auditLog = new AuditLog();
            auditLog.setEntityName(event.getEventType());
            auditLog.setEntityId(UUID.randomUUID());
            auditLog.setAction(AuditAction.CREATE);
            auditLog.setNewValues(event.toString());
            auditLog.setPerformedAt(event.getOccurredAt());

            auditLogRepository.save(auditLog);
            log.debug("Audit log stored for event: {} with id: {}", event.getEventType(), event.getEventId());
        } catch (Exception e) {
            log.error("Failed to store audit log for event: {} - Error: {}",
                    event.getEventType(), e.getMessage(), e);
        }
    }
}
