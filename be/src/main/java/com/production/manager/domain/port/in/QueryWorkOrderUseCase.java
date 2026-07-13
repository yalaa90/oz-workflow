package com.production.manager.domain.port.in;

import com.production.manager.domain.model.WorkOrder;
import com.production.manager.domain.model.WorkOrderStatus;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface QueryWorkOrderUseCase {

    Optional<WorkOrder> findById(UUID id);

    Page<WorkOrder> findAll(Pageable pageable);

    List<WorkOrder> findByStatus(WorkOrderStatus status);

    List<WorkOrder> findByDepartment(UUID departmentId);

    List<WorkOrder> findByDateRange(LocalDateTime start, LocalDateTime end);
}
