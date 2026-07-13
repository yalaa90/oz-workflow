package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.RecordQualityInspectionRequest;
import com.production.manager.application.dto.response.QualityInspectionResponse;
import com.production.manager.domain.model.QualityInspection;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.ObjectFactory;

import java.time.LocalDateTime;

@Mapper(componentModel = "spring")
public interface QualityInspectionMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "inspectionDate", expression = "java(LocalDateTime.now())")
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    QualityInspection toEntity(RecordQualityInspectionRequest request);

    QualityInspectionResponse toResponse(QualityInspection qualityInspection);

    @ObjectFactory
    default QualityInspection createEntity() {
        return new QualityInspection();
    }
}
