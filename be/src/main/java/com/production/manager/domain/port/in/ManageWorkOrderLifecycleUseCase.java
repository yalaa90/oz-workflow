package com.production.manager.domain.port.in;

import com.production.manager.domain.model.WorkOrder;

import java.util.UUID;

public interface ManageWorkOrderLifecycleUseCase {

    WorkOrder startWorkOrder(UUID id, UUID startedBy);

    WorkOrder completeWorkOrder(UUID id, UUID completedBy);

    WorkOrder cancelWorkOrder(UUID id, String reason);

    WorkOrder holdWorkOrder(UUID id, String reason);
}
