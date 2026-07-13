package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.WorkOrderHistory;
import com.production.manager.infrastructure.persistence.entity.WorkOrderHistoryJpa;
import com.production.manager.infrastructure.persistence.entity.WorkOrderJpa;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:19+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class WorkOrderHistoryPersistenceMapperImpl implements WorkOrderHistoryPersistenceMapper {

    @Override
    public WorkOrderHistory toDomain(WorkOrderHistoryJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        WorkOrderHistory workOrderHistory = new WorkOrderHistory();

        workOrderHistory.setWorkOrderId( jpaWorkOrderId( jpa ) );
        workOrderHistory.setId( jpa.getId() );
        workOrderHistory.setCreatedAt( jpa.getCreatedAt() );
        workOrderHistory.setUpdatedAt( jpa.getUpdatedAt() );
        workOrderHistory.setAction( jpa.getAction() );
        workOrderHistory.setPreviousStatus( jpa.getPreviousStatus() );
        workOrderHistory.setNewStatus( jpa.getNewStatus() );
        workOrderHistory.setChangedBy( jpa.getChangedBy() );
        workOrderHistory.setChangedAt( jpa.getChangedAt() );
        workOrderHistory.setComments( jpa.getComments() );

        return workOrderHistory;
    }

    @Override
    public WorkOrderHistoryJpa toJpa(WorkOrderHistory domain) {
        if ( domain == null ) {
            return null;
        }

        WorkOrderHistoryJpa.WorkOrderHistoryJpaBuilder workOrderHistoryJpa = WorkOrderHistoryJpa.builder();

        workOrderHistoryJpa.action( domain.getAction() );
        workOrderHistoryJpa.previousStatus( domain.getPreviousStatus() );
        workOrderHistoryJpa.newStatus( domain.getNewStatus() );
        workOrderHistoryJpa.changedBy( domain.getChangedBy() );
        workOrderHistoryJpa.changedAt( domain.getChangedAt() );
        workOrderHistoryJpa.comments( domain.getComments() );

        return workOrderHistoryJpa.build();
    }

    private UUID jpaWorkOrderId(WorkOrderHistoryJpa workOrderHistoryJpa) {
        WorkOrderJpa workOrder = workOrderHistoryJpa.getWorkOrder();
        if ( workOrder == null ) {
            return null;
        }
        return workOrder.getId();
    }
}
