package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.WorkerJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface WorkerJpaRepository extends JpaRepository<WorkerJpa, UUID> {

    List<WorkerJpa> findByDepartment_Id(UUID departmentId);

    Optional<WorkerJpa> findByEmployeeId(String employeeId);

    List<WorkerJpa> findByShift_Id(UUID shiftId);
}
