package com.production.manager.application.mapper;

import com.production.manager.application.dto.response.DefectResponse;
import com.production.manager.domain.model.Defect;
import com.production.manager.domain.model.DefectSeverity;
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
public class DefectMapperImpl implements DefectMapper {

    @Override
    public DefectResponse toResponse(Defect defect) {
        if ( defect == null ) {
            return null;
        }

        UUID id = null;
        UUID qualityInspectionId = null;
        String defectType = null;
        String description = null;
        BigDecimal quantity = null;
        DefectSeverity severity = null;
        String correctiveAction = null;
        UUID reportedById = null;

        id = defect.getId();
        qualityInspectionId = defect.getQualityInspectionId();
        defectType = defect.getDefectType();
        description = defect.getDescription();
        quantity = defect.getQuantity();
        severity = defect.getSeverity();
        correctiveAction = defect.getCorrectiveAction();
        reportedById = defect.getReportedById();

        DefectResponse defectResponse = new DefectResponse( id, qualityInspectionId, defectType, description, quantity, severity, correctiveAction, reportedById );

        return defectResponse;
    }
}
