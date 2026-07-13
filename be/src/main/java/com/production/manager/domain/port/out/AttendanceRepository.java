package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Attendance;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface AttendanceRepository {

    Attendance save(Attendance attendance);

    Optional<Attendance> findById(UUID id);

    List<Attendance> findByWorkerId(UUID workerId);

    Optional<Attendance> findByWorkerIdAndDate(UUID workerId, LocalDate date);

    List<Attendance> findByWorkerIdAndDateBetween(UUID workerId, LocalDate from, LocalDate to);
}
