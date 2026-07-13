package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.WorkerAssignmentJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface WorkerAssignmentJpaRepository extends JpaRepository<WorkerAssignmentJpa, UUID> {

    List<WorkerAssignmentJpa> findByWorker_Id(UUID workerId);

    List<WorkerAssignmentJpa> findByWorker_IdAndStatus(UUID workerId, com.production.manager.domain.model.WorkerAssignmentStatus status);

    List<WorkerAssignmentJpa> findByWorkOrder_Id(UUID workOrderId);

    List<WorkerAssignmentJpa> findByOperation_Id(UUID operationId);

    Optional<WorkerAssignmentJpa> findByWorker_IdAndOperation_Id(UUID workerId, UUID operationId);

    boolean existsByWorker_IdAndOperation_IdAndStatus(UUID workerId, UUID operationId, com.production.manager.domain.model.WorkerAssignmentStatus status);
}
