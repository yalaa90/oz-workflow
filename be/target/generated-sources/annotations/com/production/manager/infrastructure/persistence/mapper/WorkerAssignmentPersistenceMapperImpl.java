package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.WorkerAssignment;
import com.production.manager.infrastructure.persistence.entity.OperationJpa;
import com.production.manager.infrastructure.persistence.entity.WorkOrderJpa;
import com.production.manager.infrastructure.persistence.entity.WorkerAssignmentJpa;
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
public class WorkerAssignmentPersistenceMapperImpl implements WorkerAssignmentPersistenceMapper {

    @Override
    public WorkerAssignment toDomain(WorkerAssignmentJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        WorkerAssignment workerAssignment = new WorkerAssignment();

        workerAssignment.setWorkerId( jpaWorkerId( jpa ) );
        workerAssignment.setWorkOrderId( jpaWorkOrderId( jpa ) );
        workerAssignment.setOperationId( jpaOperationId( jpa ) );
        workerAssignment.setId( jpa.getId() );
        workerAssignment.setCreatedAt( jpa.getCreatedAt() );
        workerAssignment.setUpdatedAt( jpa.getUpdatedAt() );
        workerAssignment.setStatus( jpa.getStatus() );
        workerAssignment.setAssignedAt( jpa.getAssignedAt() );
        workerAssignment.setStartedAt( jpa.getStartedAt() );
        workerAssignment.setCompletedAt( jpa.getCompletedAt() );
        workerAssignment.setNotes( jpa.getNotes() );

        return workerAssignment;
    }

    @Override
    public WorkerAssignmentJpa toJpa(WorkerAssignment domain) {
        if ( domain == null ) {
            return null;
        }

        WorkerAssignmentJpa.WorkerAssignmentJpaBuilder workerAssignmentJpa = WorkerAssignmentJpa.builder();

        workerAssignmentJpa.status( domain.getStatus() );
        workerAssignmentJpa.assignedAt( domain.getAssignedAt() );
        workerAssignmentJpa.startedAt( domain.getStartedAt() );
        workerAssignmentJpa.completedAt( domain.getCompletedAt() );
        workerAssignmentJpa.notes( domain.getNotes() );

        return workerAssignmentJpa.build();
    }

    private UUID jpaWorkerId(WorkerAssignmentJpa workerAssignmentJpa) {
        WorkerJpa worker = workerAssignmentJpa.getWorker();
        if ( worker == null ) {
            return null;
        }
        return worker.getId();
    }

    private UUID jpaWorkOrderId(WorkerAssignmentJpa workerAssignmentJpa) {
        WorkOrderJpa workOrder = workerAssignmentJpa.getWorkOrder();
        if ( workOrder == null ) {
            return null;
        }
        return workOrder.getId();
    }

    private UUID jpaOperationId(WorkerAssignmentJpa workerAssignmentJpa) {
        OperationJpa operation = workerAssignmentJpa.getOperation();
        if ( operation == null ) {
            return null;
        }
        return operation.getId();
    }
}
