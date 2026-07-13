package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.MaterialJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface MaterialJpaRepository extends JpaRepository<MaterialJpa, UUID> {

    Optional<MaterialJpa> findByCode(String code);
}
