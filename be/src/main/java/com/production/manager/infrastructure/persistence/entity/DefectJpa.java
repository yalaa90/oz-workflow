package com.production.manager.infrastructure.persistence.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import com.production.manager.domain.model.DefectSeverity;

import java.math.BigDecimal;
import java.util.UUID;

@Entity
@Table(name = "defects")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DefectJpa extends BaseJpaEntity {

    @ManyToOne
    @JoinColumn(name = "quality_inspection_id")
    private QualityInspectionJpa qualityInspection;

    private String defectType;

    private String description;

    @Column(precision = 19, scale = 4)
    private BigDecimal quantity;

    @Enumerated(EnumType.STRING)
    private DefectSeverity severity;

    private String correctiveAction;

    private UUID reportedById;
}
