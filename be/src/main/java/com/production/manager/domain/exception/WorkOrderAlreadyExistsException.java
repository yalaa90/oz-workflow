package com.production.manager.domain.exception;

public class WorkOrderAlreadyExistsException extends RuntimeException {

    public WorkOrderAlreadyExistsException(String orderNumber) {
        super("Work order already exists with order number: " + orderNumber);
    }
}
