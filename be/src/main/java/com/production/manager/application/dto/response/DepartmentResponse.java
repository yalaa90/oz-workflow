package com.production.manager.application.dto.response;

import java.util.UUID;

public record DepartmentResponse(
        UUID id,
        String name,
        String code,
        String description,
        UUID managerId,
        boolean isActive
) {}
