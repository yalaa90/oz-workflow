package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Department;
import com.production.manager.infrastructure.persistence.entity.DepartmentJpa;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class DepartmentPersistenceMapperImpl implements DepartmentPersistenceMapper {

    @Override
    public Department toDomain(DepartmentJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Department department = new Department();

        department.setId( jpa.getId() );
        department.setCreatedAt( jpa.getCreatedAt() );
        department.setUpdatedAt( jpa.getUpdatedAt() );
        department.setName( jpa.getName() );
        department.setCode( jpa.getCode() );
        department.setDescription( jpa.getDescription() );
        department.setManagerId( jpa.getManagerId() );
        department.setActive( jpa.isActive() );

        return department;
    }

    @Override
    public DepartmentJpa toJpa(Department domain) {
        if ( domain == null ) {
            return null;
        }

        DepartmentJpa.DepartmentJpaBuilder departmentJpa = DepartmentJpa.builder();

        departmentJpa.name( domain.getName() );
        departmentJpa.code( domain.getCode() );
        departmentJpa.description( domain.getDescription() );
        departmentJpa.managerId( domain.getManagerId() );

        return departmentJpa.build();
    }
}
