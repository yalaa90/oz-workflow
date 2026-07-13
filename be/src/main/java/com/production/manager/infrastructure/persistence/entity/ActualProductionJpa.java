package com.production.manager.infrastructure.persistence.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDate;

@Entity
@Table(name = "actual_production")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ActualProductionJpa extends BaseJpaEntity {

    @ManyToOne
    @JoinColumn(name = "work_order_id")
    private WorkOrderJpa workOrder;

    @ManyToOne
    @JoinColumn(name = "operation_id")
    private OperationJpa operation;

    private LocalDate producedDate;

    @ManyToOne
    @JoinColumn(name = "shift_id")
    private ShiftJpa shift;

    @Column(precision = 19, scale = 4)
    private BigDecimal quantityProduced;

    @Column(precision = 19, scale = 4)
    private BigDecimal quantityScrapped;

    @Column(precision = 19, scale = 4)
    private BigDecimal goodQuantity;

    @ManyToOne
    @JoinColumn(name = "worker_id")
    private WorkerJpa worker;

    @ManyToOne
    @JoinColumn(name = "machine_id")
    private MachineJpa machine;

    @Column(precision = 10, scale = 2)
    private BigDecimal cycleTimeMinutes;
}
