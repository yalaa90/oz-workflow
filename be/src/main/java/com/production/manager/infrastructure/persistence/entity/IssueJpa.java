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
import com.production.manager.domain.model.IssuePriority;
import com.production.manager.domain.model.IssueStatus;
import com.production.manager.domain.model.IssueType;

import java.time.LocalDateTime;

@Entity
@Table(name = "issues", indexes = {
    @Index(name = "idx_issues_worker_id", columnList = "worker_id"),
    @Index(name = "idx_issues_operation_id", columnList = "operation_id"),
    @Index(name = "idx_issues_status", columnList = "status")
})
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IssueJpa extends BaseJpaEntity {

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

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private IssueType type;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private IssuePriority priority;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private IssueStatus status;

    @Column(nullable = false)
    private String title;

    private String description;

    private String resolution;

    private LocalDateTime reportedAt;

    private LocalDateTime resolvedAt;

    @ManyToOne
    @JoinColumn(name = "assigned_to_id")
    private WorkerJpa assignedTo;

    private String createdBy;

    private String updatedBy;
}
