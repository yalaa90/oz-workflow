package com.production.manager.domain.event;

import com.production.manager.domain.model.DowntimeReason;
import com.production.manager.domain.model.DowntimeSeverity;
import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class MachineDownEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "MACHINE_DOWN";

    private UUID machineId;
    private String machineName;
    private DowntimeReason reason;
    private DowntimeSeverity severity;

    public MachineDownEvent(UUID machineId, String machineName, DowntimeReason reason, DowntimeSeverity severity) {
        this.machineId = machineId;
        this.machineName = machineName;
        this.reason = reason;
        this.severity = severity;
    }
}
