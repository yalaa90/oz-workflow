package com.production.manager.application.mapper;

import com.production.manager.application.dto.response.DefectResponse;
import com.production.manager.domain.model.Defect;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring")
public interface DefectMapper {

    DefectResponse toResponse(Defect defect);
}
