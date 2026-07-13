package com.production.manager.domain.port.out;

import com.production.manager.domain.event.DomainEvent;

public interface EventPublisher {

    void publish(DomainEvent event);
}
