package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Worker;
import com.production.manager.domain.port.out.WorkerRepository;
import com.production.manager.infrastructure.persistence.mapper.WorkerPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.WorkerJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class WorkerRepositoryAdapter implements WorkerRepository {

    private final WorkerJpaRepository jpaRepository;
    private final WorkerPersistenceMapper mapper;

    @Override
    public Worker save(Worker worker) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(worker)));
    }

    @Override
    public Optional<Worker> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<Worker> findByDepartmentId(UUID departmentId) {
        return jpaRepository.findByDepartment_Id(departmentId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public Optional<Worker> findByEmployeeId(String employeeId) {
        return jpaRepository.findByEmployeeId(employeeId).map(mapper::toDomain);
    }

    @Override
    public List<Worker> findByShiftId(UUID shiftId) {
        return jpaRepository.findByShift_Id(shiftId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<Worker> findAll() {
        return jpaRepository.findAll().stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
