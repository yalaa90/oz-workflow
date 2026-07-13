package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Shift;
import com.production.manager.infrastructure.persistence.entity.ShiftJpa;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:19+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class ShiftPersistenceMapperImpl implements ShiftPersistenceMapper {

    @Override
    public Shift toDomain(ShiftJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Shift shift = new Shift();

        shift.setId( jpa.getId() );
        shift.setCreatedAt( jpa.getCreatedAt() );
        shift.setUpdatedAt( jpa.getUpdatedAt() );
        shift.setName( jpa.getName() );
        shift.setStartTime( jpa.getStartTime() );
        shift.setEndTime( jpa.getEndTime() );
        shift.setActive( jpa.isActive() );

        return shift;
    }

    @Override
    public ShiftJpa toJpa(Shift domain) {
        if ( domain == null ) {
            return null;
        }

        ShiftJpa.ShiftJpaBuilder shiftJpa = ShiftJpa.builder();

        shiftJpa.name( domain.getName() );
        shiftJpa.startTime( domain.getStartTime() );
        shiftJpa.endTime( domain.getEndTime() );

        return shiftJpa.build();
    }
}
