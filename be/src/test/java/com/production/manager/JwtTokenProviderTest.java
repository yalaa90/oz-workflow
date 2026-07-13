package com.production.manager;

import com.production.manager.infrastructure.security.JwtTokenProvider;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.test.util.ReflectionTestUtils;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

class JwtTokenProviderTest {

    private JwtTokenProvider jwtTokenProvider;

    private static final String TEST_SECRET = "dGVzdC1zZWNyZXQta2V5LWZvci11bml0LXRlc3RzLW11c3QtYmUtbG9uZy1lbm91Z2gtMjU2";
    private static final long ACCESS_TOKEN_EXPIRATION = 86400000L;
    private static final long REFRESH_TOKEN_EXPIRATION = 604800000L;

    @BeforeEach
    void setUp() {
        jwtTokenProvider = new JwtTokenProvider();
        ReflectionTestUtils.setField(jwtTokenProvider, "jwtSecret", TEST_SECRET);
        ReflectionTestUtils.setField(jwtTokenProvider, "accessTokenExpiration", ACCESS_TOKEN_EXPIRATION);
        ReflectionTestUtils.setField(jwtTokenProvider, "refreshTokenExpiration", REFRESH_TOKEN_EXPIRATION);
    }

    @Test
    void generateAccessToken_shouldReturnNonNullToken() {
        String token = jwtTokenProvider.generateAccessToken("testuser", List.of("ADMIN"));

        assertThat(token).isNotNull();
        assertThat(token).isNotBlank();
        assertThat(token.split("\\.")).hasSize(3);
    }

    @Test
    void getUsernameFromToken_shouldReturnCorrectUsername() {
        String token = jwtTokenProvider.generateAccessToken("john.doe", List.of("USER"));

        String username = jwtTokenProvider.getUsernameFromToken(token);

        assertThat(username).isEqualTo("john.doe");
    }

    @Test
    void validateToken_shouldReturnTrueForValidToken() {
        String token = jwtTokenProvider.generateAccessToken("testuser", List.of("ADMIN"));

        boolean valid = jwtTokenProvider.validateToken(token);

        assertThat(valid).isTrue();
    }

    @Test
    void validateToken_shouldReturnFalseForInvalidToken() {
        boolean valid = jwtTokenProvider.validateToken("invalid.token.here");

        assertThat(valid).isFalse();
    }

    @Test
    void validateToken_shouldReturnFalseForTamperedToken() {
        String token = jwtTokenProvider.generateAccessToken("testuser", List.of("ADMIN"));
        String tampered = token.substring(0, token.length() - 5) + "XXXXX";

        boolean valid = jwtTokenProvider.validateToken(tampered);

        assertThat(valid).isFalse();
    }

    @Test
    void getRolesFromToken_shouldReturnCorrectRoles() {
        String token = jwtTokenProvider.generateAccessToken("admin", List.of("ADMIN", "USER"));

        List<String> roles = jwtTokenProvider.getRolesFromToken(token);

        assertThat(roles).containsExactly("ADMIN", "USER");
    }

    @Test
    void generateRefreshToken_shouldReturnValidToken() {
        String refreshToken = jwtTokenProvider.generateRefreshToken("testuser");

        assertThat(refreshToken).isNotNull();
        assertThat(refreshToken).isNotBlank();
        assertThat(jwtTokenProvider.validateToken(refreshToken)).isTrue();
        assertThat(jwtTokenProvider.getUsernameFromToken(refreshToken)).isEqualTo("testuser");
    }
}
