package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.ProductionPlan;
import com.production.manager.infrastructure.persistence.entity.ProductionPlanJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface ProductionPlanPersistenceMapper {

    @Mapping(target = "workOrderId", source = "workOrder.id")
    @Mapping(target = "shiftId", source = "shift.id")
    @Mapping(target = "stationId", source = "station.id")
    ProductionPlan toDomain(ProductionPlanJpa jpa);

    @Mapping(target = "workOrder", ignore = true)
    @Mapping(target = "shift", ignore = true)
    @Mapping(target = "station", ignore = true)
    ProductionPlanJpa toJpa(ProductionPlan domain);
}
