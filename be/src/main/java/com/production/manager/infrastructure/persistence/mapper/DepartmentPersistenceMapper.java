package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Department;
import com.production.manager.infrastructure.persistence.entity.DepartmentJpa;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface DepartmentPersistenceMapper {

    Department toDomain(DepartmentJpa jpa);

    DepartmentJpa toJpa(Department domain);
}
