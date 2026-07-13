package com.production.manager.domain.port.out;

import com.production.manager.domain.model.WorkerAssignment;
import com.production.manager.domain.model.WorkerAssignmentStatus;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface WorkerAssignmentRepository {

    WorkerAssignment save(WorkerAssignment assignment);

    Optional<WorkerAssignment> findById(UUID id);

    List<WorkerAssignment> findByWorkerId(UUID workerId);

    List<WorkerAssignment> findByWorkerIdAndStatus(UUID workerId, WorkerAssignmentStatus status);

    List<WorkerAssignment> findByWorkOrderId(UUID workOrderId);

    List<WorkerAssignment> findByOperationId(UUID operationId);

    Optional<WorkerAssignment> findByWorkerIdAndOperationId(UUID workerId, UUID operationId);

    boolean existsByWorkerIdAndOperationIdAndStatus(UUID workerId, UUID operationId, WorkerAssignmentStatus status);
}
