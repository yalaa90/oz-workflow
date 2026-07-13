package com.production.manager.domain.exception;

import java.util.UUID;

public class QualityInspectionNotFoundException extends RuntimeException {

    public QualityInspectionNotFoundException(UUID id) {
        super("Quality inspection not found with id: " + id);
    }

    public QualityInspectionNotFoundException(String message) {
        super(message);
    }
}
