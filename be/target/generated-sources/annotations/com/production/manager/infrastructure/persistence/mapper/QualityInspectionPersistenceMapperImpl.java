package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.QualityInspection;
import com.production.manager.infrastructure.persistence.entity.OperationJpa;
import com.production.manager.infrastructure.persistence.entity.QualityInspectionJpa;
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
public class QualityInspectionPersistenceMapperImpl implements QualityInspectionPersistenceMapper {

    @Override
    public QualityInspection toDomain(QualityInspectionJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        QualityInspection qualityInspection = new QualityInspection();

        qualityInspection.setWorkOrderId( jpaWorkOrderId( jpa ) );
        qualityInspection.setOperationId( jpaOperationId( jpa ) );
        qualityInspection.setId( jpa.getId() );
        qualityInspection.setCreatedAt( jpa.getCreatedAt() );
        qualityInspection.setUpdatedAt( jpa.getUpdatedAt() );
        qualityInspection.setInspectorId( jpa.getInspectorId() );
        qualityInspection.setInspectionDate( jpa.getInspectionDate() );
        qualityInspection.setResult( jpa.getResult() );
        qualityInspection.setTotalInspected( jpa.getTotalInspected() );
        qualityInspection.setTotalAccepted( jpa.getTotalAccepted() );
        qualityInspection.setTotalRejected( jpa.getTotalRejected() );
        qualityInspection.setComments( jpa.getComments() );

        return qualityInspection;
    }

    @Override
    public QualityInspectionJpa toJpa(QualityInspection domain) {
        if ( domain == null ) {
            return null;
        }

        QualityInspectionJpa.QualityInspectionJpaBuilder qualityInspectionJpa = QualityInspectionJpa.builder();

        qualityInspectionJpa.inspectorId( domain.getInspectorId() );
        qualityInspectionJpa.inspectionDate( domain.getInspectionDate() );
        qualityInspectionJpa.result( domain.getResult() );
        qualityInspectionJpa.totalInspected( domain.getTotalInspected() );
        qualityInspectionJpa.totalAccepted( domain.getTotalAccepted() );
        qualityInspectionJpa.totalRejected( domain.getTotalRejected() );
        qualityInspectionJpa.comments( domain.getComments() );

        return qualityInspectionJpa.build();
    }

    private UUID jpaWorkOrderId(QualityInspectionJpa qualityInspectionJpa) {
        WorkOrderJpa workOrder = qualityInspectionJpa.getWorkOrder();
        if ( workOrder == null ) {
            return null;
        }
        return workOrder.getId();
    }

    private UUID jpaOperationId(QualityInspectionJpa qualityInspectionJpa) {
        OperationJpa operation = qualityInspectionJpa.getOperation();
        if ( operation == null ) {
            return null;
        }
        return operation.getId();
    }
}
