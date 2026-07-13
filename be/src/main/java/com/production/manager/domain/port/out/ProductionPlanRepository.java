package com.production.manager.domain.port.out;

import com.production.manager.domain.model.ProductionPlan;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface ProductionPlanRepository {

    ProductionPlan save(ProductionPlan productionPlan);

    Optional<ProductionPlan> findById(UUID id);

    Optional<ProductionPlan> findByWorkOrderIdAndPlannedDate(UUID workOrderId, LocalDate plannedDate);

    List<ProductionPlan> findByPlannedDateBetween(LocalDate from, LocalDate to);
}
