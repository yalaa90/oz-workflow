package com.production.manager.application.dto.response;

import java.time.Duration;
import java.util.UUID;

public record BottleneckInfoResponse(
        UUID machineId,
        String machineName,
        UUID workOrderId,
        String operationName,
        Duration waitTime,
        String impact
) {}
