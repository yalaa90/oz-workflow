package com.production.manager.application.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.util.UUID;

public record CreateWorkerAssignmentRequest(
        @NotNull UUID workerId,
        @NotNull UUID workOrderId,
        UUID operationId,
        String notes
) {}
