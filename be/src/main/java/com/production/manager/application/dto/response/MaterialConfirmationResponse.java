package com.production.manager.application.dto.response;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

public record MaterialConfirmationResponse(
        UUID operationId,
        UUID materialId,
        String materialName,
        BigDecimal quantity,
        boolean confirmed,
        LocalDateTime confirmedAt
) {}
