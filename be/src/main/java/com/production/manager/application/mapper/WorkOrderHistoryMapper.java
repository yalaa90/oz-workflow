package com.production.manager.application.mapper;

import com.production.manager.application.dto.response.WorkOrderHistoryResponse;
import com.production.manager.domain.model.WorkOrderHistory;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring")
public interface WorkOrderHistoryMapper {

    WorkOrderHistoryResponse toResponse(WorkOrderHistory workOrderHistory);
}
