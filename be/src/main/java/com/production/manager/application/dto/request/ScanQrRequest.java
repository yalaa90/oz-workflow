package com.production.manager.application.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.util.UUID;

public record ScanQrRequest(
        @NotNull UUID workerId,
        @NotBlank String qrData,
        @NotNull UUID operationId
) {}
