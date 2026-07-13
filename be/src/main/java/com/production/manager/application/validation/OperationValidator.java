package com.production.manager.application.validation;

import com.production.manager.domain.exception.InvalidWorkOrderStateException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.util.List;

@Slf4j
@Component
public class OperationValidator {

    public void validateSequenceNumbers(List<Integer> sequenceNumbers) {
        if (sequenceNumbers == null || sequenceNumbers.isEmpty()) {
            return;
        }

        long uniqueCount = sequenceNumbers.stream().distinct().count();
        if (uniqueCount != sequenceNumbers.size()) {
            throw new InvalidWorkOrderStateException("Operation sequence numbers must be unique within a work order");
        }

        boolean hasNonPositive = sequenceNumbers.stream()
                .anyMatch(num -> num == null || num <= 0);
        if (hasNonPositive) {
            throw new InvalidWorkOrderStateException("Operation sequence numbers must be positive integers");
        }
    }

    public void validateSequenceNumber(int sequenceNumber, List<Integer> existingSequenceNumbers) {
        if (sequenceNumber <= 0) {
            throw new InvalidWorkOrderStateException("Operation sequence number must be a positive integer");
        }

        if (existingSequenceNumbers != null && existingSequenceNumbers.contains(sequenceNumber)) {
            throw new InvalidWorkOrderStateException(
                    "Operation sequence number " + sequenceNumber + " already exists in this work order");
        }
    }
}
