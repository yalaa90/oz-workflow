package com.production.manager.application.dto.response;

import com.production.manager.domain.model.WorkerRole;

import java.util.List;
import java.util.UUID;

public record WorkerResponse(
        UUID id,
        String employeeId,
        String firstName,
        String lastName,
        String email,
        UUID departmentId,
        String departmentName,
        WorkerRole role,
        UUID shiftId,
        String shiftName,
        List<String> skills,
        boolean isActive
) {}
