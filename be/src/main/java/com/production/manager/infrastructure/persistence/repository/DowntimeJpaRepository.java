package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.DowntimeJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Repository
public interface DowntimeJpaRepository extends JpaRepository<DowntimeJpa, UUID> {

    List<DowntimeJpa> findByMachine_Id(UUID machineId);

    List<DowntimeJpa> findByStartTimeBetween(LocalDateTime from, LocalDateTime to);

    @Query("SELECT d FROM DowntimeJpa d WHERE d.endTime IS NULL")
    List<DowntimeJpa> findActiveDowntimes();
}
