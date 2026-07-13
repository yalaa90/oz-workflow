package com.production.manager.application.dto.response;

import com.production.manager.domain.model.MachineStatus;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

public record MachineResponse(
        UUID id,
        String name,
        String code,
        String description,
        String machineType,
        UUID stationId,
        String stationName,
        UUID departmentId,
        String departmentName,
        MachineStatus status,
        boolean isAvailable,
        LocalDateTime lastMaintenanceDate,
        LocalDateTime nextMaintenanceDate,
        BigDecimal totalOperatingHours,
        BigDecimal oee
) {}
