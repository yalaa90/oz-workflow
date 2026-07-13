package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.QualityInspection;
import com.production.manager.infrastructure.persistence.entity.QualityInspectionJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface QualityInspectionPersistenceMapper {

    @Mapping(target = "workOrderId", source = "workOrder.id")
    @Mapping(target = "operationId", source = "operation.id")
    QualityInspection toDomain(QualityInspectionJpa jpa);

    @Mapping(target = "workOrder", ignore = true)
    @Mapping(target = "operation", ignore = true)
    QualityInspectionJpa toJpa(QualityInspection domain);
}
