package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Comment;
import com.production.manager.infrastructure.persistence.entity.CommentJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface CommentPersistenceMapper {

    @Mapping(target = "workOrderId", source = "workOrder.id")
    Comment toDomain(CommentJpa jpa);

    @Mapping(target = "workOrder", ignore = true)
    CommentJpa toJpa(Comment domain);
}
