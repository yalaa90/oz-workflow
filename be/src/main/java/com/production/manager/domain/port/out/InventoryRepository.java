package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Inventory;

import java.util.Optional;
import java.util.UUID;

public interface InventoryRepository {

    Inventory save(Inventory inventory);

    Optional<Inventory> findById(UUID id);

    Optional<Inventory> findByMaterialId(UUID materialId);
}
