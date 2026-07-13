package com.production.manager.domain.port.in;

import com.production.manager.domain.model.DowntimeReason;
import com.production.manager.domain.model.DowntimeSeverity;
import com.production.manager.domain.model.MachineStatus;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

public interface ManageMachineUseCase {

    MachineResponse createMachine(CreateMachineCommand command);

    MachineResponse updateMachine(UUID id, UpdateMachineCommand command);

    void deleteMachine(UUID id);

    MachineResponse reportDowntime(UUID id, DowntimeReason reason, DowntimeSeverity severity, String description);

    MachineResponse recoverMachine(UUID id);

    MachineResponse updateStatus(UUID id, MachineStatus status);

    List<MachineResponse> findByDepartmentId(UUID departmentId);

    List<MachineResponse> findByStatus(MachineStatus status);

    List<MachineResponse> findAvailableMachines();

    record CreateMachineCommand(
            String name,
            String code,
            String description,
            UUID departmentId,
            UUID stationId,
            MachineStatus status
    ) {}

    record UpdateMachineCommand(
            String name,
            String code,
            String description,
            UUID departmentId,
            UUID stationId,
            MachineStatus status
    ) {}

    record MachineResponse(
            UUID id,
            String name,
            String code,
            String description,
            UUID departmentId,
            UUID stationId,
            MachineStatus status
    ) {}
}
