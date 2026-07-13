package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateWorkerRequest;
import com.production.manager.application.dto.request.UpdateWorkerRequest;
import com.production.manager.application.dto.response.WorkerResponse;
import com.production.manager.domain.model.Worker;
import org.mapstruct.BeanMapping;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface WorkerMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "active", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    Worker toEntity(CreateWorkerRequest request);

    WorkerResponse toResponse(Worker worker);

    @BeanMapping(nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
    void toEntity(UpdateWorkerRequest request, @MappingTarget Worker worker);

    @ObjectFactory
    default Worker createEntity() {
        return new Worker();
    }
}
