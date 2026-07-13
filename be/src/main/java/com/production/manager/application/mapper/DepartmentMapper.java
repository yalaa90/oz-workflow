package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateDepartmentRequest;
import com.production.manager.application.dto.response.DepartmentResponse;
import com.production.manager.domain.model.Department;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface DepartmentMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "active", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    Department toEntity(CreateDepartmentRequest request);

    DepartmentResponse toResponse(Department department);

    @ObjectFactory
    default Department createEntity() {
        return new Department();
    }
}
