package com.production.manager.infrastructure.persistence.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import com.production.manager.domain.model.WorkerAssignmentStatus;

import java.time.LocalDateTime;

@Entity
@Table(name = "worker_assignments")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class WorkerAssignmentJpa extends BaseJpaEntity {

    @ManyToOne
    @JoinColumn(name = "worker_id", nullable = false)
    private WorkerJpa worker;

    @ManyToOne
    @JoinColumn(name = "work_order_id", nullable = false)
    private WorkOrderJpa workOrder;

    @ManyToOne
    @JoinColumn(name = "operation_id")
    private OperationJpa operation;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private WorkerAssignmentStatus status;

    private LocalDateTime assignedAt;

    private LocalDateTime startedAt;

    private LocalDateTime completedAt;

    private String notes;
}
