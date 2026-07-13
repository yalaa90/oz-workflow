package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateMaterialRequest;
import com.production.manager.application.dto.response.MaterialResponse;
import com.production.manager.domain.model.Material;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface MaterialMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    Material toEntity(CreateMaterialRequest request);

    MaterialResponse toResponse(Material material);

    @ObjectFactory
    default Material createEntity() {
        return new Material();
    }
}
