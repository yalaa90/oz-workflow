package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class OperationPausedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "OPERATION_PAUSED";

    private UUID operationId;
    private UUID executionId;
    private UUID workerId;
    private String reason;

    public OperationPausedEvent(UUID operationId, UUID executionId, UUID workerId, String reason) {
        this.operationId = operationId;
        this.executionId = executionId;
        this.workerId = workerId;
        this.reason = reason;
    }
}
