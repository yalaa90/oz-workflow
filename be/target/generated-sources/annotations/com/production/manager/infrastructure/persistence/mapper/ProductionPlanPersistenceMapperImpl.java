package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.ProductionPlan;
import com.production.manager.infrastructure.persistence.entity.ProductionPlanJpa;
import com.production.manager.infrastructure.persistence.entity.ShiftJpa;
import com.production.manager.infrastructure.persistence.entity.StationJpa;
import com.production.manager.infrastructure.persistence.entity.WorkOrderJpa;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class ProductionPlanPersistenceMapperImpl implements ProductionPlanPersistenceMapper {

    @Override
    public ProductionPlan toDomain(ProductionPlanJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        ProductionPlan productionPlan = new ProductionPlan();

        productionPlan.setWorkOrderId( jpaWorkOrderId( jpa ) );
        productionPlan.setShiftId( jpaShiftId( jpa ) );
        productionPlan.setStationId( jpaStationId( jpa ) );
        productionPlan.setId( jpa.getId() );
        productionPlan.setCreatedAt( jpa.getCreatedAt() );
        productionPlan.setUpdatedAt( jpa.getUpdatedAt() );
        productionPlan.setPlannedDate( jpa.getPlannedDate() );
        productionPlan.setPlannedQuantity( jpa.getPlannedQuantity() );
        productionPlan.setActualQuantity( jpa.getActualQuantity() );
        productionPlan.setVariance( jpa.getVariance() );
        productionPlan.setNotes( jpa.getNotes() );

        return productionPlan;
    }

    @Override
    public ProductionPlanJpa toJpa(ProductionPlan domain) {
        if ( domain == null ) {
            return null;
        }

        ProductionPlanJpa.ProductionPlanJpaBuilder productionPlanJpa = ProductionPlanJpa.builder();

        productionPlanJpa.plannedDate( domain.getPlannedDate() );
        productionPlanJpa.plannedQuantity( domain.getPlannedQuantity() );
        productionPlanJpa.actualQuantity( domain.getActualQuantity() );
        productionPlanJpa.variance( domain.getVariance() );
        productionPlanJpa.notes( domain.getNotes() );

        return productionPlanJpa.build();
    }

    private UUID jpaWorkOrderId(ProductionPlanJpa productionPlanJpa) {
        WorkOrderJpa workOrder = productionPlanJpa.getWorkOrder();
        if ( workOrder == null ) {
            return null;
        }
        return workOrder.getId();
    }

    private UUID jpaShiftId(ProductionPlanJpa productionPlanJpa) {
        ShiftJpa shift = productionPlanJpa.getShift();
        if ( shift == null ) {
            return null;
        }
        return shift.getId();
    }

    private UUID jpaStationId(ProductionPlanJpa productionPlanJpa) {
        StationJpa station = productionPlanJpa.getStation();
        if ( station == null ) {
            return null;
        }
        return station.getId();
    }
}
