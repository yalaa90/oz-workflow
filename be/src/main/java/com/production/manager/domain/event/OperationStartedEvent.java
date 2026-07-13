package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class OperationStartedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "OPERATION_STARTED";

    private UUID operationId;
    private UUID workOrderId;
    private UUID machineId;
    private UUID workerId;

    public OperationStartedEvent(UUID operationId, UUID workOrderId, UUID machineId, UUID workerId) {
        this.operationId = operationId;
        this.workOrderId = workOrderId;
        this.machineId = machineId;
        this.workerId = workerId;
    }
}
