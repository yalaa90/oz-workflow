package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.domain.model.QualityResult;
import com.production.manager.infrastructure.persistence.entity.QualityInspectionJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface QualityInspectionJpaRepository extends JpaRepository<QualityInspectionJpa, UUID> {

    List<QualityInspectionJpa> findByWorkOrder_Id(UUID workOrderId);

    List<QualityInspectionJpa> findByResult(QualityResult result);
}
