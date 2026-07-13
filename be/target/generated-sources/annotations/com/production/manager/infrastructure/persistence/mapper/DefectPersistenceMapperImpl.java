package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Defect;
import com.production.manager.infrastructure.persistence.entity.DefectJpa;
import com.production.manager.infrastructure.persistence.entity.QualityInspectionJpa;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class DefectPersistenceMapperImpl implements DefectPersistenceMapper {

    @Override
    public Defect toDomain(DefectJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Defect defect = new Defect();

        defect.setQualityInspectionId( jpaQualityInspectionId( jpa ) );
        defect.setId( jpa.getId() );
        defect.setCreatedAt( jpa.getCreatedAt() );
        defect.setUpdatedAt( jpa.getUpdatedAt() );
        defect.setDefectType( jpa.getDefectType() );
        defect.setDescription( jpa.getDescription() );
        defect.setQuantity( jpa.getQuantity() );
        defect.setSeverity( jpa.getSeverity() );
        defect.setCorrectiveAction( jpa.getCorrectiveAction() );
        defect.setReportedById( jpa.getReportedById() );

        return defect;
    }

    @Override
    public DefectJpa toJpa(Defect domain) {
        if ( domain == null ) {
            return null;
        }

        DefectJpa.DefectJpaBuilder defectJpa = DefectJpa.builder();

        defectJpa.defectType( domain.getDefectType() );
        defectJpa.description( domain.getDescription() );
        defectJpa.quantity( domain.getQuantity() );
        defectJpa.severity( domain.getSeverity() );
        defectJpa.correctiveAction( domain.getCorrectiveAction() );
        defectJpa.reportedById( domain.getReportedById() );

        return defectJpa.build();
    }

    private UUID jpaQualityInspectionId(DefectJpa defectJpa) {
        QualityInspectionJpa qualityInspection = defectJpa.getQualityInspection();
        if ( qualityInspection == null ) {
            return null;
        }
        return qualityInspection.getId();
    }
}
