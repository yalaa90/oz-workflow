package com.production.manager.application.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;

import java.util.UUID;

public record CreateStationRequest(
        @NotBlank String name,
        @NotBlank String code,
        String description,
        @NotNull UUID departmentId,
        @NotNull @Positive Integer capacity
) {}
