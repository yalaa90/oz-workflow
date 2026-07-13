package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.ReportIssueRequest;
import com.production.manager.application.dto.response.IssueResponse;
import com.production.manager.domain.model.Issue;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface IssueMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "status", ignore = true)
    @Mapping(target = "reportedAt", ignore = true)
    @Mapping(target = "resolvedAt", ignore = true)
    @Mapping(target = "resolution", ignore = true)
    @Mapping(target = "assignedToId", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    @Mapping(target = "workOrderId", ignore = true)
    Issue toEntity(ReportIssueRequest request);

    IssueResponse toResponse(Issue issue);

    @ObjectFactory
    default Issue createEntity() {
        return new Issue();
    }
}
