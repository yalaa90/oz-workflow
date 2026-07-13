package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.StationJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface StationJpaRepository extends JpaRepository<StationJpa, UUID> {

    List<StationJpa> findByDepartment_Id(UUID departmentId);
}
