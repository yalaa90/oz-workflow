package com.production.manager.application.dto.response;

import com.production.manager.domain.model.AttendanceStatus;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

public record AttendanceResponse(
        UUID id,
        UUID workerId,
        LocalDate date,
        UUID shiftId,
        String shiftName,
        AttendanceStatus status,
        LocalDateTime clockIn,
        LocalDateTime clockOut,
        String notes
) {}
