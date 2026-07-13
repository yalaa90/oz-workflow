package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.ActualProduction;
import com.production.manager.infrastructure.persistence.entity.ActualProductionJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface ActualProductionPersistenceMapper {

    @Mapping(target = "workOrderId", source = "workOrder.id")
    @Mapping(target = "operationId", source = "operation.id")
    @Mapping(target = "shiftId", source = "shift.id")
    @Mapping(target = "workerId", source = "worker.id")
    @Mapping(target = "machineId", source = "machine.id")
    ActualProduction toDomain(ActualProductionJpa jpa);

    @Mapping(target = "workOrder", ignore = true)
    @Mapping(target = "operation", ignore = true)
    @Mapping(target = "shift", ignore = true)
    @Mapping(target = "worker", ignore = true)
    @Mapping(target = "machine", ignore = true)
    ActualProductionJpa toJpa(ActualProduction domain);
}
