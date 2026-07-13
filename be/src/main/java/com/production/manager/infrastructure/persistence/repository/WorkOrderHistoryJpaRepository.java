package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.WorkOrderHistoryJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface WorkOrderHistoryJpaRepository extends JpaRepository<WorkOrderHistoryJpa, UUID> {

    List<WorkOrderHistoryJpa> findByWorkOrder_IdOrderByChangedAtDesc(UUID workOrderId);
}
