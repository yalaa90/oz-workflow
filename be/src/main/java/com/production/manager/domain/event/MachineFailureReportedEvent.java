package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class MachineFailureReportedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "MACHINE_FAILURE_REPORTED";

    private UUID machineId;
    private UUID workerId;
    private UUID operationId;
    private String description;

    public MachineFailureReportedEvent(UUID machineId, UUID workerId, UUID operationId, String description) {
        this.machineId = machineId;
        this.workerId = workerId;
        this.operationId = operationId;
        this.description = description;
    }
}
