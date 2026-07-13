package com.production.manager.domain.event;

import lombok.Getter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
public class IssueReportedEvent implements DomainEvent {

    private UUID eventId = UUID.randomUUID();
    private LocalDateTime occurredAt = LocalDateTime.now();
    private String eventType = "ISSUE_REPORTED";

    private UUID issueId;
    private UUID workerId;
    private UUID operationId;
    private String issueType;

    public IssueReportedEvent(UUID issueId, UUID workerId, UUID operationId, String issueType) {
        this.issueId = issueId;
        this.workerId = workerId;
        this.operationId = operationId;
        this.issueType = issueType;
    }
}
