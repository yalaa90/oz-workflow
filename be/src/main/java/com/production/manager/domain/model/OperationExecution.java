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
public class OperationExecution extends BaseEntity {

    private UUID operationId;
    private UUID workerId;
    private UUID machineId;
    private LocalDateTime startTime;
    private LocalDateTime endTime;
    private BigDecimal quantityProduced;
    private BigDecimal quantityScrapped;
    private OperationExecutionStatus status;
    private String notes;
}
