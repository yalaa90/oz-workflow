package com.production.manager.application.dto.response;

import java.time.LocalDateTime;
import java.util.UUID;

public record AttachmentResponse(
        UUID id,
        UUID workOrderId,
        String fileName,
        String fileUrl,
        String fileType,
        Long fileSize,
        UUID uploadedById,
        String uploadedByName,
        LocalDateTime uploadedAt
) {}
