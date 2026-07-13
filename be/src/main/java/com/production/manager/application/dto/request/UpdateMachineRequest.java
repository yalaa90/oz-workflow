package com.production.manager.application.dto.request;

import java.util.UUID;

public record UpdateMachineRequest(
        String name,
        String code,
        String description,
        String machineType,
        UUID stationId,
        UUID departmentId
) {}
