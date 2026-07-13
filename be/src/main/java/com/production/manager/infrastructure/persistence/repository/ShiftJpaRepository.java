package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.ShiftJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface ShiftJpaRepository extends JpaRepository<ShiftJpa, UUID> {

    Optional<ShiftJpa> findByName(String name);
}
