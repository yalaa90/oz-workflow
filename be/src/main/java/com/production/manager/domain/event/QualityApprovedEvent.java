package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class QualityApprovedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "QUALITY_APPROVED";

    private UUID qualityInspectionId;
    private UUID workOrderId;

    public QualityApprovedEvent(UUID qualityInspectionId, UUID workOrderId) {
        this.qualityInspectionId = qualityInspectionId;
        this.workOrderId = workOrderId;
    }
}
