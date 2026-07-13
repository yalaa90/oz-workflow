package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.WorkOrder;
import com.production.manager.domain.model.WorkOrderStatus;
import com.production.manager.domain.port.out.WorkOrderRepository;
import com.production.manager.infrastructure.persistence.entity.WorkOrderJpa;
import com.production.manager.infrastructure.persistence.mapper.WorkOrderPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.WorkOrderJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class WorkOrderRepositoryAdapter implements WorkOrderRepository {

    private final WorkOrderJpaRepository jpaRepository;
    private final WorkOrderPersistenceMapper mapper;

    @Override
    public WorkOrder save(WorkOrder workOrder) {
        WorkOrderJpa jpa = mapper.toJpa(workOrder);
        WorkOrderJpa saved = jpaRepository.save(jpa);
        return mapper.toDomain(saved);
    }

    @Override
    public Optional<WorkOrder> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public Page<WorkOrder> findAll(Pageable pageable) {
        return jpaRepository.findAll(pageable).map(mapper::toDomain);
    }

    @Override
    public List<WorkOrder> findByStatus(WorkOrderStatus status) {
        return jpaRepository.findByStatus(status).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<WorkOrder> findByDepartment(UUID departmentId) {
        return jpaRepository.findByDepartment_Id(departmentId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<WorkOrder> findByDateRange(LocalDateTime start, LocalDateTime end) {
        return jpaRepository.findByPlannedStartDateBetween(start, end).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public Optional<WorkOrder> findByOrderNumber(String orderNumber) {
        return jpaRepository.findByOrderNumber(orderNumber).map(mapper::toDomain);
    }

    @Override
    public long countByStatus(WorkOrderStatus status) {
        return jpaRepository.countByStatus(status);
    }

    @Override
    public boolean existsByOrderNumber(String orderNumber) {
        return jpaRepository.existsByOrderNumber(orderNumber);
    }
}
