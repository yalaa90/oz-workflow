package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Shift;
import com.production.manager.infrastructure.persistence.entity.ShiftJpa;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface ShiftPersistenceMapper {

    Shift toDomain(ShiftJpa jpa);

    ShiftJpa toJpa(Shift domain);
}
