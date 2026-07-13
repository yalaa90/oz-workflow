package com.production.manager.application.dto.request;

import com.production.manager.domain.model.IssuePriority;
import com.production.manager.domain.model.IssueType;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.util.UUID;

public record ReportIssueRequest(
        @NotNull UUID workerId,
        @NotNull UUID operationId,
        @NotNull IssueType type,
        @NotNull IssuePriority priority,
        @NotBlank String title,
        String description,
        UUID machineId
) {}
