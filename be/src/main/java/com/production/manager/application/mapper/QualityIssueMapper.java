package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.ReportQualityIssueRequest;
import com.production.manager.application.dto.response.QualityIssueResponse;
import com.production.manager.domain.model.QualityIssue;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface QualityIssueMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "status", ignore = true)
    @Mapping(target = "reportedAt", ignore = true)
    @Mapping(target = "resolvedAt", ignore = true)
    @Mapping(target = "correctiveAction", ignore = true)
    @Mapping(target = "workOrderId", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    QualityIssue toEntity(ReportQualityIssueRequest request);

    QualityIssueResponse toResponse(QualityIssue qualityIssue);

    @ObjectFactory
    default QualityIssue createEntity() {
        return new QualityIssue();
    }
}
