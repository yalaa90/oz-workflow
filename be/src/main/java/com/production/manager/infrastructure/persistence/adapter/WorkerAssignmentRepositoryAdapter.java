package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.WorkerAssignment;
import com.production.manager.domain.model.WorkerAssignmentStatus;
import com.production.manager.domain.port.out.WorkerAssignmentRepository;
import com.production.manager.infrastructure.persistence.mapper.WorkerAssignmentPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.WorkerAssignmentJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class WorkerAssignmentRepositoryAdapter implements WorkerAssignmentRepository {

    private final WorkerAssignmentJpaRepository jpaRepository;
    private final WorkerAssignmentPersistenceMapper mapper;

    @Override
    public WorkerAssignment save(WorkerAssignment assignment) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(assignment)));
    }

    @Override
    public Optional<WorkerAssignment> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<WorkerAssignment> findByWorkerId(UUID workerId) {
        return jpaRepository.findByWorker_Id(workerId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<WorkerAssignment> findByWorkerIdAndStatus(UUID workerId, WorkerAssignmentStatus status) {
        return jpaRepository.findByWorker_IdAndStatus(workerId, status).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<WorkerAssignment> findByWorkOrderId(UUID workOrderId) {
        return jpaRepository.findByWorkOrder_Id(workOrderId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<WorkerAssignment> findByOperationId(UUID operationId) {
        return jpaRepository.findByOperation_Id(operationId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public Optional<WorkerAssignment> findByWorkerIdAndOperationId(UUID workerId, UUID operationId) {
        return jpaRepository.findByWorker_IdAndOperation_Id(workerId, operationId).map(mapper::toDomain);
    }

    @Override
    public boolean existsByWorkerIdAndOperationIdAndStatus(UUID workerId, UUID operationId, WorkerAssignmentStatus status) {
        return jpaRepository.existsByWorker_IdAndOperation_IdAndStatus(workerId, operationId, status);
    }
}
