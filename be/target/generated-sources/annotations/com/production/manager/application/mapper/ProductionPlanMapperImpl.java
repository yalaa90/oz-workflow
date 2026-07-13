package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateProductionPlanRequest;
import com.production.manager.application.dto.response.ProductionPlanResponse;
import com.production.manager.domain.model.ProductionPlan;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:19+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class ProductionPlanMapperImpl implements ProductionPlanMapper {

    @Override
    public ProductionPlan toEntity(CreateProductionPlanRequest request) {
        if ( request == null ) {
            return null;
        }

        ProductionPlan productionPlan = createEntity();

        productionPlan.setWorkOrderId( request.workOrderId() );
        productionPlan.setPlannedDate( request.plannedDate() );
        productionPlan.setPlannedQuantity( request.plannedQuantity() );
        productionPlan.setShiftId( request.shiftId() );
        productionPlan.setStationId( request.stationId() );
        productionPlan.setNotes( request.notes() );

        return productionPlan;
    }

    @Override
    public ProductionPlanResponse toResponse(ProductionPlan productionPlan) {
        if ( productionPlan == null ) {
            return null;
        }

        UUID id = null;
        UUID workOrderId = null;
        LocalDate plannedDate = null;
        BigDecimal plannedQuantity = null;
        UUID shiftId = null;
        UUID stationId = null;
        BigDecimal actualQuantity = null;
        BigDecimal variance = null;
        String notes = null;

        id = productionPlan.getId();
        workOrderId = productionPlan.getWorkOrderId();
        plannedDate = productionPlan.getPlannedDate();
        plannedQuantity = productionPlan.getPlannedQuantity();
        shiftId = productionPlan.getShiftId();
        stationId = productionPlan.getStationId();
        actualQuantity = productionPlan.getActualQuantity();
        variance = productionPlan.getVariance();
        notes = productionPlan.getNotes();

        ProductionPlanResponse productionPlanResponse = new ProductionPlanResponse( id, workOrderId, plannedDate, plannedQuantity, shiftId, stationId, actualQuantity, variance, notes );

        return productionPlanResponse;
    }
}
