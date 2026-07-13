package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateStationRequest;
import com.production.manager.application.dto.response.StationResponse;
import com.production.manager.domain.model.Station;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface StationMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "status", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    Station toEntity(CreateStationRequest request);

    StationResponse toResponse(Station station);

    @ObjectFactory
    default Station createEntity() {
        return new Station();
    }
}
