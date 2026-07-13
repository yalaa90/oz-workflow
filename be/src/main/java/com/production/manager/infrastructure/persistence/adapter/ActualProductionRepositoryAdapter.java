package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.ActualProduction;
import com.production.manager.domain.port.out.ActualProductionRepository;
import com.production.manager.infrastructure.persistence.mapper.ActualProductionPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.ActualProductionJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class ActualProductionRepositoryAdapter implements ActualProductionRepository {

    private final ActualProductionJpaRepository jpaRepository;
    private final ActualProductionPersistenceMapper mapper;

    @Override
    public ActualProduction save(ActualProduction actualProduction) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(actualProduction)));
    }

    @Override
    public Optional<ActualProduction> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<ActualProduction> findByWorkOrderId(UUID workOrderId) {
        return jpaRepository.findByWorkOrder_Id(workOrderId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<ActualProduction> findByProducedDateBetween(LocalDate from, LocalDate to) {
        return jpaRepository.findByProducedDateBetween(from, to).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public Optional<Integer> sumQuantityProducedByWorkOrderId(UUID workOrderId) {
        Double sum = jpaRepository.sumQuantityProducedByWorkOrderId(workOrderId);
        return Optional.ofNullable(sum != null ? sum.intValue() : null);
    }
}
