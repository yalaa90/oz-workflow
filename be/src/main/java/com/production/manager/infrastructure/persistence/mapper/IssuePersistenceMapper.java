package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Issue;
import com.production.manager.infrastructure.persistence.entity.IssueJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface IssuePersistenceMapper {

    @Mapping(target = "workerId", source = "worker.id")
    @Mapping(target = "operationId", source = "operation.id")
    @Mapping(target = "workOrderId", source = "workOrder.id")
    @Mapping(target = "machineId", source = "machine.id")
    @Mapping(target = "assignedToId", source = "assignedTo.id")
    Issue toDomain(IssueJpa jpa);

    @Mapping(target = "worker", ignore = true)
    @Mapping(target = "operation", ignore = true)
    @Mapping(target = "workOrder", ignore = true)
    @Mapping(target = "machine", ignore = true)
    @Mapping(target = "assignedTo", ignore = true)
    IssueJpa toJpa(Issue domain);
}
