package com.production.manager.application.dto.request;

import com.production.manager.domain.model.DowntimeSeverity;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.util.UUID;

public record ReportMachineBreakdownRequest(
        @NotNull UUID workerId,
        @NotNull UUID machineId,
        UUID operationId,
        @NotBlank String description,
        @NotNull DowntimeSeverity severity
) {}
