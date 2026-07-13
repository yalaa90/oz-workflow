package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateDepartmentRequest;
import com.production.manager.application.dto.response.DepartmentResponse;
import com.production.manager.domain.model.Department;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class DepartmentMapperImpl implements DepartmentMapper {

    @Override
    public Department toEntity(CreateDepartmentRequest request) {
        if ( request == null ) {
            return null;
        }

        Department department = createEntity();

        department.setName( request.name() );
        department.setCode( request.code() );
        department.setDescription( request.description() );
        department.setManagerId( request.managerId() );

        return department;
    }

    @Override
    public DepartmentResponse toResponse(Department department) {
        if ( department == null ) {
            return null;
        }

        UUID id = null;
        String name = null;
        String code = null;
        String description = null;
        UUID managerId = null;

        id = department.getId();
        name = department.getName();
        code = department.getCode();
        description = department.getDescription();
        managerId = department.getManagerId();

        boolean isActive = false;

        DepartmentResponse departmentResponse = new DepartmentResponse( id, name, code, description, managerId, isActive );

        return departmentResponse;
    }
}
