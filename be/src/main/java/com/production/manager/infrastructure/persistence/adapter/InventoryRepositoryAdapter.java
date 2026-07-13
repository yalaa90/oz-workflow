package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Inventory;
import com.production.manager.domain.port.out.InventoryRepository;
import com.production.manager.infrastructure.persistence.mapper.InventoryPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.InventoryJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.Optional;
import java.util.UUID;

@Component
@RequiredArgsConstructor
public class InventoryRepositoryAdapter implements InventoryRepository {

    private final InventoryJpaRepository jpaRepository;
    private final InventoryPersistenceMapper mapper;

    @Override
    public Inventory save(Inventory inventory) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(inventory)));
    }

    @Override
    public Optional<Inventory> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public Optional<Inventory> findByMaterialId(UUID materialId) {
        return jpaRepository.findByMaterial_Id(materialId).stream()
                .findFirst()
                .map(mapper::toDomain);
    }
}
