package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.WorkOrder;
import com.production.manager.infrastructure.persistence.entity.DepartmentJpa;
import com.production.manager.infrastructure.persistence.entity.MaterialJpa;
import com.production.manager.infrastructure.persistence.entity.StationJpa;
import com.production.manager.infrastructure.persistence.entity.WorkOrderJpa;
import com.production.manager.infrastructure.persistence.entity.WorkerJpa;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class WorkOrderPersistenceMapperImpl implements WorkOrderPersistenceMapper {

    @Override
    public WorkOrder toDomain(WorkOrderJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        WorkOrder workOrder = new WorkOrder();

        workOrder.setDepartmentId( jpaDepartmentId( jpa ) );
        workOrder.setStationId( jpaStationId( jpa ) );
        workOrder.setSupervisorId( jpaSupervisorId( jpa ) );
        workOrder.setMaterialId( jpaMaterialId( jpa ) );
        workOrder.setId( jpa.getId() );
        workOrder.setCreatedAt( jpa.getCreatedAt() );
        workOrder.setUpdatedAt( jpa.getUpdatedAt() );
        workOrder.setOrderNumber( jpa.getOrderNumber() );
        workOrder.setDescription( jpa.getDescription() );
        workOrder.setProductName( jpa.getProductName() );
        workOrder.setQuantity( jpa.getQuantity() );
        workOrder.setUnitOfMeasure( jpa.getUnitOfMeasure() );
        workOrder.setStatus( jpa.getStatus() );
        workOrder.setPriority( jpa.getPriority() );
        workOrder.setPlannedStartDate( jpa.getPlannedStartDate() );
        workOrder.setPlannedEndDate( jpa.getPlannedEndDate() );
        workOrder.setActualStartDate( jpa.getActualStartDate() );
        workOrder.setActualEndDate( jpa.getActualEndDate() );
        workOrder.setRequiredMaterialQuantity( jpa.getRequiredMaterialQuantity() );
        workOrder.setAllocatedMaterialQuantity( jpa.getAllocatedMaterialQuantity() );
        workOrder.setSapOrderReference( jpa.getSapOrderReference() );
        workOrder.setVersion( jpa.getVersion() );

        return workOrder;
    }

    @Override
    public WorkOrderJpa toJpa(WorkOrder domain) {
        if ( domain == null ) {
            return null;
        }

        WorkOrderJpa.WorkOrderJpaBuilder workOrderJpa = WorkOrderJpa.builder();

        workOrderJpa.orderNumber( domain.getOrderNumber() );
        workOrderJpa.description( domain.getDescription() );
        workOrderJpa.productName( domain.getProductName() );
        workOrderJpa.quantity( domain.getQuantity() );
        workOrderJpa.unitOfMeasure( domain.getUnitOfMeasure() );
        workOrderJpa.status( domain.getStatus() );
        workOrderJpa.priority( domain.getPriority() );
        workOrderJpa.plannedStartDate( domain.getPlannedStartDate() );
        workOrderJpa.plannedEndDate( domain.getPlannedEndDate() );
        workOrderJpa.actualStartDate( domain.getActualStartDate() );
        workOrderJpa.actualEndDate( domain.getActualEndDate() );
        workOrderJpa.requiredMaterialQuantity( domain.getRequiredMaterialQuantity() );
        workOrderJpa.allocatedMaterialQuantity( domain.getAllocatedMaterialQuantity() );
        workOrderJpa.sapOrderReference( domain.getSapOrderReference() );
        workOrderJpa.version( domain.getVersion() );

        return workOrderJpa.build();
    }

    private UUID jpaDepartmentId(WorkOrderJpa workOrderJpa) {
        DepartmentJpa department = workOrderJpa.getDepartment();
        if ( department == null ) {
            return null;
        }
        return department.getId();
    }

    private UUID jpaStationId(WorkOrderJpa workOrderJpa) {
        StationJpa station = workOrderJpa.getStation();
        if ( station == null ) {
            return null;
        }
        return station.getId();
    }

    private UUID jpaSupervisorId(WorkOrderJpa workOrderJpa) {
        WorkerJpa supervisor = workOrderJpa.getSupervisor();
        if ( supervisor == null ) {
            return null;
        }
        return supervisor.getId();
    }

    private UUID jpaMaterialId(WorkOrderJpa workOrderJpa) {
        MaterialJpa material = workOrderJpa.getMaterial();
        if ( material == null ) {
            return null;
        }
        return material.getId();
    }
}
