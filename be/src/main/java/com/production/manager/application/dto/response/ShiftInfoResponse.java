package com.production.manager.application.dto.response;

import java.time.LocalTime;
import java.util.UUID;

public record ShiftInfoResponse(
        UUID shiftId,
        String shiftName,
        LocalTime startTime,
        LocalTime endTime,
        boolean isCurrentlyWorking,
        UUID workerShiftId
) {}
