package com.production.manager.infrastructure.event;

import com.production.manager.domain.event.WorkOrderCompletedEvent;
import com.production.manager.domain.event.WorkOrderCreatedEvent;
import com.production.manager.domain.event.WorkOrderDelayedEvent;
import com.production.manager.domain.event.WorkOrderStartedEvent;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.event.EventListener;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Component;

@Slf4j
@Component
@RequiredArgsConstructor
public class WorkOrderEventHandler {

    private final EventAuditService eventAuditService;

    @Async
    @EventListener
    public void handleWorkOrderCreated(WorkOrderCreatedEvent event) {
        log.info("Work order created: {} - Order Number: {}", event.getWorkOrderId(), event.getOrderNumber());
        eventAuditService.storeEvent(event);
    }

    @Async
    @EventListener
    public void handleWorkOrderStarted(WorkOrderStartedEvent event) {
        log.info("Work order started: {} - Order Number: {} - Started by: {}",
                event.getWorkOrderId(), event.getOrderNumber(), event.getStartedBy());
        eventAuditService.storeEvent(event);
    }

    @Async
    @EventListener
    public void handleWorkOrderCompleted(WorkOrderCompletedEvent event) {
        log.info("Work order completed: {} - Order Number: {} - Completed by: {}",
                event.getWorkOrderId(), event.getOrderNumber(), event.getCompletedBy());
        eventAuditService.storeEvent(event);
    }

    @Async
    @EventListener
    public void handleWorkOrderDelayed(WorkOrderDelayedEvent event) {
        log.warn("Work order delayed: {} - Order Number: {} - Planned end: {} - Actual end: {}",
                event.getWorkOrderId(), event.getOrderNumber(),
                event.getPlannedEndDate(), event.getActualEndDate());
        eventAuditService.storeEvent(event);
    }
}
