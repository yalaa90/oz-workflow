package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Downtime;
import com.production.manager.domain.port.out.DowntimeRepository;
import com.production.manager.infrastructure.persistence.mapper.DowntimePersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.DowntimeJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class DowntimeRepositoryAdapter implements DowntimeRepository {

    private final DowntimeJpaRepository jpaRepository;
    private final DowntimePersistenceMapper mapper;

    @Override
    public Downtime save(Downtime downtime) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(downtime)));
    }

    @Override
    public Optional<Downtime> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<Downtime> findByMachineId(UUID machineId) {
        return jpaRepository.findByMachine_Id(machineId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<Downtime> findByStartTimeBetween(LocalDateTime start, LocalDateTime end) {
        return jpaRepository.findByStartTimeBetween(start, end).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<Downtime> findActiveDowntimes() {
        return jpaRepository.findActiveDowntimes().stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
