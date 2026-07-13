package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.RecordActualProductionRequest;
import com.production.manager.application.dto.response.ActualProductionResponse;
import com.production.manager.domain.model.ActualProduction;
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
public class ActualProductionMapperImpl implements ActualProductionMapper {

    @Override
    public ActualProduction toEntity(RecordActualProductionRequest request) {
        if ( request == null ) {
            return null;
        }

        ActualProduction actualProduction = createEntity();

        actualProduction.setWorkOrderId( request.workOrderId() );
        actualProduction.setOperationId( request.operationId() );
        actualProduction.setProducedDate( request.producedDate() );
        actualProduction.setShiftId( request.shiftId() );
        actualProduction.setQuantityProduced( request.quantityProduced() );
        actualProduction.setQuantityScrapped( request.quantityScrapped() );
        actualProduction.setWorkerId( request.workerId() );
        actualProduction.setMachineId( request.machineId() );
        actualProduction.setCycleTimeMinutes( request.cycleTimeMinutes() );

        return actualProduction;
    }

    @Override
    public ActualProductionResponse toResponse(ActualProduction actualProduction) {
        if ( actualProduction == null ) {
            return null;
        }

        UUID id = null;
        UUID workOrderId = null;
        UUID operationId = null;
        LocalDate producedDate = null;
        UUID shiftId = null;
        BigDecimal quantityProduced = null;
        BigDecimal quantityScrapped = null;
        BigDecimal goodQuantity = null;
        UUID workerId = null;
        UUID machineId = null;
        BigDecimal cycleTimeMinutes = null;

        id = actualProduction.getId();
        workOrderId = actualProduction.getWorkOrderId();
        operationId = actualProduction.getOperationId();
        producedDate = actualProduction.getProducedDate();
        shiftId = actualProduction.getShiftId();
        quantityProduced = actualProduction.getQuantityProduced();
        quantityScrapped = actualProduction.getQuantityScrapped();
        goodQuantity = actualProduction.getGoodQuantity();
        workerId = actualProduction.getWorkerId();
        machineId = actualProduction.getMachineId();
        cycleTimeMinutes = actualProduction.getCycleTimeMinutes();

        ActualProductionResponse actualProductionResponse = new ActualProductionResponse( id, workOrderId, operationId, producedDate, shiftId, quantityProduced, quantityScrapped, goodQuantity, workerId, machineId, cycleTimeMinutes );

        return actualProductionResponse;
    }
}
