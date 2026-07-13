package com.production.manager.domain.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode(callSuper = true)
public class Issue extends AuditableEntity {

    private UUID workerId;
    private UUID operationId;
    private UUID workOrderId;
    private UUID machineId;
    private IssueType type;
    private IssuePriority priority;
    private IssueStatus status;
    private String title;
    private String description;
    private String resolution;
    private LocalDateTime reportedAt;
    private LocalDateTime resolvedAt;
    private UUID assignedToId;
}
