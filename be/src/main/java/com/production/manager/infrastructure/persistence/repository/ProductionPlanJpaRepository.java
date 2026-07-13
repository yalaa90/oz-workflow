package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.ProductionPlanJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface ProductionPlanJpaRepository extends JpaRepository<ProductionPlanJpa, UUID> {

    Optional<ProductionPlanJpa> findByWorkOrder_IdAndPlannedDate(UUID workOrderId, LocalDate plannedDate);

    List<ProductionPlanJpa> findByPlannedDateBetween(LocalDate from, LocalDate to);
}
