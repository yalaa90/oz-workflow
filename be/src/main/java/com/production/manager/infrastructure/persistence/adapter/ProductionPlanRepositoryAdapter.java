package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.ProductionPlan;
import com.production.manager.domain.port.out.ProductionPlanRepository;
import com.production.manager.infrastructure.persistence.mapper.ProductionPlanPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.ProductionPlanJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class ProductionPlanRepositoryAdapter implements ProductionPlanRepository {

    private final ProductionPlanJpaRepository jpaRepository;
    private final ProductionPlanPersistenceMapper mapper;

    @Override
    public ProductionPlan save(ProductionPlan productionPlan) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(productionPlan)));
    }

    @Override
    public Optional<ProductionPlan> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public Optional<ProductionPlan> findByWorkOrderIdAndPlannedDate(UUID workOrderId, LocalDate plannedDate) {
        return jpaRepository.findByWorkOrder_IdAndPlannedDate(workOrderId, plannedDate).map(mapper::toDomain);
    }

    @Override
    public List<ProductionPlan> findByPlannedDateBetween(LocalDate from, LocalDate to) {
        return jpaRepository.findByPlannedDateBetween(from, to).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
