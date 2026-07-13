package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Defect;
import com.production.manager.infrastructure.persistence.entity.DefectJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface DefectPersistenceMapper {

    @Mapping(target = "qualityInspectionId", source = "qualityInspection.id")
    Defect toDomain(DefectJpa jpa);

    @Mapping(target = "qualityInspection", ignore = true)
    DefectJpa toJpa(Defect domain);
}
