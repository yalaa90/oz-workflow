package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.RecordDowntimeRequest;
import com.production.manager.application.dto.response.DowntimeResponse;
import com.production.manager.domain.model.Downtime;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface DowntimeMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "endTime", ignore = true)
    @Mapping(target = "durationMinutes", ignore = true)
    @Mapping(target = "workOrderId", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    Downtime toEntity(RecordDowntimeRequest request);

    DowntimeResponse toResponse(Downtime downtime);

    @ObjectFactory
    default Downtime createEntity() {
        return new Downtime();
    }
}
