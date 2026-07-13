package com.production.manager.application.mapper;

import com.production.manager.application.dto.response.ShiftResponse;
import com.production.manager.domain.model.Shift;
import java.time.LocalTime;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class ShiftMapperImpl implements ShiftMapper {

    @Override
    public ShiftResponse toResponse(Shift shift) {
        if ( shift == null ) {
            return null;
        }

        UUID id = null;
        String name = null;
        LocalTime startTime = null;
        LocalTime endTime = null;

        id = shift.getId();
        name = shift.getName();
        startTime = shift.getStartTime();
        endTime = shift.getEndTime();

        boolean isActive = false;

        ShiftResponse shiftResponse = new ShiftResponse( id, name, startTime, endTime, isActive );

        return shiftResponse;
    }
}
