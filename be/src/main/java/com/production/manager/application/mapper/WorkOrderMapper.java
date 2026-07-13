package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateWorkOrderRequest;
import com.production.manager.application.dto.request.UpdateWorkOrderRequest;
import com.production.manager.application.dto.response.WorkOrderListResponse;
import com.production.manager.application.dto.response.WorkOrderResponse;
import com.production.manager.domain.model.WorkOrder;
import org.mapstruct.BeanMapping;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface WorkOrderMapper {

    WorkOrder toEntity(CreateWorkOrderRequest request);

    WorkOrderResponse toResponse(WorkOrder workOrder);

    @Mapping(source = "id", target = "id")
    @Mapping(source = "orderNumber", target = "orderNumber")
    @Mapping(source = "productName", target = "productName")
    @Mapping(source = "status", target = "status")
    @Mapping(source = "priority", target = "priority")
    @Mapping(source = "plannedStartDate", target = "plannedStartDate")
    @Mapping(source = "plannedEndDate", target = "plannedEndDate")
    @Mapping(source = "quantity", target = "quantity")
    WorkOrderListResponse toListResponse(WorkOrder workOrder);

    @BeanMapping(nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
    void toEntity(UpdateWorkOrderRequest request, @MappingTarget WorkOrder workOrder);

    @ObjectFactory
    default WorkOrder createEntity() {
        return new WorkOrder();
    }
}
