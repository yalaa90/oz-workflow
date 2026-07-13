package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Material;
import com.production.manager.domain.port.out.MaterialRepository;
import com.production.manager.infrastructure.persistence.mapper.MaterialPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.MaterialJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class MaterialRepositoryAdapter implements MaterialRepository {

    private final MaterialJpaRepository jpaRepository;
    private final MaterialPersistenceMapper mapper;

    @Override
    public Material save(Material material) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(material)));
    }

    @Override
    public Optional<Material> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public Optional<Material> findByCode(String code) {
        return jpaRepository.findByCode(code).map(mapper::toDomain);
    }

    @Override
    public List<Material> findAll() {
        return jpaRepository.findAll().stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
