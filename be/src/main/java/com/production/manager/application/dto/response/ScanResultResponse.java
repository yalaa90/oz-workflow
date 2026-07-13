package com.production.manager.application.dto.response;

import java.time.LocalDateTime;
import java.util.UUID;

public record ScanResultResponse(
        boolean valid,
        UUID operationId,
        String operationName,
        String workOrderNumber,
        String productName,
        String message,
        LocalDateTime scannedAt
) {}
