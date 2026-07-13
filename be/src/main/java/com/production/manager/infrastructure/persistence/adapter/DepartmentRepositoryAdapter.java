package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Department;
import com.production.manager.domain.port.out.DepartmentRepository;
import com.production.manager.infrastructure.persistence.mapper.DepartmentPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.DepartmentJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class DepartmentRepositoryAdapter implements DepartmentRepository {

    private final DepartmentJpaRepository jpaRepository;
    private final DepartmentPersistenceMapper mapper;

    @Override
    public Department save(Department department) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(department)));
    }

    @Override
    public Optional<Department> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public Optional<Department> findByName(String name) {
        return jpaRepository.findByName(name).map(mapper::toDomain);
    }

    @Override
    public List<Department> findAll() {
        return jpaRepository.findAll().stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
