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
public class ActualProduction extends BaseEntity {

    private UUID workOrderId;
    private UUID operationId;
    private LocalDate producedDate;
    private UUID shiftId;
    private BigDecimal quantityProduced;
    private BigDecimal quantityScrapped;
    private BigDecimal goodQuantity;
    private UUID workerId;
    private UUID machineId;
    private BigDecimal cycleTimeMinutes;
}
