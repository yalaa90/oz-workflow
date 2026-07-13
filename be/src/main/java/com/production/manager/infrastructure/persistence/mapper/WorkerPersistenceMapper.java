package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Worker;
import com.production.manager.infrastructure.persistence.entity.WorkerJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface WorkerPersistenceMapper {

    @Mapping(target = "departmentId", source = "department.id")
    @Mapping(target = "shiftId", source = "shift.id")
    Worker toDomain(WorkerJpa jpa);

    @Mapping(target = "department", ignore = true)
    @Mapping(target = "shift", ignore = true)
    WorkerJpa toJpa(Worker domain);
}
