package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateOperationRequest;
import com.production.manager.application.dto.request.UpdateOperationRequest;
import com.production.manager.application.dto.response.OperationResponse;
import com.production.manager.domain.model.Operation;
import com.production.manager.domain.model.OperationStatus;
import com.production.manager.domain.model.OperationType;
import java.math.BigDecimal;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class OperationMapperImpl implements OperationMapper {

    @Override
    public Operation toEntity(CreateOperationRequest request) {
        if ( request == null ) {
            return null;
        }

        Operation operation = createEntity();

        operation.setWorkOrderId( request.workOrderId() );
        operation.setName( request.name() );
        operation.setDescription( request.description() );
        operation.setSequenceNumber( request.sequenceNumber() );
        operation.setOperationType( request.operationType() );
        operation.setPlannedDurationMinutes( request.plannedDurationMinutes() );
        operation.setMachineId( request.machineId() );
        operation.setWorkerId( request.workerId() );
        operation.setQuantity( request.quantity() );

        return operation;
    }

    @Override
    public OperationResponse toResponse(Operation operation) {
        if ( operation == null ) {
            return null;
        }

        UUID id = null;
        UUID workOrderId = null;
        String name = null;
        String description = null;
        Integer sequenceNumber = null;
        OperationType operationType = null;
        Integer plannedDurationMinutes = null;
        Integer actualDurationMinutes = null;
        OperationStatus status = null;
        UUID machineId = null;
        UUID workerId = null;
        BigDecimal quantity = null;
        BigDecimal defectQuantity = null;

        id = operation.getId();
        workOrderId = operation.getWorkOrderId();
        name = operation.getName();
        description = operation.getDescription();
        sequenceNumber = operation.getSequenceNumber();
        operationType = operation.getOperationType();
        plannedDurationMinutes = operation.getPlannedDurationMinutes();
        actualDurationMinutes = operation.getActualDurationMinutes();
        status = operation.getStatus();
        machineId = operation.getMachineId();
        workerId = operation.getWorkerId();
        quantity = operation.getQuantity();
        defectQuantity = operation.getDefectQuantity();

        String machineName = null;
        String workerName = null;
        boolean isBottleneck = false;

        OperationResponse operationResponse = new OperationResponse( id, workOrderId, name, description, sequenceNumber, operationType, plannedDurationMinutes, actualDurationMinutes, status, machineId, machineName, workerId, workerName, quantity, defectQuantity, isBottleneck );

        return operationResponse;
    }

    @Override
    public void toEntity(UpdateOperationRequest request, Operation operation) {
        if ( request == null ) {
            return;
        }

        if ( request.name() != null ) {
            operation.setName( request.name() );
        }
        if ( request.description() != null ) {
            operation.setDescription( request.description() );
        }
        if ( request.sequenceNumber() != null ) {
            operation.setSequenceNumber( request.sequenceNumber() );
        }
        if ( request.operationType() != null ) {
            operation.setOperationType( request.operationType() );
        }
        if ( request.plannedDurationMinutes() != null ) {
            operation.setPlannedDurationMinutes( request.plannedDurationMinutes() );
        }
        if ( request.machineId() != null ) {
            operation.setMachineId( request.machineId() );
        }
        if ( request.workerId() != null ) {
            operation.setWorkerId( request.workerId() );
        }
        if ( request.quantity() != null ) {
            operation.setQuantity( request.quantity() );
        }
    }
}
