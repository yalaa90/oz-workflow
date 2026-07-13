package com.production.manager.domain.exception;

import java.util.UUID;

public class MachineNotFoundException extends RuntimeException {

    public MachineNotFoundException(UUID id) {
        super("Machine not found with id: " + id);
    }

    public MachineNotFoundException(String message) {
        super(message);
    }
}
