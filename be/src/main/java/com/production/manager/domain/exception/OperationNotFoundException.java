package com.production.manager.domain.exception;

import java.util.UUID;

public class OperationNotFoundException extends RuntimeException {

    public OperationNotFoundException(UUID id) {
        super("Operation not found with id: " + id);
    }

    public OperationNotFoundException(String message) {
        super(message);
    }
}
