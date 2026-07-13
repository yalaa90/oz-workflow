package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.domain.model.MachineStatus;
import com.production.manager.infrastructure.persistence.entity.MachineJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface MachineJpaRepository extends JpaRepository<MachineJpa, UUID> {

    List<MachineJpa> findByDepartment_Id(UUID departmentId);

    List<MachineJpa> findByStatus(MachineStatus status);

    List<MachineJpa> findByStation_Id(UUID stationId);

    @Query("SELECT m FROM MachineJpa m WHERE m.status = 'IDLE' AND m.isAvailable = true")
    List<MachineJpa> findAvailableMachines();
}
