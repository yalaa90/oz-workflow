package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.InventoryJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface InventoryJpaRepository extends JpaRepository<InventoryJpa, UUID> {

    List<InventoryJpa> findByMaterial_Id(UUID materialId);
}
