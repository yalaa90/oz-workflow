package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Defect;
import com.production.manager.domain.port.out.DefectRepository;
import com.production.manager.infrastructure.persistence.mapper.DefectPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.DefectJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class DefectRepositoryAdapter implements DefectRepository {

    private final DefectJpaRepository jpaRepository;
    private final DefectPersistenceMapper mapper;

    @Override
    public Defect save(Defect defect) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(defect)));
    }

    @Override
    public Optional<Defect> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<Defect> findByQualityInspectionId(UUID qualityInspectionId) {
        return jpaRepository.findByQualityInspection_Id(qualityInspectionId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
