package com.production.manager.domain.port.in;

import com.production.manager.domain.model.WorkerRole;

import java.util.List;
import java.util.UUID;

public interface ManageWorkerUseCase {

    WorkerResponse createWorker(CreateWorkerCommand command);

    WorkerResponse updateWorker(UUID id, UpdateWorkerCommand command);

    void deleteWorker(UUID id);

    WorkerResponse findById(UUID id);

    List<WorkerResponse> findByDepartmentId(UUID departmentId);

    List<WorkerResponse> findByShiftId(UUID shiftId);

    record CreateWorkerCommand(
            String employeeId,
            String firstName,
            String lastName,
            String email,
            WorkerRole role,
            UUID departmentId,
            UUID shiftId
    ) {}

    record UpdateWorkerCommand(
            String firstName,
            String lastName,
            String email,
            WorkerRole role,
            UUID departmentId,
            UUID shiftId
    ) {}

    record WorkerResponse(
            UUID id,
            String employeeId,
            String firstName,
            String lastName,
            String email,
            WorkerRole role,
            UUID departmentId,
            UUID shiftId
    ) {}
}
