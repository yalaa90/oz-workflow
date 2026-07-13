package com.production.manager.application.dto.response;

import com.production.manager.domain.model.DowntimeReason;
import com.production.manager.domain.model.DowntimeSeverity;

import java.time.LocalDateTime;
import java.util.UUID;

public record DowntimeResponse(
        UUID id,
        UUID machineId,
        String machineName,
        LocalDateTime startTime,
        LocalDateTime endTime,
        DowntimeReason reason,
        String description,
        DowntimeSeverity severity,
        Integer durationMinutes,
        UUID workOrderId
) {}
