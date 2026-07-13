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
public class WorkOrder extends AuditableEntity {

    private String orderNumber;
    private String description;
    private String productName;
    private BigDecimal quantity;
    private String unitOfMeasure;
    private WorkOrderStatus status;
    private Priority priority;
    private LocalDateTime plannedStartDate;
    private LocalDateTime plannedEndDate;
    private LocalDateTime actualStartDate;
    private LocalDateTime actualEndDate;
    private UUID departmentId;
    private UUID stationId;
    private UUID supervisorId;
    private UUID materialId;
    private BigDecimal requiredMaterialQuantity;
    private BigDecimal allocatedMaterialQuantity;
    private String sapOrderReference;
    private Long version;
}
