package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Worker;
import com.production.manager.infrastructure.persistence.entity.DepartmentJpa;
import com.production.manager.infrastructure.persistence.entity.ShiftJpa;
import com.production.manager.infrastructure.persistence.entity.WorkerJpa;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class WorkerPersistenceMapperImpl implements WorkerPersistenceMapper {

    @Override
    public Worker toDomain(WorkerJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Worker worker = new Worker();

        worker.setDepartmentId( jpaDepartmentId( jpa ) );
        worker.setShiftId( jpaShiftId( jpa ) );
        worker.setId( jpa.getId() );
        worker.setCreatedAt( jpa.getCreatedAt() );
        worker.setUpdatedAt( jpa.getUpdatedAt() );
        worker.setEmployeeId( jpa.getEmployeeId() );
        worker.setFirstName( jpa.getFirstName() );
        worker.setLastName( jpa.getLastName() );
        worker.setEmail( jpa.getEmail() );
        worker.setRole( jpa.getRole() );
        List<String> list = jpa.getSkills();
        if ( list != null ) {
            worker.setSkills( new ArrayList<String>( list ) );
        }
        worker.setActive( jpa.isActive() );

        return worker;
    }

    @Override
    public WorkerJpa toJpa(Worker domain) {
        if ( domain == null ) {
            return null;
        }

        WorkerJpa.WorkerJpaBuilder workerJpa = WorkerJpa.builder();

        workerJpa.employeeId( domain.getEmployeeId() );
        workerJpa.firstName( domain.getFirstName() );
        workerJpa.lastName( domain.getLastName() );
        workerJpa.email( domain.getEmail() );
        workerJpa.role( domain.getRole() );
        List<String> list = domain.getSkills();
        if ( list != null ) {
            workerJpa.skills( new ArrayList<String>( list ) );
        }

        return workerJpa.build();
    }

    private UUID jpaDepartmentId(WorkerJpa workerJpa) {
        DepartmentJpa department = workerJpa.getDepartment();
        if ( department == null ) {
            return null;
        }
        return department.getId();
    }

    private UUID jpaShiftId(WorkerJpa workerJpa) {
        ShiftJpa shift = workerJpa.getShift();
        if ( shift == null ) {
            return null;
        }
        return shift.getId();
    }
}
