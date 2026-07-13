package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Operation;
import com.production.manager.domain.port.out.OperationRepository;
import com.production.manager.infrastructure.persistence.mapper.OperationPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.OperationJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class OperationRepositoryAdapter implements OperationRepository {

    private final OperationJpaRepository jpaRepository;
    private final OperationPersistenceMapper mapper;

    @Override
    public Operation save(Operation operation) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(operation)));
    }

    @Override
    public Optional<Operation> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<Operation> findByWorkOrderId(UUID workOrderId) {
        return jpaRepository.findByWorkOrder_Id(workOrderId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<Operation> findByWorkOrderIdOrderBySequenceNumber(UUID workOrderId) {
        return jpaRepository.findByWorkOrder_IdOrderBySequenceNumber(workOrderId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public void deleteByWorkOrderId(UUID workOrderId) {
        List<com.production.manager.infrastructure.persistence.entity.OperationJpa> operations =
                jpaRepository.findByWorkOrder_Id(workOrderId);
        jpaRepository.deleteAll(operations);
    }
}
