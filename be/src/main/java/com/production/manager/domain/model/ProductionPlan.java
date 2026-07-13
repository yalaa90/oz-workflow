package com.production.manager.domain.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode(callSuper = true)
public class ProductionPlan extends BaseEntity {

    private UUID workOrderId;
    private LocalDate plannedDate;
    private BigDecimal plannedQuantity;
    private UUID shiftId;
    private UUID stationId;
    private BigDecimal actualQuantity;
    private BigDecimal variance;
    private String notes;
}
