package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Machine;
import com.production.manager.domain.model.MachineStatus;
import com.production.manager.domain.port.out.MachineRepository;
import com.production.manager.infrastructure.persistence.mapper.MachinePersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.MachineJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class MachineRepositoryAdapter implements MachineRepository {

    private final MachineJpaRepository jpaRepository;
    private final MachinePersistenceMapper mapper;

    @Override
    public Machine save(Machine machine) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(machine)));
    }

    @Override
    public Optional<Machine> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<Machine> findByDepartmentId(UUID departmentId) {
        return jpaRepository.findByDepartment_Id(departmentId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<Machine> findByStatus(MachineStatus status) {
        return jpaRepository.findByStatus(status).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<Machine> findByStationId(UUID stationId) {
        return jpaRepository.findByStation_Id(stationId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<Machine> findAvailableMachines() {
        return jpaRepository.findAvailableMachines().stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
