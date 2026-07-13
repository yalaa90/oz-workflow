package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.OperationExecution;
import com.production.manager.infrastructure.persistence.entity.OperationExecutionJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface OperationExecutionPersistenceMapper {

    @Mapping(target = "operationId", source = "operation.id")
    @Mapping(target = "workerId", source = "worker.id")
    @Mapping(target = "machineId", source = "machine.id")
    OperationExecution toDomain(OperationExecutionJpa jpa);

    @Mapping(target = "operation", ignore = true)
    @Mapping(target = "worker", ignore = true)
    @Mapping(target = "machine", ignore = true)
    OperationExecutionJpa toJpa(OperationExecution domain);
}
