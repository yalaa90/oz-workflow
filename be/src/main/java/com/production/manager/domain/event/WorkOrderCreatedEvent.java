package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class WorkOrderCreatedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "WORK_ORDER_CREATED";

    private UUID workOrderId;
    private String orderNumber;
    private String productName;

    public WorkOrderCreatedEvent(UUID workOrderId, String orderNumber, String productName) {
        this.workOrderId = workOrderId;
        this.orderNumber = orderNumber;
        this.productName = productName;
    }
}
