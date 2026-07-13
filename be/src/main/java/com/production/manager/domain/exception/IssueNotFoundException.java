package com.production.manager.domain.exception;

public class IssueNotFoundException extends DomainException {

    public IssueNotFoundException(String message) {
        super(message);
    }
}
