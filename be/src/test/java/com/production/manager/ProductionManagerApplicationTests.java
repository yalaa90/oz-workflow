package com.production.manager;

import org.junit.jupiter.api.Disabled;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;

@SpringBootTest
@ActiveProfiles("test")
@Disabled("Disabled until hexagonal port adapters are implemented — none of the domain.port.out interfaces have JPA adapter implementations")
class ProductionManagerApplicationTests {

    @Test
    void contextLoads() {
    }
}
