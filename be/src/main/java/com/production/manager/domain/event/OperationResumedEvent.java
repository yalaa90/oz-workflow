package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class OperationResumedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "OPERATION_RESUMED";

    private UUID operationId;
    private UUID workerId;

    public OperationResumedEvent(UUID operationId, UUID workerId) {
        this.operationId = operationId;
        this.workerId = workerId;
    }
}
