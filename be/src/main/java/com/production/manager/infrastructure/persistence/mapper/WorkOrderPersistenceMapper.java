package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.WorkOrder;
import com.production.manager.infrastructure.persistence.entity.WorkOrderJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface WorkOrderPersistenceMapper {

    @Mapping(target = "departmentId", source = "department.id")
    @Mapping(target = "stationId", source = "station.id")
    @Mapping(target = "supervisorId", source = "supervisor.id")
    @Mapping(target = "materialId", source = "material.id")
    WorkOrder toDomain(WorkOrderJpa jpa);

    @Mapping(target = "department", ignore = true)
    @Mapping(target = "station", ignore = true)
    @Mapping(target = "supervisor", ignore = true)
    @Mapping(target = "material", ignore = true)
    @Mapping(target = "operations", ignore = true)
    @Mapping(target = "comments", ignore = true)
    @Mapping(target = "attachments", ignore = true)
    WorkOrderJpa toJpa(WorkOrder domain);
}
