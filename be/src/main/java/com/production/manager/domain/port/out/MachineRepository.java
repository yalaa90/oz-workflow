package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Machine;
import com.production.manager.domain.model.MachineStatus;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface MachineRepository {

    Machine save(Machine machine);

    Optional<Machine> findById(UUID id);

    List<Machine> findByDepartmentId(UUID departmentId);

    List<Machine> findByStatus(MachineStatus status);

    List<Machine> findByStationId(UUID stationId);

    List<Machine> findAvailableMachines();
}
