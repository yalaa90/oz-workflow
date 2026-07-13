package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateProductionPlanRequest;
import com.production.manager.application.dto.response.ProductionPlanResponse;
import com.production.manager.domain.model.ProductionPlan;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface ProductionPlanMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "actualQuantity", ignore = true)
    @Mapping(target = "variance", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    ProductionPlan toEntity(CreateProductionPlanRequest request);

    ProductionPlanResponse toResponse(ProductionPlan productionPlan);

    @ObjectFactory
    default ProductionPlan createEntity() {
        return new ProductionPlan();
    }
}
