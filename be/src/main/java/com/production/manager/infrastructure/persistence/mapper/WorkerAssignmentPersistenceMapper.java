package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.WorkerAssignment;
import com.production.manager.infrastructure.persistence.entity.WorkerAssignmentJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface WorkerAssignmentPersistenceMapper {

    @Mapping(target = "workerId", source = "worker.id")
    @Mapping(target = "workOrderId", source = "workOrder.id")
    @Mapping(target = "operationId", source = "operation.id")
    WorkerAssignment toDomain(WorkerAssignmentJpa jpa);

    @Mapping(target = "worker", ignore = true)
    @Mapping(target = "workOrder", ignore = true)
    @Mapping(target = "operation", ignore = true)
    WorkerAssignmentJpa toJpa(WorkerAssignment domain);
}
