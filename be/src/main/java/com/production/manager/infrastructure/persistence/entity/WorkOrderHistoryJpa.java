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
import com.production.manager.domain.model.WorkOrderStatus;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "work_order_history")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class WorkOrderHistoryJpa extends BaseJpaEntity {

    @ManyToOne
    @JoinColumn(name = "work_order_id")
    private WorkOrderJpa workOrder;

    private String action;

    @Enumerated(EnumType.STRING)
    private WorkOrderStatus previousStatus;

    @Enumerated(EnumType.STRING)
    private WorkOrderStatus newStatus;

    private UUID changedBy;

    private LocalDateTime changedAt;

    private String comments;
}
