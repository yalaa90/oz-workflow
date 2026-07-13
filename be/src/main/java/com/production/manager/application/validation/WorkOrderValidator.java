package com.production.manager.application.validation;

import com.production.manager.domain.exception.InvalidWorkOrderStateException;
import com.production.manager.domain.model.WorkOrderStatus;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Map;

@Slf4j
@Component
public class WorkOrderValidator {

    private static final Map<WorkOrderStatus, java.util.Set<WorkOrderStatus>> VALID_TRANSITIONS = Map.of(
            WorkOrderStatus.DRAFT, java.util.Set.of(WorkOrderStatus.PLANNED, WorkOrderStatus.CANCELLED),
            WorkOrderStatus.PLANNED, java.util.Set.of(WorkOrderStatus.SCHEDULED, WorkOrderStatus.CANCELLED),
            WorkOrderStatus.SCHEDULED, java.util.Set.of(WorkOrderStatus.IN_PROGRESS, WorkOrderStatus.ON_HOLD, WorkOrderStatus.CANCELLED),
            WorkOrderStatus.IN_PROGRESS, java.util.Set.of(WorkOrderStatus.COMPLETED, WorkOrderStatus.ON_HOLD, WorkOrderStatus.CANCELLED),
            WorkOrderStatus.ON_HOLD, java.util.Set.of(WorkOrderStatus.IN_PROGRESS, WorkOrderStatus.CANCELLED),
            WorkOrderStatus.COMPLETED, java.util.Set.of(),
            WorkOrderStatus.CANCELLED, java.util.Set.of()
    );

    public void validateWorkOrder(String orderNumber, String productName, BigDecimal quantity,
                                  LocalDateTime plannedStartDate, LocalDateTime plannedEndDate) {
        if (orderNumber == null || orderNumber.isBlank()) {
            throw new InvalidWorkOrderStateException("Order number is required");
        }
        if (productName == null || productName.isBlank()) {
            throw new InvalidWorkOrderStateException("Product name is required");
        }
        if (quantity == null || quantity.compareTo(BigDecimal.ZERO) <= 0) {
            throw new InvalidWorkOrderStateException("Quantity must be greater than zero");
        }
        if (plannedStartDate == null) {
            throw new InvalidWorkOrderStateException("Planned start date is required");
        }
        if (plannedEndDate == null) {
            throw new InvalidWorkOrderStateException("Planned end date is required");
        }
        if (plannedEndDate.isBefore(plannedStartDate)) {
            throw new InvalidWorkOrderStateException("Planned end date must be after planned start date");
        }
    }

    public void validateStateTransition(WorkOrderStatus from, WorkOrderStatus to) {
        if (from == null || to == null) {
            throw new InvalidWorkOrderStateException("Current and target status are required");
        }

        java.util.Set<WorkOrderStatus> allowedTransitions = VALID_TRANSITIONS.get(from);
        if (allowedTransitions == null || !allowedTransitions.contains(to)) {
            throw new InvalidWorkOrderStateException(
                    String.format("Invalid state transition from %s to %s", from, to));
        }
    }
}
