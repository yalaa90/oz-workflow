package com.production.manager.application.dto.response;

import java.time.LocalDateTime;
import java.util.UUID;

public record CommentResponse(
        UUID id,
        UUID workOrderId,
        String content,
        UUID authorId,
        String authorName,
        LocalDateTime createdAt
) {}
