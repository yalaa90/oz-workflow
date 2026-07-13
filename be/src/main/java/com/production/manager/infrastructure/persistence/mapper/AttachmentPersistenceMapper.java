package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Attachment;
import com.production.manager.infrastructure.persistence.entity.AttachmentJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface AttachmentPersistenceMapper {

    @Mapping(target = "workOrderId", source = "workOrder.id")
    Attachment toDomain(AttachmentJpa jpa);

    @Mapping(target = "workOrder", ignore = true)
    AttachmentJpa toJpa(Attachment domain);
}
