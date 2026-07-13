package com.production.manager.application.dto.request;

import jakarta.validation.constraints.NotNull;

import java.util.UUID;

public record StartOperationRequest(
        @NotNull UUID workerId,
        @NotNull UUID machineId
) {}
