package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.ReportQualityIssueRequest;
import com.production.manager.application.dto.response.QualityIssueResponse;
import com.production.manager.domain.model.DefectSeverity;
import com.production.manager.domain.model.IssueStatus;
import com.production.manager.domain.model.QualityIssue;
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
public class QualityIssueMapperImpl implements QualityIssueMapper {

    @Override
    public QualityIssue toEntity(ReportQualityIssueRequest request) {
        if ( request == null ) {
            return null;
        }

        QualityIssue qualityIssue = createEntity();

        qualityIssue.setWorkerId( request.workerId() );
        qualityIssue.setOperationId( request.operationId() );
        qualityIssue.setMachineId( request.machineId() );
        qualityIssue.setDefectType( request.defectType() );
        qualityIssue.setDescription( request.description() );
        qualityIssue.setQuantityAffected( request.quantityAffected() );
        qualityIssue.setSeverity( request.severity() );

        return qualityIssue;
    }

    @Override
    public QualityIssueResponse toResponse(QualityIssue qualityIssue) {
        if ( qualityIssue == null ) {
            return null;
        }

        UUID id = null;
        UUID workerId = null;
        UUID operationId = null;
        UUID workOrderId = null;
        UUID machineId = null;
        String defectType = null;
        String description = null;
        BigDecimal quantityAffected = null;
        DefectSeverity severity = null;
        IssueStatus status = null;
        String correctiveAction = null;
        LocalDateTime reportedAt = null;
        LocalDateTime resolvedAt = null;
        LocalDateTime createdAt = null;

        id = qualityIssue.getId();
        workerId = qualityIssue.getWorkerId();
        operationId = qualityIssue.getOperationId();
        workOrderId = qualityIssue.getWorkOrderId();
        machineId = qualityIssue.getMachineId();
        defectType = qualityIssue.getDefectType();
        description = qualityIssue.getDescription();
        quantityAffected = qualityIssue.getQuantityAffected();
        severity = qualityIssue.getSeverity();
        status = qualityIssue.getStatus();
        correctiveAction = qualityIssue.getCorrectiveAction();
        reportedAt = qualityIssue.getReportedAt();
        resolvedAt = qualityIssue.getResolvedAt();
        createdAt = qualityIssue.getCreatedAt();

        String workerName = null;
        String operationName = null;
        String machineName = null;

        QualityIssueResponse qualityIssueResponse = new QualityIssueResponse( id, workerId, workerName, operationId, operationName, workOrderId, machineId, machineName, defectType, description, quantityAffected, severity, status, correctiveAction, reportedAt, resolvedAt, createdAt );

        return qualityIssueResponse;
    }
}
