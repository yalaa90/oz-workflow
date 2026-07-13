package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Downtime;
import com.production.manager.infrastructure.persistence.entity.DowntimeJpa;
import com.production.manager.infrastructure.persistence.entity.MachineJpa;
import com.production.manager.infrastructure.persistence.entity.WorkOrderJpa;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:19+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class DowntimePersistenceMapperImpl implements DowntimePersistenceMapper {

    @Override
    public Downtime toDomain(DowntimeJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Downtime downtime = new Downtime();

        downtime.setMachineId( jpaMachineId( jpa ) );
        downtime.setWorkOrderId( jpaWorkOrderId( jpa ) );
        downtime.setId( jpa.getId() );
        downtime.setCreatedAt( jpa.getCreatedAt() );
        downtime.setUpdatedAt( jpa.getUpdatedAt() );
        downtime.setStartTime( jpa.getStartTime() );
        downtime.setEndTime( jpa.getEndTime() );
        downtime.setReason( jpa.getReason() );
        downtime.setDescription( jpa.getDescription() );
        downtime.setSeverity( jpa.getSeverity() );
        downtime.setDurationMinutes( jpa.getDurationMinutes() );

        return downtime;
    }

    @Override
    public DowntimeJpa toJpa(Downtime domain) {
        if ( domain == null ) {
            return null;
        }

        DowntimeJpa.DowntimeJpaBuilder downtimeJpa = DowntimeJpa.builder();

        downtimeJpa.startTime( domain.getStartTime() );
        downtimeJpa.endTime( domain.getEndTime() );
        downtimeJpa.reason( domain.getReason() );
        downtimeJpa.description( domain.getDescription() );
        downtimeJpa.severity( domain.getSeverity() );
        downtimeJpa.durationMinutes( domain.getDurationMinutes() );

        return downtimeJpa.build();
    }

    private UUID jpaMachineId(DowntimeJpa downtimeJpa) {
        MachineJpa machine = downtimeJpa.getMachine();
        if ( machine == null ) {
            return null;
        }
        return machine.getId();
    }

    private UUID jpaWorkOrderId(DowntimeJpa downtimeJpa) {
        WorkOrderJpa workOrder = downtimeJpa.getWorkOrder();
        if ( workOrder == null ) {
            return null;
        }
        return workOrder.getId();
    }
}
