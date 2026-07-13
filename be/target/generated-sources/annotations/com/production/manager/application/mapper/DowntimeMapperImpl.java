package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.RecordDowntimeRequest;
import com.production.manager.application.dto.response.DowntimeResponse;
import com.production.manager.domain.model.Downtime;
import com.production.manager.domain.model.DowntimeReason;
import com.production.manager.domain.model.DowntimeSeverity;
import java.time.LocalDateTime;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class DowntimeMapperImpl implements DowntimeMapper {

    @Override
    public Downtime toEntity(RecordDowntimeRequest request) {
        if ( request == null ) {
            return null;
        }

        Downtime downtime = createEntity();

        downtime.setMachineId( request.machineId() );
        downtime.setStartTime( request.startTime() );
        downtime.setReason( request.reason() );
        downtime.setDescription( request.description() );
        downtime.setSeverity( request.severity() );

        return downtime;
    }

    @Override
    public DowntimeResponse toResponse(Downtime downtime) {
        if ( downtime == null ) {
            return null;
        }

        UUID id = null;
        UUID machineId = null;
        LocalDateTime startTime = null;
        LocalDateTime endTime = null;
        DowntimeReason reason = null;
        String description = null;
        DowntimeSeverity severity = null;
        Integer durationMinutes = null;
        UUID workOrderId = null;

        id = downtime.getId();
        machineId = downtime.getMachineId();
        startTime = downtime.getStartTime();
        endTime = downtime.getEndTime();
        reason = downtime.getReason();
        description = downtime.getDescription();
        severity = downtime.getSeverity();
        durationMinutes = downtime.getDurationMinutes();
        workOrderId = downtime.getWorkOrderId();

        String machineName = null;

        DowntimeResponse downtimeResponse = new DowntimeResponse( id, machineId, machineName, startTime, endTime, reason, description, severity, durationMinutes, workOrderId );

        return downtimeResponse;
    }
}
