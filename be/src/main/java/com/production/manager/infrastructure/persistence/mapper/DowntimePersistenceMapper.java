package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Downtime;
import com.production.manager.infrastructure.persistence.entity.DowntimeJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface DowntimePersistenceMapper {

    @Mapping(target = "machineId", source = "machine.id")
    @Mapping(target = "workOrderId", source = "workOrder.id")
    Downtime toDomain(DowntimeJpa jpa);

    @Mapping(target = "machine", ignore = true)
    @Mapping(target = "workOrder", ignore = true)
    DowntimeJpa toJpa(Downtime domain);
}
