package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Material;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface MaterialRepository {

    Material save(Material material);

    Optional<Material> findById(UUID id);

    Optional<Material> findByCode(String code);

    List<Material> findAll();
}
