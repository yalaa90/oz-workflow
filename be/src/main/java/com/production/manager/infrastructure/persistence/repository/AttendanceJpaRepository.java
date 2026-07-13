package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.AttendanceJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface AttendanceJpaRepository extends JpaRepository<AttendanceJpa, UUID> {

    List<AttendanceJpa> findByWorker_Id(UUID workerId);

    Optional<AttendanceJpa> findByWorker_IdAndDate(UUID workerId, LocalDate date);

    List<AttendanceJpa> findByWorker_IdAndDateBetween(UUID workerId, LocalDate from, LocalDate to);
}
