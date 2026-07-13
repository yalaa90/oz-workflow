package com.production.manager.domain.port.in;

import com.production.manager.domain.model.WorkOrder;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

public interface UpdateWorkOrderUseCase {

    WorkOrder updateWorkOrder(UUID id, UpdateWorkOrderCommand command);

    record UpdateWorkOrderCommand(
            String productName,
            String productDescription,
            int targetQuantity,
            BigDecimal estimatedCost,
            UUID departmentId,
            UUID assignedWorkerId,
            UUID materialId,
            LocalDateTime plannedStartDate,
            LocalDateTime plannedEndDate,
            String priority,
            String notes
    ) {}
}
