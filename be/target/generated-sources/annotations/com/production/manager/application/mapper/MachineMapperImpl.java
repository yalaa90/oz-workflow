package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateMachineRequest;
import com.production.manager.application.dto.request.UpdateMachineRequest;
import com.production.manager.application.dto.response.MachineResponse;
import com.production.manager.domain.model.Machine;
import com.production.manager.domain.model.MachineStatus;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:17+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class MachineMapperImpl implements MachineMapper {

    @Override
    public Machine toEntity(CreateMachineRequest request) {
        if ( request == null ) {
            return null;
        }

        Machine machine = createEntity();

        machine.setName( request.name() );
        machine.setCode( request.code() );
        machine.setDescription( request.description() );
        machine.setMachineType( request.machineType() );
        machine.setStationId( request.stationId() );
        machine.setDepartmentId( request.departmentId() );

        return machine;
    }

    @Override
    public MachineResponse toResponse(Machine machine) {
        if ( machine == null ) {
            return null;
        }

        UUID id = null;
        String name = null;
        String code = null;
        String description = null;
        String machineType = null;
        UUID stationId = null;
        UUID departmentId = null;
        MachineStatus status = null;
        LocalDateTime lastMaintenanceDate = null;
        LocalDateTime nextMaintenanceDate = null;
        BigDecimal totalOperatingHours = null;
        BigDecimal oee = null;

        id = machine.getId();
        name = machine.getName();
        code = machine.getCode();
        description = machine.getDescription();
        machineType = machine.getMachineType();
        stationId = machine.getStationId();
        departmentId = machine.getDepartmentId();
        status = machine.getStatus();
        lastMaintenanceDate = machine.getLastMaintenanceDate();
        nextMaintenanceDate = machine.getNextMaintenanceDate();
        totalOperatingHours = machine.getTotalOperatingHours();
        oee = machine.getOee();

        String stationName = null;
        String departmentName = null;
        boolean isAvailable = false;

        MachineResponse machineResponse = new MachineResponse( id, name, code, description, machineType, stationId, stationName, departmentId, departmentName, status, isAvailable, lastMaintenanceDate, nextMaintenanceDate, totalOperatingHours, oee );

        return machineResponse;
    }

    @Override
    public void toEntity(UpdateMachineRequest request, Machine machine) {
        if ( request == null ) {
            return;
        }

        if ( request.name() != null ) {
            machine.setName( request.name() );
        }
        if ( request.code() != null ) {
            machine.setCode( request.code() );
        }
        if ( request.description() != null ) {
            machine.setDescription( request.description() );
        }
        if ( request.machineType() != null ) {
            machine.setMachineType( request.machineType() );
        }
        if ( request.stationId() != null ) {
            machine.setStationId( request.stationId() );
        }
        if ( request.departmentId() != null ) {
            machine.setDepartmentId( request.departmentId() );
        }
    }
}
