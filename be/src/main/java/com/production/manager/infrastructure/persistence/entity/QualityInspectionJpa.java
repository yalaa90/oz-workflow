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
import com.production.manager.domain.model.QualityResult;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "quality_inspections")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class QualityInspectionJpa extends BaseJpaEntity {

    @ManyToOne
    @JoinColumn(name = "work_order_id")
    private WorkOrderJpa workOrder;

    @ManyToOne
    @JoinColumn(name = "operation_id")
    private OperationJpa operation;

    private UUID inspectorId;

    private LocalDateTime inspectionDate;

    @Enumerated(EnumType.STRING)
    private QualityResult result;

    @Column(precision = 19, scale = 4)
    private BigDecimal totalInspected;

    @Column(precision = 19, scale = 4)
    private BigDecimal totalAccepted;

    @Column(precision = 19, scale = 4)
    private BigDecimal totalRejected;

    private String comments;
}
