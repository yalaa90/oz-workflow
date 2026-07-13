package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.OperationExecutionJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Repository
public interface OperationExecutionJpaRepository extends JpaRepository<OperationExecutionJpa, UUID> {

    List<OperationExecutionJpa> findByOperation_Id(UUID operationId);

    List<OperationExecutionJpa> findByWorker_IdAndStartTimeBetween(UUID workerId, LocalDateTime from, LocalDateTime to);

    @Query("SELECT oe FROM OperationExecutionJpa oe WHERE oe.machine.id = :machineId ORDER BY oe.startTime DESC")
    List<OperationExecutionJpa> findTop10ByMachineIdOrderByStartTimeDesc(@Param("machineId") UUID machineId);
}
