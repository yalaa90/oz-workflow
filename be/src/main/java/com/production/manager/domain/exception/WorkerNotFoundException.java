package com.production.manager.domain.exception;

import java.util.UUID;

public class WorkerNotFoundException extends RuntimeException {

    public WorkerNotFoundException(UUID id) {
        super("Worker not found with id: " + id);
    }

    public WorkerNotFoundException(String message) {
        super(message);
    }
}
