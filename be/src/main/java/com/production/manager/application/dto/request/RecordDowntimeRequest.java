package com.production.manager.application.dto.request;

import com.production.manager.domain.model.DowntimeReason;
import com.production.manager.domain.model.DowntimeSeverity;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.time.LocalDateTime;
import java.util.UUID;

public record RecordDowntimeRequest(
        @NotNull UUID machineId,
        @NotNull DowntimeReason reason,
        @NotBlank String description,
        @NotNull DowntimeSeverity severity,
        @NotNull LocalDateTime startTime
) {}
