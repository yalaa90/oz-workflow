package com.production.manager.application.dto.response;

import java.util.List;

public record AuthResponse(
        String token,
        String refreshToken,
        long expiresIn,
        String username,
        List<String> roles
) {}
