package com.production.manager.application.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.util.UUID;

public record CreateMachineRequest(
        @NotBlank String name,
        @NotBlank String code,
        String description,
        @NotBlank String machineType,
        @NotNull UUID stationId,
        @NotNull UUID departmentId
) {}
