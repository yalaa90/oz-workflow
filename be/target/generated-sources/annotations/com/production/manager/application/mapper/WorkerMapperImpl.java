package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateWorkerRequest;
import com.production.manager.application.dto.request.UpdateWorkerRequest;
import com.production.manager.application.dto.response.WorkerResponse;
import com.production.manager.domain.model.Worker;
import com.production.manager.domain.model.WorkerRole;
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
public class WorkerMapperImpl implements WorkerMapper {

    @Override
    public Worker toEntity(CreateWorkerRequest request) {
        if ( request == null ) {
            return null;
        }

        Worker worker = createEntity();

        worker.setEmployeeId( request.employeeId() );
        worker.setFirstName( request.firstName() );
        worker.setLastName( request.lastName() );
        worker.setEmail( request.email() );
        worker.setDepartmentId( request.departmentId() );
        worker.setRole( request.role() );
        worker.setShiftId( request.shiftId() );
        List<String> list = request.skills();
        if ( list != null ) {
            worker.setSkills( new ArrayList<String>( list ) );
        }

        return worker;
    }

    @Override
    public WorkerResponse toResponse(Worker worker) {
        if ( worker == null ) {
            return null;
        }

        UUID id = null;
        String employeeId = null;
        String firstName = null;
        String lastName = null;
        String email = null;
        UUID departmentId = null;
        WorkerRole role = null;
        UUID shiftId = null;
        List<String> skills = null;

        id = worker.getId();
        employeeId = worker.getEmployeeId();
        firstName = worker.getFirstName();
        lastName = worker.getLastName();
        email = worker.getEmail();
        departmentId = worker.getDepartmentId();
        role = worker.getRole();
        shiftId = worker.getShiftId();
        List<String> list = worker.getSkills();
        if ( list != null ) {
            skills = new ArrayList<String>( list );
        }

        String departmentName = null;
        String shiftName = null;
        boolean isActive = false;

        WorkerResponse workerResponse = new WorkerResponse( id, employeeId, firstName, lastName, email, departmentId, departmentName, role, shiftId, shiftName, skills, isActive );

        return workerResponse;
    }

    @Override
    public void toEntity(UpdateWorkerRequest request, Worker worker) {
        if ( request == null ) {
            return;
        }

        if ( request.firstName() != null ) {
            worker.setFirstName( request.firstName() );
        }
        if ( request.lastName() != null ) {
            worker.setLastName( request.lastName() );
        }
        if ( request.email() != null ) {
            worker.setEmail( request.email() );
        }
        if ( request.departmentId() != null ) {
            worker.setDepartmentId( request.departmentId() );
        }
        if ( request.role() != null ) {
            worker.setRole( request.role() );
        }
        if ( request.shiftId() != null ) {
            worker.setShiftId( request.shiftId() );
        }
        if ( worker.getSkills() != null ) {
            List<String> list = request.skills();
            if ( list != null ) {
                worker.getSkills().clear();
                worker.getSkills().addAll( list );
            }
        }
        else {
            List<String> list = request.skills();
            if ( list != null ) {
                worker.setSkills( new ArrayList<String>( list ) );
            }
        }
    }
}
