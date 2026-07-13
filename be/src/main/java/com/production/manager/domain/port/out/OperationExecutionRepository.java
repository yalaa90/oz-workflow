package com.production.manager.domain.port.out;

import com.production.manager.domain.model.OperationExecution;
import com.production.manager.domain.model.OperationExecutionStatus;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface OperationExecutionRepository {

    OperationExecution save(OperationExecution operationExecution);

    Optional<OperationExecution> findById(UUID id);

    List<OperationExecution> findByOperationId(UUID operationId);

    List<OperationExecution> findByWorkerIdAndStartTimeBetween(UUID workerId, LocalDateTime start, LocalDateTime end);

    List<OperationExecution> findTop10ByMachineIdOrderByStartTimeDesc(UUID machineId);

    Optional<OperationExecution> findActiveExecutionByOperationId(UUID operationId);

    List<OperationExecution> findByWorkerIdAndDateBetween(UUID workerId, LocalDateTime from, LocalDateTime to);

    List<OperationExecution> findByWorkerIdAndStatus(UUID workerId, OperationExecutionStatus status);
}
