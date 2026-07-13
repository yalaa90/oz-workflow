package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateStationRequest;
import com.production.manager.application.dto.response.StationResponse;
import com.production.manager.domain.model.Station;
import com.production.manager.domain.model.StationStatus;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:19+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class StationMapperImpl implements StationMapper {

    @Override
    public Station toEntity(CreateStationRequest request) {
        if ( request == null ) {
            return null;
        }

        Station station = createEntity();

        station.setName( request.name() );
        station.setCode( request.code() );
        station.setDescription( request.description() );
        station.setDepartmentId( request.departmentId() );
        station.setCapacity( request.capacity() );

        return station;
    }

    @Override
    public StationResponse toResponse(Station station) {
        if ( station == null ) {
            return null;
        }

        UUID id = null;
        String name = null;
        String code = null;
        String description = null;
        UUID departmentId = null;
        Integer capacity = null;
        StationStatus status = null;

        id = station.getId();
        name = station.getName();
        code = station.getCode();
        description = station.getDescription();
        departmentId = station.getDepartmentId();
        capacity = station.getCapacity();
        status = station.getStatus();

        StationResponse stationResponse = new StationResponse( id, name, code, description, departmentId, capacity, status );

        return stationResponse;
    }
}
