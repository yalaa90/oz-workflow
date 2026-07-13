package com.production.manager.application.mapper;

import com.production.manager.application.dto.response.InventoryResponse;
import com.production.manager.domain.model.Inventory;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring")
public interface InventoryMapper {

    InventoryResponse toResponse(Inventory inventory);
}
