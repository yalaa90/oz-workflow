package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class QualityRejectedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "QUALITY_REJECTED";

    private UUID qualityInspectionId;
    private UUID workOrderId;
    private int defectCount;

    public QualityRejectedEvent(UUID qualityInspectionId, UUID workOrderId, int defectCount) {
        this.qualityInspectionId = qualityInspectionId;
        this.workOrderId = workOrderId;
        this.defectCount = defectCount;
    }
}
