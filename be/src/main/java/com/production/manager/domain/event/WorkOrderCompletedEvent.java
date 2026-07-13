package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class WorkOrderCompletedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "WORK_ORDER_COMPLETED";

    private UUID workOrderId;
    private String orderNumber;
    private UUID completedBy;

    public WorkOrderCompletedEvent(UUID workOrderId, String orderNumber, UUID completedBy) {
        this.workOrderId = workOrderId;
        this.orderNumber = orderNumber;
        this.completedBy = completedBy;
    }
}
