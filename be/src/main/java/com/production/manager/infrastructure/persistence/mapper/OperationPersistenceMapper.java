package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Operation;
import com.production.manager.infrastructure.persistence.entity.OperationJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface OperationPersistenceMapper {

    @Mapping(target = "workOrderId", source = "workOrder.id")
    @Mapping(target = "machineId", source = "machine.id")
    @Mapping(target = "workerId", source = "worker.id")
    Operation toDomain(OperationJpa jpa);

    @Mapping(target = "workOrder", ignore = true)
    @Mapping(target = "machine", ignore = true)
    @Mapping(target = "worker", ignore = true)
    @Mapping(target = "executions", ignore = true)
    OperationJpa toJpa(Operation domain);
}
