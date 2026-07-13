package com.production.manager.application.dto.request;

import jakarta.validation.constraints.NotBlank;

public record PauseOperationRequest(
        @NotBlank String reason
) {}
