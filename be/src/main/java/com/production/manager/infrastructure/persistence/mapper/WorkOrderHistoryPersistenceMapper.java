package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.WorkOrderHistory;
import com.production.manager.infrastructure.persistence.entity.WorkOrderHistoryJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface WorkOrderHistoryPersistenceMapper {

    @Mapping(target = "workOrderId", source = "workOrder.id")
    WorkOrderHistory toDomain(WorkOrderHistoryJpa jpa);

    @Mapping(target = "workOrder", ignore = true)
    WorkOrderHistoryJpa toJpa(WorkOrderHistory domain);
}
