package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class WorkOrderStartedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "WORK_ORDER_STARTED";

    private UUID workOrderId;
    private String orderNumber;
    private UUID startedBy;

    public WorkOrderStartedEvent(UUID workOrderId, String orderNumber, UUID startedBy) {
        this.workOrderId = workOrderId;
        this.orderNumber = orderNumber;
        this.startedBy = startedBy;
    }
}
