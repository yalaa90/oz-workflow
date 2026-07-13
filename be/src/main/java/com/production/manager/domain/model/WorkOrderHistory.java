package com.production.manager.domain.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode(callSuper = true)
public class WorkOrderHistory extends BaseEntity {

    private UUID workOrderId;
    private String action;
    private WorkOrderStatus previousStatus;
    private WorkOrderStatus newStatus;
    private UUID changedBy;
    private LocalDateTime changedAt;
    private String comments;
}
