package com.production.manager.application.dto.response;

import java.time.LocalTime;
import java.util.UUID;

public record ShiftResponse(
        UUID id,
        String name,
        LocalTime startTime,
        LocalTime endTime,
        boolean isActive
) {}
