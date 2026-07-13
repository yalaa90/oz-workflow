package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Station;
import com.production.manager.infrastructure.persistence.entity.DepartmentJpa;
import com.production.manager.infrastructure.persistence.entity.StationJpa;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class StationPersistenceMapperImpl implements StationPersistenceMapper {

    @Override
    public Station toDomain(StationJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Station station = new Station();

        station.setDepartmentId( jpaDepartmentId( jpa ) );
        station.setId( jpa.getId() );
        station.setCreatedAt( jpa.getCreatedAt() );
        station.setUpdatedAt( jpa.getUpdatedAt() );
        station.setName( jpa.getName() );
        station.setCode( jpa.getCode() );
        station.setDescription( jpa.getDescription() );
        station.setCapacity( jpa.getCapacity() );
        station.setStatus( jpa.getStatus() );

        return station;
    }

    @Override
    public StationJpa toJpa(Station domain) {
        if ( domain == null ) {
            return null;
        }

        StationJpa.StationJpaBuilder stationJpa = StationJpa.builder();

        stationJpa.name( domain.getName() );
        stationJpa.code( domain.getCode() );
        stationJpa.description( domain.getDescription() );
        stationJpa.capacity( domain.getCapacity() );
        stationJpa.status( domain.getStatus() );

        return stationJpa.build();
    }

    private UUID jpaDepartmentId(StationJpa stationJpa) {
        DepartmentJpa department = stationJpa.getDepartment();
        if ( department == null ) {
            return null;
        }
        return department.getId();
    }
}
