package com.production.manager.application.dto.request;

import jakarta.validation.constraints.NotNull;

import java.math.BigDecimal;
import java.util.UUID;

public record ConfirmMaterialRequest(
        @NotNull UUID materialId,
        @NotNull BigDecimal quantity,
        @NotNull UUID operationId
) {}
