package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Downtime;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface DowntimeRepository {

    Downtime save(Downtime downtime);

    Optional<Downtime> findById(UUID id);

    List<Downtime> findByMachineId(UUID machineId);

    List<Downtime> findByStartTimeBetween(LocalDateTime start, LocalDateTime end);

    List<Downtime> findActiveDowntimes();
}
