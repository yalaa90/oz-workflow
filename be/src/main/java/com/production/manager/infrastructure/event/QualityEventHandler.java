package com.production.manager.infrastructure.event;

import com.production.manager.domain.event.QualityApprovedEvent;
import com.production.manager.domain.event.QualityRejectedEvent;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.event.EventListener;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Component;

@Slf4j
@Component
@RequiredArgsConstructor
public class QualityEventHandler {

    private final EventAuditService eventAuditService;

    @Async
    @EventListener
    public void handleQualityApproved(QualityApprovedEvent event) {
        log.info("Quality approved: {} - Work Order: {}",
                event.getQualityInspectionId(), event.getWorkOrderId());
        eventAuditService.storeEvent(event);
    }

    @Async
    @EventListener
    public void handleQualityRejected(QualityRejectedEvent event) {
        log.warn("Quality rejected: {} - Work Order: {} - Defect count: {}",
                event.getQualityInspectionId(), event.getWorkOrderId(),
                event.getDefectCount());
        eventAuditService.storeEvent(event);
    }
}
