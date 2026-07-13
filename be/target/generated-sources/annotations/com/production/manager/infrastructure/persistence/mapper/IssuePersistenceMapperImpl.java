package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Issue;
import com.production.manager.infrastructure.persistence.entity.IssueJpa;
import com.production.manager.infrastructure.persistence.entity.MachineJpa;
import com.production.manager.infrastructure.persistence.entity.OperationJpa;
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
public class IssuePersistenceMapperImpl implements IssuePersistenceMapper {

    @Override
    public Issue toDomain(IssueJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Issue issue = new Issue();

        issue.setWorkerId( jpaWorkerId( jpa ) );
        issue.setOperationId( jpaOperationId( jpa ) );
        issue.setWorkOrderId( jpaWorkOrderId( jpa ) );
        issue.setMachineId( jpaMachineId( jpa ) );
        issue.setAssignedToId( jpaAssignedToId( jpa ) );
        issue.setId( jpa.getId() );
        issue.setCreatedAt( jpa.getCreatedAt() );
        issue.setUpdatedAt( jpa.getUpdatedAt() );
        issue.setCreatedBy( jpa.getCreatedBy() );
        issue.setUpdatedBy( jpa.getUpdatedBy() );
        issue.setType( jpa.getType() );
        issue.setPriority( jpa.getPriority() );
        issue.setStatus( jpa.getStatus() );
        issue.setTitle( jpa.getTitle() );
        issue.setDescription( jpa.getDescription() );
        issue.setResolution( jpa.getResolution() );
        issue.setReportedAt( jpa.getReportedAt() );
        issue.setResolvedAt( jpa.getResolvedAt() );

        return issue;
    }

    @Override
    public IssueJpa toJpa(Issue domain) {
        if ( domain == null ) {
            return null;
        }

        IssueJpa.IssueJpaBuilder issueJpa = IssueJpa.builder();

        issueJpa.type( domain.getType() );
        issueJpa.priority( domain.getPriority() );
        issueJpa.status( domain.getStatus() );
        issueJpa.title( domain.getTitle() );
        issueJpa.description( domain.getDescription() );
        issueJpa.resolution( domain.getResolution() );
        issueJpa.reportedAt( domain.getReportedAt() );
        issueJpa.resolvedAt( domain.getResolvedAt() );
        issueJpa.createdBy( domain.getCreatedBy() );
        issueJpa.updatedBy( domain.getUpdatedBy() );

        return issueJpa.build();
    }

    private UUID jpaWorkerId(IssueJpa issueJpa) {
        WorkerJpa worker = issueJpa.getWorker();
        if ( worker == null ) {
            return null;
        }
        return worker.getId();
    }

    private UUID jpaOperationId(IssueJpa issueJpa) {
        OperationJpa operation = issueJpa.getOperation();
        if ( operation == null ) {
            return null;
        }
        return operation.getId();
    }

    private UUID jpaWorkOrderId(IssueJpa issueJpa) {
        WorkOrderJpa workOrder = issueJpa.getWorkOrder();
        if ( workOrder == null ) {
            return null;
        }
        return workOrder.getId();
    }

    private UUID jpaMachineId(IssueJpa issueJpa) {
        MachineJpa machine = issueJpa.getMachine();
        if ( machine == null ) {
            return null;
        }
        return machine.getId();
    }

    private UUID jpaAssignedToId(IssueJpa issueJpa) {
        WorkerJpa assignedTo = issueJpa.getAssignedTo();
        if ( assignedTo == null ) {
            return null;
        }
        return assignedTo.getId();
    }
}
