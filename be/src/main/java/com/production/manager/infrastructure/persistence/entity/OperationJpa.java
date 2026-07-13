package com.production.manager.infrastructure.persistence.entity;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import com.production.manager.domain.model.OperationStatus;
import com.production.manager.domain.model.OperationType;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "operations")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class OperationJpa extends BaseJpaEntity {

    private String name;

    private String description;

    @Column(nullable = false)
    private Integer sequenceNumber;

    @Enumerated(EnumType.STRING)
    private OperationType operationType;

    private Integer plannedDurationMinutes;

    private Integer actualDurationMinutes;

    @Enumerated(EnumType.STRING)
    private OperationStatus status;

    @ManyToOne
    @JoinColumn(name = "machine_id")
    private MachineJpa machine;

    @ManyToOne
    @JoinColumn(name = "worker_id")
    private WorkerJpa worker;

    @Column(precision = 19, scale = 4)
    private BigDecimal quantity;

    @Column(precision = 19, scale = 4)
    private BigDecimal defectQuantity;

    private boolean isBottleneck;

    @ManyToOne
    @JoinColumn(name = "work_order_id")
    private WorkOrderJpa workOrder;

    @OneToMany(mappedBy = "operation", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<OperationExecutionJpa> executions = new ArrayList<>();
}
