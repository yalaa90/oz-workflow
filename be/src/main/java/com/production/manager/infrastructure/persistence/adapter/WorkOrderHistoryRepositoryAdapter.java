package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.WorkOrderHistory;
import com.production.manager.domain.port.out.WorkOrderHistoryRepository;
import com.production.manager.infrastructure.persistence.mapper.WorkOrderHistoryPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.WorkOrderHistoryJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class WorkOrderHistoryRepositoryAdapter implements WorkOrderHistoryRepository {

    private final WorkOrderHistoryJpaRepository jpaRepository;
    private final WorkOrderHistoryPersistenceMapper mapper;

    @Override
    public WorkOrderHistory save(WorkOrderHistory workOrderHistory) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(workOrderHistory)));
    }

    @Override
    public List<WorkOrderHistory> findByWorkOrderIdOrderByChangedAtDesc(UUID workOrderId) {
        return jpaRepository.findByWorkOrder_IdOrderByChangedAtDesc(workOrderId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
