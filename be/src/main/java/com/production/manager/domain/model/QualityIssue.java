package com.production.manager.domain.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode(callSuper = true)
public class QualityIssue extends AuditableEntity {

    private UUID workerId;
    private UUID operationId;
    private UUID workOrderId;
    private UUID machineId;
    private String defectType;
    private String description;
    private BigDecimal quantityAffected;
    private DefectSeverity severity;
    private IssueStatus status;
    private String correctiveAction;
    private LocalDateTime reportedAt;
    private LocalDateTime resolvedAt;
}
