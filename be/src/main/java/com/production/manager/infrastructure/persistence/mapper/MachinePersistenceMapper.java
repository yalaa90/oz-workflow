package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Machine;
import com.production.manager.infrastructure.persistence.entity.MachineJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface MachinePersistenceMapper {

    @Mapping(target = "stationId", source = "station.id")
    @Mapping(target = "departmentId", source = "department.id")
    Machine toDomain(MachineJpa jpa);

    @Mapping(target = "station", ignore = true)
    @Mapping(target = "department", ignore = true)
    MachineJpa toJpa(Machine domain);
}
