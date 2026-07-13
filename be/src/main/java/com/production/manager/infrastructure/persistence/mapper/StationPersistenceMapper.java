package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Station;
import com.production.manager.infrastructure.persistence.entity.StationJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface StationPersistenceMapper {

    @Mapping(target = "departmentId", source = "department.id")
    Station toDomain(StationJpa jpa);

    @Mapping(target = "department", ignore = true)
    StationJpa toJpa(Station domain);
}
