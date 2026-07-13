package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Attendance;
import com.production.manager.infrastructure.persistence.entity.AttendanceJpa;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

@Mapper(componentModel = "spring", unmappedTargetPolicy = org.mapstruct.ReportingPolicy.IGNORE)
public interface AttendancePersistenceMapper {

    @Mapping(target = "workerId", source = "worker.id")
    @Mapping(target = "shiftId", source = "shift.id")
    Attendance toDomain(AttendanceJpa jpa);

    @Mapping(target = "worker", ignore = true)
    @Mapping(target = "shift", ignore = true)
    AttendanceJpa toJpa(Attendance domain);
}
