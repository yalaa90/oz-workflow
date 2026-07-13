package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.ActualProductionJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Repository
public interface ActualProductionJpaRepository extends JpaRepository<ActualProductionJpa, UUID> {

    List<ActualProductionJpa> findByWorkOrder_Id(UUID workOrderId);

    List<ActualProductionJpa> findByProducedDateBetween(LocalDate from, LocalDate to);

    @Query("SELECT COALESCE(SUM(a.quantityProduced), 0) FROM ActualProductionJpa a WHERE a.workOrder.id = :workOrderId")
    Double sumQuantityProducedByWorkOrderId(UUID workOrderId);
}
