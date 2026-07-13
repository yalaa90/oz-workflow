package com.production.manager.domain.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode(callSuper = true)
public class Defect extends BaseEntity {

    private UUID qualityInspectionId;
    private String defectType;
    private String description;
    private BigDecimal quantity;
    private DefectSeverity severity;
    private String correctiveAction;
    private UUID reportedById;
}
