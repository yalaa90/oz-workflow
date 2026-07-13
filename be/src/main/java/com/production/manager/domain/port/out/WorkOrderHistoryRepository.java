package com.production.manager.domain.port.out;

import com.production.manager.domain.model.WorkOrderHistory;

import java.util.List;
import java.util.UUID;

public interface WorkOrderHistoryRepository {

    WorkOrderHistory save(WorkOrderHistory workOrderHistory);

    List<WorkOrderHistory> findByWorkOrderIdOrderByChangedAtDesc(UUID workOrderId);
}
