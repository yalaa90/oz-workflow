package com.production.manager.domain.port.out;

import com.production.manager.domain.model.ActualProduction;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface ActualProductionRepository {

    ActualProduction save(ActualProduction actualProduction);

    Optional<ActualProduction> findById(UUID id);

    List<ActualProduction> findByWorkOrderId(UUID workOrderId);

    List<ActualProduction> findByProducedDateBetween(LocalDate from, LocalDate to);

    Optional<Integer> sumQuantityProducedByWorkOrderId(UUID workOrderId);
}
