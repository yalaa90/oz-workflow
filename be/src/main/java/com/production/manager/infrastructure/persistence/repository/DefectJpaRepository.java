package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.DefectJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface DefectJpaRepository extends JpaRepository<DefectJpa, UUID> {

    List<DefectJpa> findByQualityInspection_Id(UUID qualityInspectionId);
}
