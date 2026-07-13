package com.production.manager.infrastructure.security;

import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class CustomUserDetailsService implements UserDetailsService {

    private static final BCryptPasswordEncoder ENCODER = new BCryptPasswordEncoder();

    private static final Map<String, SecurityUser> IN_MEMORY_USERS;

    static {
        String encodedPassword = ENCODER.encode("password");
        IN_MEMORY_USERS = Map.of(
                "admin", new SecurityUser("admin", encodedPassword, List.of("ADMIN")),
                "manager", new SecurityUser("manager", encodedPassword, List.of("PRODUCTION_MANAGER")),
                "engineer", new SecurityUser("engineer", encodedPassword, List.of("ENGINEER")),
                "supervisor", new SecurityUser("supervisor", encodedPassword, List.of("SUPERVISOR")),
                "worker", new SecurityUser("worker", encodedPassword, List.of("WORKER")),
                "quality", new SecurityUser("quality", encodedPassword, List.of("QUALITY_INSPECTOR"))
        );
    }

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        SecurityUser user = IN_MEMORY_USERS.get(username);
        if (user == null) {
            throw new UsernameNotFoundException("User not found: " + username);
        }
        return user;
    }
}
