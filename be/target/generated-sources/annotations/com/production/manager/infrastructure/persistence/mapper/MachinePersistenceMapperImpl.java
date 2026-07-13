package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Machine;
import com.production.manager.infrastructure.persistence.entity.DepartmentJpa;
import com.production.manager.infrastructure.persistence.entity.MachineJpa;
import com.production.manager.infrastructure.persistence.entity.StationJpa;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:19+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class MachinePersistenceMapperImpl implements MachinePersistenceMapper {

    @Override
    public Machine toDomain(MachineJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Machine machine = new Machine();

        machine.setStationId( jpaStationId( jpa ) );
        machine.setDepartmentId( jpaDepartmentId( jpa ) );
        machine.setId( jpa.getId() );
        machine.setCreatedAt( jpa.getCreatedAt() );
        machine.setUpdatedAt( jpa.getUpdatedAt() );
        machine.setName( jpa.getName() );
        machine.setCode( jpa.getCode() );
        machine.setDescription( jpa.getDescription() );
        machine.setMachineType( jpa.getMachineType() );
        machine.setStatus( jpa.getStatus() );
        machine.setAvailable( jpa.isAvailable() );
        machine.setLastMaintenanceDate( jpa.getLastMaintenanceDate() );
        machine.setNextMaintenanceDate( jpa.getNextMaintenanceDate() );
        machine.setTotalOperatingHours( jpa.getTotalOperatingHours() );
        machine.setOee( jpa.getOee() );

        return machine;
    }

    @Override
    public MachineJpa toJpa(Machine domain) {
        if ( domain == null ) {
            return null;
        }

        MachineJpa.MachineJpaBuilder machineJpa = MachineJpa.builder();

        machineJpa.name( domain.getName() );
        machineJpa.code( domain.getCode() );
        machineJpa.description( domain.getDescription() );
        machineJpa.machineType( domain.getMachineType() );
        machineJpa.status( domain.getStatus() );
        machineJpa.lastMaintenanceDate( domain.getLastMaintenanceDate() );
        machineJpa.nextMaintenanceDate( domain.getNextMaintenanceDate() );
        machineJpa.totalOperatingHours( domain.getTotalOperatingHours() );
        machineJpa.oee( domain.getOee() );

        return machineJpa.build();
    }

    private UUID jpaStationId(MachineJpa machineJpa) {
        StationJpa station = machineJpa.getStation();
        if ( station == null ) {
            return null;
        }
        return station.getId();
    }

    private UUID jpaDepartmentId(MachineJpa machineJpa) {
        DepartmentJpa department = machineJpa.getDepartment();
        if ( department == null ) {
            return null;
        }
        return department.getId();
    }
}
