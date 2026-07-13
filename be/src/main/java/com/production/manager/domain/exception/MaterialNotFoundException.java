package com.production.manager.domain.exception;

import java.util.UUID;

public class MaterialNotFoundException extends RuntimeException {

    public MaterialNotFoundException(UUID id) {
        super("Material not found with id: " + id);
    }

    public MaterialNotFoundException(String message) {
        super(message);
    }
}
