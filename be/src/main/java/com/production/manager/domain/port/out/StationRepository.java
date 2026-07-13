package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Station;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface StationRepository {

    Station save(Station station);

    Optional<Station> findById(UUID id);

    List<Station> findByDepartmentId(UUID departmentId);

    List<Station> findAll();
}
