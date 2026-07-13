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
@Table(name = "production_plans")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ProductionPlanJpa extends BaseJpaEntity {

    @ManyToOne
    @JoinColumn(name = "work_order_id")
    private WorkOrderJpa workOrder;

    private LocalDate plannedDate;

    @Column(precision = 19, scale = 4)
    private BigDecimal plannedQuantity;

    @ManyToOne
    @JoinColumn(name = "shift_id")
    private ShiftJpa shift;

    @ManyToOne
    @JoinColumn(name = "station_id")
    private StationJpa station;

    @Column(precision = 19, scale = 4)
    private BigDecimal actualQuantity;

    @Column(precision = 19, scale = 4)
    private BigDecimal variance;

    private String notes;
}
