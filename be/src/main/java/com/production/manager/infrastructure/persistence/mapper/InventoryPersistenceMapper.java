package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Inventory;
import com.production.manager.infrastructure.persistence.entity.InventoryJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface InventoryPersistenceMapper {

    @Mapping(target = "materialId", source = "material.id")
    Inventory toDomain(InventoryJpa jpa);

    @Mapping(target = "material", ignore = true)
    InventoryJpa toJpa(Inventory domain);
}
