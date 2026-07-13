package com.production.manager.application.mapper;

import com.production.manager.application.dto.response.ShiftResponse;
import com.production.manager.domain.model.Shift;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring")
public interface ShiftMapper {

    ShiftResponse toResponse(Shift shift);
}
