package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.domain.model.Priority;
import com.production.manager.domain.model.WorkOrderStatus;
import com.production.manager.infrastructure.persistence.entity.WorkOrderJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface WorkOrderJpaRepository extends JpaRepository<WorkOrderJpa, UUID>, JpaSpecificationExecutor<WorkOrderJpa> {

    List<WorkOrderJpa> findByStatus(WorkOrderStatus status);

    List<WorkOrderJpa> findByDepartment_Id(UUID departmentId);

    List<WorkOrderJpa> findBySupervisor_Id(UUID supervisorId);

    @Query("SELECT COUNT(w) FROM WorkOrderJpa w WHERE w.status = :status")
    long countByStatus(WorkOrderStatus status);

    Optional<WorkOrderJpa> findByOrderNumber(String orderNumber);

    boolean existsByOrderNumber(String orderNumber);

    List<WorkOrderJpa> findByPriority(Priority priority);

    List<WorkOrderJpa> findByPlannedStartDateBetween(LocalDateTime from, LocalDateTime to);

    List<WorkOrderJpa> findByStatusAndDepartment_Id(WorkOrderStatus status, UUID departmentId);
}
