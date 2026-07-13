package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class WorkOrderDelayedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "WORK_ORDER_DELAYED";

    private UUID workOrderId;
    private String orderNumber;
    private LocalDateTime plannedEndDate;
    private LocalDateTime actualEndDate;

    public WorkOrderDelayedEvent(UUID workOrderId, String orderNumber, LocalDateTime plannedEndDate, LocalDateTime actualEndDate) {
        this.workOrderId = workOrderId;
        this.orderNumber = orderNumber;
        this.plannedEndDate = plannedEndDate;
        this.actualEndDate = actualEndDate;
    }
}
