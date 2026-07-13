package com.production.manager.application.mapper;

import com.production.manager.application.dto.response.WorkOrderHistoryResponse;
import com.production.manager.domain.model.WorkOrderHistory;
import com.production.manager.domain.model.WorkOrderStatus;
import java.time.LocalDateTime;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class WorkOrderHistoryMapperImpl implements WorkOrderHistoryMapper {

    @Override
    public WorkOrderHistoryResponse toResponse(WorkOrderHistory workOrderHistory) {
        if ( workOrderHistory == null ) {
            return null;
        }

        UUID id = null;
        UUID workOrderId = null;
        String action = null;
        WorkOrderStatus previousStatus = null;
        WorkOrderStatus newStatus = null;
        UUID changedBy = null;
        LocalDateTime changedAt = null;
        String comments = null;

        id = workOrderHistory.getId();
        workOrderId = workOrderHistory.getWorkOrderId();
        action = workOrderHistory.getAction();
        previousStatus = workOrderHistory.getPreviousStatus();
        newStatus = workOrderHistory.getNewStatus();
        changedBy = workOrderHistory.getChangedBy();
        changedAt = workOrderHistory.getChangedAt();
        comments = workOrderHistory.getComments();

        WorkOrderHistoryResponse workOrderHistoryResponse = new WorkOrderHistoryResponse( id, workOrderId, action, previousStatus, newStatus, changedBy, changedAt, comments );

        return workOrderHistoryResponse;
    }
}
