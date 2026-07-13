package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Operation;
import com.production.manager.infrastructure.persistence.entity.MachineJpa;
import com.production.manager.infrastructure.persistence.entity.OperationJpa;
import com.production.manager.infrastructure.persistence.entity.WorkOrderJpa;
import com.production.manager.infrastructure.persistence.entity.WorkerJpa;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:19+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class OperationPersistenceMapperImpl implements OperationPersistenceMapper {

    @Override
    public Operation toDomain(OperationJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Operation operation = new Operation();

        operation.setWorkOrderId( jpaWorkOrderId( jpa ) );
        operation.setMachineId( jpaMachineId( jpa ) );
        operation.setWorkerId( jpaWorkerId( jpa ) );
        operation.setId( jpa.getId() );
        operation.setCreatedAt( jpa.getCreatedAt() );
        operation.setUpdatedAt( jpa.getUpdatedAt() );
        operation.setName( jpa.getName() );
        operation.setDescription( jpa.getDescription() );
        operation.setSequenceNumber( jpa.getSequenceNumber() );
        operation.setOperationType( jpa.getOperationType() );
        operation.setPlannedDurationMinutes( jpa.getPlannedDurationMinutes() );
        operation.setActualDurationMinutes( jpa.getActualDurationMinutes() );
        operation.setStatus( jpa.getStatus() );
        operation.setQuantity( jpa.getQuantity() );
        operation.setDefectQuantity( jpa.getDefectQuantity() );
        operation.setBottleneck( jpa.isBottleneck() );

        return operation;
    }

    @Override
    public OperationJpa toJpa(Operation domain) {
        if ( domain == null ) {
            return null;
        }

        OperationJpa.OperationJpaBuilder operationJpa = OperationJpa.builder();

        operationJpa.name( domain.getName() );
        operationJpa.description( domain.getDescription() );
        operationJpa.sequenceNumber( domain.getSequenceNumber() );
        operationJpa.operationType( domain.getOperationType() );
        operationJpa.plannedDurationMinutes( domain.getPlannedDurationMinutes() );
        operationJpa.actualDurationMinutes( domain.getActualDurationMinutes() );
        operationJpa.status( domain.getStatus() );
        operationJpa.quantity( domain.getQuantity() );
        operationJpa.defectQuantity( domain.getDefectQuantity() );

        return operationJpa.build();
    }

    private UUID jpaWorkOrderId(OperationJpa operationJpa) {
        WorkOrderJpa workOrder = operationJpa.getWorkOrder();
        if ( workOrder == null ) {
            return null;
        }
        return workOrder.getId();
    }

    private UUID jpaMachineId(OperationJpa operationJpa) {
        MachineJpa machine = operationJpa.getMachine();
        if ( machine == null ) {
            return null;
        }
        return machine.getId();
    }

    private UUID jpaWorkerId(OperationJpa operationJpa) {
        WorkerJpa worker = operationJpa.getWorker();
        if ( worker == null ) {
            return null;
        }
        return worker.getId();
    }
}
