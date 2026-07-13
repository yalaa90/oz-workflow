package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Attendance;
import com.production.manager.domain.port.out.AttendanceRepository;
import com.production.manager.infrastructure.persistence.mapper.AttendancePersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.AttendanceJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class AttendanceRepositoryAdapter implements AttendanceRepository {

    private final AttendanceJpaRepository jpaRepository;
    private final AttendancePersistenceMapper mapper;

    @Override
    public Attendance save(Attendance attendance) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(attendance)));
    }

    @Override
    public Optional<Attendance> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<Attendance> findByWorkerId(UUID workerId) {
        return jpaRepository.findByWorker_Id(workerId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public Optional<Attendance> findByWorkerIdAndDate(UUID workerId, LocalDate date) {
        return jpaRepository.findByWorker_IdAndDate(workerId, date).map(mapper::toDomain);
    }

    @Override
    public List<Attendance> findByWorkerIdAndDateBetween(UUID workerId, LocalDate from, LocalDate to) {
        return jpaRepository.findByWorker_IdAndDateBetween(workerId, from, to).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
