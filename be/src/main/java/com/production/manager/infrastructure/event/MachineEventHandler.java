package com.production.manager.infrastructure.event;

import com.production.manager.domain.event.MachineDownEvent;
import com.production.manager.domain.event.MachineRecoveredEvent;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.event.EventListener;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Component;

@Slf4j
@Component
@RequiredArgsConstructor
public class MachineEventHandler {

    private final EventAuditService eventAuditService;

    @Async
    @EventListener
    public void handleMachineDown(MachineDownEvent event) {
        log.warn("Machine down: {} - Name: {} - Reason: {} - Severity: {}",
                event.getMachineId(), event.getMachineName(),
                event.getReason(), event.getSeverity());
        eventAuditService.storeEvent(event);
    }

    @Async
    @EventListener
    public void handleMachineRecovered(MachineRecoveredEvent event) {
        log.info("Machine recovered: {} - Name: {} - Downtime: {} minutes",
                event.getMachineId(), event.getMachineName(),
                event.getDowntimeDurationMinutes());
        eventAuditService.storeEvent(event);
    }
}
