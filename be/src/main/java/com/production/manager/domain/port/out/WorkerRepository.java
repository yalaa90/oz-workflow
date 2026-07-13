package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Worker;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface WorkerRepository {

    Worker save(Worker worker);

    Optional<Worker> findById(UUID id);

    List<Worker> findByDepartmentId(UUID departmentId);

    Optional<Worker> findByEmployeeId(String employeeId);

    List<Worker> findByShiftId(UUID shiftId);

    List<Worker> findAll();
}
