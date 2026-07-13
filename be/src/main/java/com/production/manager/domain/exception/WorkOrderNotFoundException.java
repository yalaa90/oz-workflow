package com.production.manager.domain.exception;

import java.util.UUID;

public class WorkOrderNotFoundException extends RuntimeException {

    public WorkOrderNotFoundException(UUID id) {
        super("Work order not found with id: " + id);
    }

    public WorkOrderNotFoundException(String message) {
        super(message);
    }
}
