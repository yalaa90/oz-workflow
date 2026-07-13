package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateAttendanceRequest;
import com.production.manager.application.dto.response.AttendanceResponse;
import com.production.manager.domain.model.Attendance;
import com.production.manager.domain.model.AttendanceStatus;
import java.time.LocalDate;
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
public class AttendanceMapperImpl implements AttendanceMapper {

    @Override
    public Attendance toEntity(CreateAttendanceRequest request) {
        if ( request == null ) {
            return null;
        }

        Attendance attendance = createEntity();

        attendance.setWorkerId( request.workerId() );
        attendance.setStatus( request.status() );
        attendance.setNotes( request.notes() );

        return attendance;
    }

    @Override
    public AttendanceResponse toResponse(Attendance attendance) {
        if ( attendance == null ) {
            return null;
        }

        UUID id = null;
        UUID workerId = null;
        LocalDate date = null;
        UUID shiftId = null;
        AttendanceStatus status = null;
        LocalDateTime clockIn = null;
        LocalDateTime clockOut = null;
        String notes = null;

        id = attendance.getId();
        workerId = attendance.getWorkerId();
        date = attendance.getDate();
        shiftId = attendance.getShiftId();
        status = attendance.getStatus();
        clockIn = attendance.getClockIn();
        clockOut = attendance.getClockOut();
        notes = attendance.getNotes();

        String shiftName = null;

        AttendanceResponse attendanceResponse = new AttendanceResponse( id, workerId, date, shiftId, shiftName, status, clockIn, clockOut, notes );

        return attendanceResponse;
    }
}
