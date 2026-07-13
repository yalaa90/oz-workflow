package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Operation;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface OperationRepository {

    Operation save(Operation operation);

    Optional<Operation> findById(UUID id);

    List<Operation> findByWorkOrderId(UUID workOrderId);

    List<Operation> findByWorkOrderIdOrderBySequenceNumber(UUID workOrderId);

    void deleteByWorkOrderId(UUID workOrderId);
}
