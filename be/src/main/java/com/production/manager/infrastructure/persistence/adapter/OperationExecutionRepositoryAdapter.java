package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.OperationExecution;
import com.production.manager.domain.model.OperationExecutionStatus;
import com.production.manager.domain.port.out.OperationExecutionRepository;
import com.production.manager.infrastructure.persistence.mapper.OperationExecutionPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.OperationExecutionJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class OperationExecutionRepositoryAdapter implements OperationExecutionRepository {

    private final OperationExecutionJpaRepository jpaRepository;
    private final OperationExecutionPersistenceMapper mapper;

    @Override
    public OperationExecution save(OperationExecution operationExecution) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(operationExecution)));
    }

    @Override
    public Optional<OperationExecution> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<OperationExecution> findByOperationId(UUID operationId) {
        return jpaRepository.findByOperation_Id(operationId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<OperationExecution> findByWorkerIdAndStartTimeBetween(UUID workerId, LocalDateTime start, LocalDateTime end) {
        return jpaRepository.findByWorker_IdAndStartTimeBetween(workerId, start, end).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<OperationExecution> findTop10ByMachineIdOrderByStartTimeDesc(UUID machineId) {
        return jpaRepository.findTop10ByMachineIdOrderByStartTimeDesc(machineId).stream()
                .limit(10)
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public Optional<OperationExecution> findActiveExecutionByOperationId(UUID operationId) {
        return jpaRepository.findByOperation_Id(operationId).stream()
                .filter(e -> e.getStatus() == com.production.manager.domain.model.OperationExecutionStatus.STARTED)
                .map(mapper::toDomain)
                .findFirst();
    }

    @Override
    public List<OperationExecution> findByWorkerIdAndDateBetween(UUID workerId, LocalDateTime from, LocalDateTime to) {
        return jpaRepository.findByWorker_IdAndStartTimeBetween(workerId, from, to).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<OperationExecution> findByWorkerIdAndStatus(UUID workerId, OperationExecutionStatus status) {
        return jpaRepository.findByWorker_IdAndStartTimeBetween(workerId, LocalDateTime.MIN, LocalDateTime.MAX).stream()
                .map(mapper::toDomain)
                .filter(e -> e.getStatus() == status)
                .collect(Collectors.toList());
    }
}
