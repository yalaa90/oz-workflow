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
import com.production.manager.domain.model.OperationExecutionStatus;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "operation_executions")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class OperationExecutionJpa extends BaseJpaEntity {

    @ManyToOne
    @JoinColumn(name = "operation_id")
    private OperationJpa operation;

    @ManyToOne
    @JoinColumn(name = "worker_id")
    private WorkerJpa worker;

    @ManyToOne
    @JoinColumn(name = "machine_id")
    private MachineJpa machine;

    private LocalDateTime startTime;

    private LocalDateTime endTime;

    @Column(precision = 19, scale = 4)
    private BigDecimal quantityProduced;

    @Column(precision = 19, scale = 4)
    private BigDecimal quantityScrapped;

    @Enumerated(EnumType.STRING)
    private OperationExecutionStatus status;

    private String notes;
}
