package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class QualityIssueReportedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "QUALITY_ISSUE_REPORTED";

    private UUID qualityIssueId;
    private UUID workerId;
    private UUID operationId;
    private String defectType;

    public QualityIssueReportedEvent(UUID qualityIssueId, UUID workerId, UUID operationId, String defectType) {
        this.qualityIssueId = qualityIssueId;
        this.workerId = workerId;
        this.operationId = operationId;
        this.defectType = defectType;
    }
}
