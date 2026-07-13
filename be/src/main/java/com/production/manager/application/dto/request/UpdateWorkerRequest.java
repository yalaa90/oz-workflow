package com.production.manager.application.dto.request;

import com.production.manager.domain.model.WorkerRole;

import java.util.List;
import java.util.UUID;

public record UpdateWorkerRequest(
        String firstName,
        String lastName,
        String email,
        UUID departmentId,
        WorkerRole role,
        UUID shiftId,
        List<String> skills
) {}
