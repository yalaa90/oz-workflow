package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class OperationFinishedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "OPERATION_FINISHED";

    private UUID operationId;
    private UUID workOrderId;
    private int quantityProduced;

    public OperationFinishedEvent(UUID operationId, UUID workOrderId, int quantityProduced) {
        this.operationId = operationId;
        this.workOrderId = workOrderId;
        this.quantityProduced = quantityProduced;
    }
}
