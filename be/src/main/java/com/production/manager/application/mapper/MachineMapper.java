package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateMachineRequest;
import com.production.manager.application.dto.request.UpdateMachineRequest;
import com.production.manager.application.dto.response.MachineResponse;
import com.production.manager.domain.model.Machine;
import org.mapstruct.BeanMapping;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface MachineMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "status", ignore = true)
    @Mapping(target = "available", ignore = true)
    @Mapping(target = "lastMaintenanceDate", ignore = true)
    @Mapping(target = "nextMaintenanceDate", ignore = true)
    @Mapping(target = "totalOperatingHours", ignore = true)
    @Mapping(target = "oee", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    Machine toEntity(CreateMachineRequest request);

    MachineResponse toResponse(Machine machine);

    @BeanMapping(nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
    void toEntity(UpdateMachineRequest request, @MappingTarget Machine machine);

    @ObjectFactory
    default Machine createEntity() {
        return new Machine();
    }
}
