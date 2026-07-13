package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateAttendanceRequest;
import com.production.manager.application.dto.response.AttendanceResponse;
import com.production.manager.domain.model.Attendance;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface AttendanceMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "date", ignore = true)
    @Mapping(target = "shiftId", ignore = true)
    @Mapping(target = "clockIn", ignore = true)
    @Mapping(target = "clockOut", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    Attendance toEntity(CreateAttendanceRequest request);

    AttendanceResponse toResponse(Attendance attendance);

    @ObjectFactory
    default Attendance createEntity() {
        return new Attendance();
    }
}
