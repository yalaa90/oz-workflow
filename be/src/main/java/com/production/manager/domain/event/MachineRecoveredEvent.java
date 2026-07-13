package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class MachineRecoveredEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "MACHINE_RECOVERED";

    private UUID machineId;
    private String machineName;
    private long downtimeDurationMinutes;

    public MachineRecoveredEvent(UUID machineId, String machineName, long downtimeDurationMinutes) {
        this.machineId = machineId;
        this.machineName = machineName;
        this.downtimeDurationMinutes = downtimeDurationMinutes;
    }
}
