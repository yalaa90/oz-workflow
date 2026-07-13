package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.DepartmentJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface DepartmentJpaRepository extends JpaRepository<DepartmentJpa, UUID> {

    Optional<DepartmentJpa> findByName(String name);
}
