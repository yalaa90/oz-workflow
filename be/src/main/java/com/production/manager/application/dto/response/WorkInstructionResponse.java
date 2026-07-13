package com.production.manager.application.dto.response;

import java.util.List;
import java.util.UUID;

public record WorkInstructionResponse(
        UUID operationId,
        String operationName,
        String operationType,
        String description,
        List<String> steps,
        List<String> safetyNotes,
        List<String> qualityRequirements,
        List<AttachmentResponse> attachments
) {}
