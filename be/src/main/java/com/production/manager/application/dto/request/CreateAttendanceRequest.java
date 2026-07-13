package com.production.manager.application.dto.request;

import com.production.manager.domain.model.AttendanceStatus;
import jakarta.validation.constraints.NotNull;

import java.util.UUID;

public record CreateAttendanceRequest(
        @NotNull UUID workerId,
        @NotNull AttendanceStatus status,
        String notes
) {}
