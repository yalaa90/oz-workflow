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
public class QualityInspection extends BaseEntity {

    private UUID workOrderId;
    private UUID operationId;
    private UUID inspectorId;
    private LocalDateTime inspectionDate;
    private QualityResult result;
    private BigDecimal totalInspected;
    private BigDecimal totalAccepted;
    private BigDecimal totalRejected;
    private String comments;
}
