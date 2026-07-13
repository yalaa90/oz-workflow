package com.production.manager.application.service;

import com.production.manager.application.dto.request.CreateAttendanceRequest;
import com.production.manager.application.dto.response.AttendanceResponse;
import com.production.manager.application.mapper.AttendanceMapper;
import com.production.manager.domain.exception.AttendanceNotFoundException;
import com.production.manager.domain.model.Attendance;
import com.production.manager.domain.model.AttendanceStatus;
import com.production.manager.domain.port.out.AttendanceRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class AttendanceService {

    private final AttendanceRepository attendanceRepository;
    private final AttendanceMapper attendanceMapper;

    @Transactional
    public AttendanceResponse clockIn(CreateAttendanceRequest request) {
        LocalDate today = LocalDate.now();
        return attendanceRepository.findByWorkerIdAndDate(request.workerId(), today)
                .map(existing -> {
                    if (existing.getStatus() == AttendanceStatus.ABSENT || existing.getStatus() == AttendanceStatus.ON_LEAVE) {
                        existing.setStatus(request.status());
                        existing.setClockIn(LocalDateTime.now());
                        if (request.notes() != null) {
                            existing.setNotes(request.notes());
                        }
                        Attendance saved = attendanceRepository.save(existing);
                        return attendanceMapper.toResponse(saved);
                    }
                    return attendanceMapper.toResponse(existing);
                })
                .orElseGet(() -> {
                    Attendance attendance = attendanceMapper.toEntity(request);
                    attendance.setDate(today);
                    attendance.setClockIn(LocalDateTime.now());
                    Attendance saved = attendanceRepository.save(attendance);
                    return attendanceMapper.toResponse(saved);
                });
    }

    @Transactional
    public AttendanceResponse clockOut(UUID workerId) {
        LocalDate today = LocalDate.now();
        Attendance attendance = attendanceRepository.findByWorkerIdAndDate(workerId, today)
                .orElseThrow(() -> new AttendanceNotFoundException("No attendance record for today: " + workerId));
        attendance.setClockOut(LocalDateTime.now());
        Attendance saved = attendanceRepository.save(attendance);
        return attendanceMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public AttendanceResponse getTodayAttendance(UUID workerId) {
        return attendanceRepository.findByWorkerIdAndDate(workerId, LocalDate.now())
                .map(attendanceMapper::toResponse)
                .orElse(null);
    }

    @Transactional(readOnly = true)
    public List<AttendanceResponse> getAttendanceHistory(UUID workerId, LocalDate from, LocalDate to) {
        return attendanceRepository.findByWorkerIdAndDateBetween(workerId, from, to).stream()
                .map(attendanceMapper::toResponse)
                .toList();
    }
}
