package com.production.manager.infrastructure.persistence.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.Index;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import com.production.manager.domain.model.DefectSeverity;
import com.production.manager.domain.model.IssueStatus;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "quality_issues", indexes = {
    @Index(name = "idx_quality_issues_worker_id", columnList = "worker_id"),
    @Index(name = "idx_quality_issues_operation_id", columnList = "operation_id"),
    @Index(name = "idx_quality_issues_status", columnList = "status")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class QualityIssueJpa extends BaseJpaEntity {

    @ManyToOne
    @JoinColumn(name = "worker_id", nullable = false)
    private WorkerJpa worker;

    @ManyToOne
    @JoinColumn(name = "operation_id")
    private OperationJpa operation;

    @ManyToOne
    @JoinColumn(name = "work_order_id")
    private WorkOrderJpa workOrder;

    @ManyToOne
    @JoinColumn(name = "machine_id")
    private MachineJpa machine;

    @Column(nullable = false)
    private String defectType;

    private String description;

    @Column(precision = 19, scale = 4)
    private BigDecimal quantityAffected;

    @Enumerated(EnumType.STRING)
    private DefectSeverity severity;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private IssueStatus status;

    private String correctiveAction;

    private LocalDateTime reportedAt;

    private LocalDateTime resolvedAt;

    private String createdBy;

    private String updatedBy;
}
