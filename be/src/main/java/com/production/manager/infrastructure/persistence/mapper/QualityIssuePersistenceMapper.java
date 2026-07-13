package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.QualityIssue;
import com.production.manager.infrastructure.persistence.entity.QualityIssueJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface QualityIssuePersistenceMapper {

    @Mapping(target = "workerId", source = "worker.id")
    @Mapping(target = "operationId", source = "operation.id")
    @Mapping(target = "workOrderId", source = "workOrder.id")
    @Mapping(target = "machineId", source = "machine.id")
    QualityIssue toDomain(QualityIssueJpa jpa);

    @Mapping(target = "worker", ignore = true)
    @Mapping(target = "operation", ignore = true)
    @Mapping(target = "workOrder", ignore = true)
    @Mapping(target = "machine", ignore = true)
    QualityIssueJpa toJpa(QualityIssue domain);
}
