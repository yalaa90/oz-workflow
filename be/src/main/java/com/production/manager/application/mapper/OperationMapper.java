package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateOperationRequest;
import com.production.manager.application.dto.request.UpdateOperationRequest;
import com.production.manager.application.dto.response.OperationResponse;
import com.production.manager.domain.model.Operation;
import org.mapstruct.BeanMapping;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface OperationMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "status", ignore = true)
    @Mapping(target = "actualDurationMinutes", ignore = true)
    @Mapping(target = "defectQuantity", ignore = true)
    @Mapping(target = "bottleneck", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    Operation toEntity(CreateOperationRequest request);

    OperationResponse toResponse(Operation operation);

    @BeanMapping(nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
    void toEntity(UpdateOperationRequest request, @MappingTarget Operation operation);

    @ObjectFactory
    default Operation createEntity() {
        return new Operation();
    }
}
