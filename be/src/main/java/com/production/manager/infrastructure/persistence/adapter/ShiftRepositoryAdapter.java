package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Shift;
import com.production.manager.domain.port.out.ShiftRepository;
import com.production.manager.infrastructure.persistence.mapper.ShiftPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.ShiftJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class ShiftRepositoryAdapter implements ShiftRepository {

    private final ShiftJpaRepository jpaRepository;
    private final ShiftPersistenceMapper mapper;

    @Override
    public Shift save(Shift shift) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(shift)));
    }

    @Override
    public Optional<Shift> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public Optional<Shift> findByName(String name) {
        return jpaRepository.findByName(name).map(mapper::toDomain);
    }

    @Override
    public List<Shift> findAll() {
        return jpaRepository.findAll().stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
