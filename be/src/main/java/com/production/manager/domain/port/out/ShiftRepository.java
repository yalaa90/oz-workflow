package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Shift;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface ShiftRepository {

    Shift save(Shift shift);

    Optional<Shift> findById(UUID id);

    Optional<Shift> findByName(String name);

    List<Shift> findAll();
}
