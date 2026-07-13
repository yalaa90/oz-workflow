package com.production.manager.domain.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode(callSuper = true)
public class Material extends BaseEntity {

    private String name;
    private String code;
    private String description;
    private String unitOfMeasure;
    private BigDecimal unitCost;
    private BigDecimal minStockLevel;
    private BigDecimal currentStock;
    private String supplierName;
    private String sapMaterialNumber;
}
