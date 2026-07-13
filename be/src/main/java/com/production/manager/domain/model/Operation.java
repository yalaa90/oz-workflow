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
public class Operation extends BaseEntity {

    private UUID workOrderId;
    private String name;
    private String description;
    private Integer sequenceNumber;
    private OperationType operationType;
    private Integer plannedDurationMinutes;
    private Integer actualDurationMinutes;
    private OperationStatus status;
    private UUID machineId;
    private UUID workerId;
    private BigDecimal quantity;
    private BigDecimal defectQuantity;
    private boolean isBottleneck;
}
