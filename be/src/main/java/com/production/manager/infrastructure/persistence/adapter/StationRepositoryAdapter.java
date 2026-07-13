package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Station;
import com.production.manager.domain.port.out.StationRepository;
import com.production.manager.infrastructure.persistence.mapper.StationPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.StationJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class StationRepositoryAdapter implements StationRepository {

    private final StationJpaRepository jpaRepository;
    private final StationPersistenceMapper mapper;

    @Override
    public Station save(Station station) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(station)));
    }

    @Override
    public Optional<Station> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<Station> findByDepartmentId(UUID departmentId) {
        return jpaRepository.findByDepartment_Id(departmentId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<Station> findAll() {
        return jpaRepository.findAll().stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
