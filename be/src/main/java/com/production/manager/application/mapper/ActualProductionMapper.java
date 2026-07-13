package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.RecordActualProductionRequest;
import com.production.manager.application.dto.response.ActualProductionResponse;
import com.production.manager.domain.model.ActualProduction;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface ActualProductionMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "goodQuantity", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    ActualProduction toEntity(RecordActualProductionRequest request);

    ActualProductionResponse toResponse(ActualProduction actualProduction);

    @ObjectFactory
    default ActualProduction createEntity() {
        return new ActualProduction();
    }
}
