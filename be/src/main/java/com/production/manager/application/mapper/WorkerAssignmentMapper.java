package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateWorkerAssignmentRequest;
import com.production.manager.application.dto.response.WorkerAssignmentResponse;
import com.production.manager.domain.model.WorkerAssignment;
import org.mapstruct.BeanMapping;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface WorkerAssignmentMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "status", ignore = true)
    @Mapping(target = "assignedAt", ignore = true)
    @Mapping(target = "startedAt", ignore = true)
    @Mapping(target = "completedAt", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    WorkerAssignment toEntity(CreateWorkerAssignmentRequest request);

    WorkerAssignmentResponse toResponse(WorkerAssignment assignment);

    @ObjectFactory
    default WorkerAssignment createEntity() {
        return new WorkerAssignment();
    }
}
