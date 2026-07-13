package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Material;
import com.production.manager.infrastructure.persistence.entity.MaterialJpa;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface MaterialPersistenceMapper {

    Material toDomain(MaterialJpa jpa);

    MaterialJpa toJpa(Material domain);
}
