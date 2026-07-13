package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.OperationExecution;
import com.production.manager.infrastructure.persistence.entity.MachineJpa;
import com.production.manager.infrastructure.persistence.entity.OperationExecutionJpa;
import com.production.manager.infrastructure.persistence.entity.OperationJpa;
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
public class OperationExecutionPersistenceMapperImpl implements OperationExecutionPersistenceMapper {

    @Override
    public OperationExecution toDomain(OperationExecutionJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        OperationExecution operationExecution = new OperationExecution();

        operationExecution.setOperationId( jpaOperationId( jpa ) );
        operationExecution.setWorkerId( jpaWorkerId( jpa ) );
        operationExecution.setMachineId( jpaMachineId( jpa ) );
        operationExecution.setId( jpa.getId() );
        operationExecution.setCreatedAt( jpa.getCreatedAt() );
        operationExecution.setUpdatedAt( jpa.getUpdatedAt() );
        operationExecution.setStartTime( jpa.getStartTime() );
        operationExecution.setEndTime( jpa.getEndTime() );
        operationExecution.setQuantityProduced( jpa.getQuantityProduced() );
        operationExecution.setQuantityScrapped( jpa.getQuantityScrapped() );
        operationExecution.setStatus( jpa.getStatus() );
        operationExecution.setNotes( jpa.getNotes() );

        return operationExecution;
    }

    @Override
    public OperationExecutionJpa toJpa(OperationExecution domain) {
        if ( domain == null ) {
            return null;
        }

        OperationExecutionJpa.OperationExecutionJpaBuilder operationExecutionJpa = OperationExecutionJpa.builder();

        operationExecutionJpa.startTime( domain.getStartTime() );
        operationExecutionJpa.endTime( domain.getEndTime() );
        operationExecutionJpa.quantityProduced( domain.getQuantityProduced() );
        operationExecutionJpa.quantityScrapped( domain.getQuantityScrapped() );
        operationExecutionJpa.status( domain.getStatus() );
        operationExecutionJpa.notes( domain.getNotes() );

        return operationExecutionJpa.build();
    }

    private UUID jpaOperationId(OperationExecutionJpa operationExecutionJpa) {
        OperationJpa operation = operationExecutionJpa.getOperation();
        if ( operation == null ) {
            return null;
        }
        return operation.getId();
    }

    private UUID jpaWorkerId(OperationExecutionJpa operationExecutionJpa) {
        WorkerJpa worker = operationExecutionJpa.getWorker();
        if ( worker == null ) {
            return null;
        }
        return worker.getId();
    }

    private UUID jpaMachineId(OperationExecutionJpa operationExecutionJpa) {
        MachineJpa machine = operationExecutionJpa.getMachine();
        if ( machine == null ) {
            return null;
        }
        return machine.getId();
    }
}
