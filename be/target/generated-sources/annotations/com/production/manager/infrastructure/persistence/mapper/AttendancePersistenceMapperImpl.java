package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Attendance;
import com.production.manager.infrastructure.persistence.entity.AttendanceJpa;
import com.production.manager.infrastructure.persistence.entity.ShiftJpa;
import com.production.manager.infrastructure.persistence.entity.WorkerJpa;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class AttendancePersistenceMapperImpl implements AttendancePersistenceMapper {

    @Override
    public Attendance toDomain(AttendanceJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Attendance attendance = new Attendance();

        attendance.setWorkerId( jpaWorkerId( jpa ) );
        attendance.setShiftId( jpaShiftId( jpa ) );
        attendance.setId( jpa.getId() );
        attendance.setCreatedAt( jpa.getCreatedAt() );
        attendance.setUpdatedAt( jpa.getUpdatedAt() );
        attendance.setDate( jpa.getDate() );
        attendance.setStatus( jpa.getStatus() );
        attendance.setClockIn( jpa.getClockIn() );
        attendance.setClockOut( jpa.getClockOut() );
        attendance.setNotes( jpa.getNotes() );

        return attendance;
    }

    @Override
    public AttendanceJpa toJpa(Attendance domain) {
        if ( domain == null ) {
            return null;
        }

        AttendanceJpa.AttendanceJpaBuilder attendanceJpa = AttendanceJpa.builder();

        attendanceJpa.date( domain.getDate() );
        attendanceJpa.status( domain.getStatus() );
        attendanceJpa.clockIn( domain.getClockIn() );
        attendanceJpa.clockOut( domain.getClockOut() );
        attendanceJpa.notes( domain.getNotes() );

        return attendanceJpa.build();
    }

    private UUID jpaWorkerId(AttendanceJpa attendanceJpa) {
        WorkerJpa worker = attendanceJpa.getWorker();
        if ( worker == null ) {
            return null;
        }
        return worker.getId();
    }

    private UUID jpaShiftId(AttendanceJpa attendanceJpa) {
        ShiftJpa shift = attendanceJpa.getShift();
        if ( shift == null ) {
            return null;
        }
        return shift.getId();
    }
}
