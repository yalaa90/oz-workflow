package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.RecordQualityInspectionRequest;
import com.production.manager.application.dto.response.QualityInspectionResponse;
import com.production.manager.domain.model.QualityInspection;
import com.production.manager.domain.model.QualityResult;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class QualityInspectionMapperImpl implements QualityInspectionMapper {

    @Override
    public QualityInspection toEntity(RecordQualityInspectionRequest request) {
        if ( request == null ) {
            return null;
        }

        QualityInspection qualityInspection = createEntity();

        qualityInspection.setWorkOrderId( request.workOrderId() );
        qualityInspection.setOperationId( request.operationId() );
        qualityInspection.setInspectorId( request.inspectorId() );
        qualityInspection.setResult( request.result() );
        qualityInspection.setTotalInspected( request.totalInspected() );
        qualityInspection.setTotalAccepted( request.totalAccepted() );
        qualityInspection.setTotalRejected( request.totalRejected() );
        qualityInspection.setComments( request.comments() );

        qualityInspection.setInspectionDate( LocalDateTime.now() );

        return qualityInspection;
    }

    @Override
    public QualityInspectionResponse toResponse(QualityInspection qualityInspection) {
        if ( qualityInspection == null ) {
            return null;
        }

        UUID id = null;
        UUID workOrderId = null;
        UUID operationId = null;
        UUID inspectorId = null;
        LocalDateTime inspectionDate = null;
        QualityResult result = null;
        BigDecimal totalInspected = null;
        BigDecimal totalAccepted = null;
        BigDecimal totalRejected = null;
        String comments = null;

        id = qualityInspection.getId();
        workOrderId = qualityInspection.getWorkOrderId();
        operationId = qualityInspection.getOperationId();
        inspectorId = qualityInspection.getInspectorId();
        inspectionDate = qualityInspection.getInspectionDate();
        result = qualityInspection.getResult();
        totalInspected = qualityInspection.getTotalInspected();
        totalAccepted = qualityInspection.getTotalAccepted();
        totalRejected = qualityInspection.getTotalRejected();
        comments = qualityInspection.getComments();

        QualityInspectionResponse qualityInspectionResponse = new QualityInspectionResponse( id, workOrderId, operationId, inspectorId, inspectionDate, result, totalInspected, totalAccepted, totalRejected, comments );

        return qualityInspectionResponse;
    }
}
