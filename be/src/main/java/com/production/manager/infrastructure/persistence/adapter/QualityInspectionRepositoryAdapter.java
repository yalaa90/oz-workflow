package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.QualityInspection;
import com.production.manager.domain.model.QualityResult;
import com.production.manager.domain.port.out.QualityInspectionRepository;
import com.production.manager.infrastructure.persistence.mapper.QualityInspectionPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.QualityInspectionJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class QualityInspectionRepositoryAdapter implements QualityInspectionRepository {

    private final QualityInspectionJpaRepository jpaRepository;
    private final QualityInspectionPersistenceMapper mapper;

    @Override
    public QualityInspection save(QualityInspection qualityInspection) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(qualityInspection)));
    }

    @Override
    public Optional<QualityInspection> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<QualityInspection> findByWorkOrderId(UUID workOrderId) {
        return jpaRepository.findByWorkOrder_Id(workOrderId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<QualityInspection> findByResult(QualityResult result) {
        return jpaRepository.findByResult(result).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
