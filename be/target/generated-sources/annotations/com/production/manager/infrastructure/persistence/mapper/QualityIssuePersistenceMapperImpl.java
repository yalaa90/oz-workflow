package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.QualityIssue;
import com.production.manager.infrastructure.persistence.entity.MachineJpa;
import com.production.manager.infrastructure.persistence.entity.OperationJpa;
import com.production.manager.infrastructure.persistence.entity.QualityIssueJpa;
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
public class QualityIssuePersistenceMapperImpl implements QualityIssuePersistenceMapper {

    @Override
    public QualityIssue toDomain(QualityIssueJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        QualityIssue qualityIssue = new QualityIssue();

        qualityIssue.setWorkerId( jpaWorkerId( jpa ) );
        qualityIssue.setOperationId( jpaOperationId( jpa ) );
        qualityIssue.setWorkOrderId( jpaWorkOrderId( jpa ) );
        qualityIssue.setMachineId( jpaMachineId( jpa ) );
        qualityIssue.setId( jpa.getId() );
        qualityIssue.setCreatedAt( jpa.getCreatedAt() );
        qualityIssue.setUpdatedAt( jpa.getUpdatedAt() );
        qualityIssue.setCreatedBy( jpa.getCreatedBy() );
        qualityIssue.setUpdatedBy( jpa.getUpdatedBy() );
        qualityIssue.setDefectType( jpa.getDefectType() );
        qualityIssue.setDescription( jpa.getDescription() );
        qualityIssue.setQuantityAffected( jpa.getQuantityAffected() );
        qualityIssue.setSeverity( jpa.getSeverity() );
        qualityIssue.setStatus( jpa.getStatus() );
        qualityIssue.setCorrectiveAction( jpa.getCorrectiveAction() );
        qualityIssue.setReportedAt( jpa.getReportedAt() );
        qualityIssue.setResolvedAt( jpa.getResolvedAt() );

        return qualityIssue;
    }

    @Override
    public QualityIssueJpa toJpa(QualityIssue domain) {
        if ( domain == null ) {
            return null;
        }

        QualityIssueJpa.QualityIssueJpaBuilder qualityIssueJpa = QualityIssueJpa.builder();

        qualityIssueJpa.defectType( domain.getDefectType() );
        qualityIssueJpa.description( domain.getDescription() );
        qualityIssueJpa.quantityAffected( domain.getQuantityAffected() );
        qualityIssueJpa.severity( domain.getSeverity() );
        qualityIssueJpa.status( domain.getStatus() );
        qualityIssueJpa.correctiveAction( domain.getCorrectiveAction() );
        qualityIssueJpa.reportedAt( domain.getReportedAt() );
        qualityIssueJpa.resolvedAt( domain.getResolvedAt() );
        qualityIssueJpa.createdBy( domain.getCreatedBy() );
        qualityIssueJpa.updatedBy( domain.getUpdatedBy() );

        return qualityIssueJpa.build();
    }

    private UUID jpaWorkerId(QualityIssueJpa qualityIssueJpa) {
        WorkerJpa worker = qualityIssueJpa.getWorker();
        if ( worker == null ) {
            return null;
        }
        return worker.getId();
    }

    private UUID jpaOperationId(QualityIssueJpa qualityIssueJpa) {
        OperationJpa operation = qualityIssueJpa.getOperation();
        if ( operation == null ) {
            return null;
        }
        return operation.getId();
    }

    private UUID jpaWorkOrderId(QualityIssueJpa qualityIssueJpa) {
        WorkOrderJpa workOrder = qualityIssueJpa.getWorkOrder();
        if ( workOrder == null ) {
            return null;
        }
        return workOrder.getId();
    }

    private UUID jpaMachineId(QualityIssueJpa qualityIssueJpa) {
        MachineJpa machine = qualityIssueJpa.getMachine();
        if ( machine == null ) {
            return null;
        }
        return machine.getId();
    }
}
