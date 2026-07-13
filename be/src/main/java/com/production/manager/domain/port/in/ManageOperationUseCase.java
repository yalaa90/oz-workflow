package com.production.manager.domain.port.in;

import com.production.manager.domain.model.OperationStatus;
import com.production.manager.domain.model.OperationType;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

public interface ManageOperationUseCase {

    OperationResponse createOperation(CreateOperationCommand command);

    OperationResponse updateOperation(UUID id, UpdateOperationCommand command);

    void deleteOperation(UUID id);

    OperationResponse startOperation(UUID id, UUID machineId, UUID workerId);

    OperationResponse completeOperation(UUID id, int quantityProduced);

    OperationResponse holdOperation(UUID id, String reason);

    List<OperationResponse> findByWorkOrderId(UUID workOrderId);

    record CreateOperationCommand(
            UUID workOrderId,
            String name,
            OperationType type,
            int sequenceNumber,
            int estimatedDurationMinutes,
            UUID assignedMachineId,
            UUID assignedWorkerId,
            String notes
    ) {}

    record UpdateOperationCommand(
            String name,
            OperationType type,
            int sequenceNumber,
            int estimatedDurationMinutes,
            UUID assignedMachineId,
            UUID assignedWorkerId,
            OperationStatus status,
            String notes
    ) {}

    record OperationResponse(
            UUID id,
            UUID workOrderId,
            String name,
            OperationType type,
            OperationStatus status,
            int sequenceNumber,
            int estimatedDurationMinutes,
            UUID assignedMachineId,
            UUID assignedWorkerId,
            String notes
    ) {}
}
