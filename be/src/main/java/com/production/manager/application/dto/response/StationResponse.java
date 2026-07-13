package com.production.manager.application.dto.response;

import com.production.manager.domain.model.StationStatus;

import java.util.UUID;

public record StationResponse(
        UUID id,
        String name,
        String code,
        String description,
        UUID departmentId,
        Integer capacity,
        StationStatus status
) {}
