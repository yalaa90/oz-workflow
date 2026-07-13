package com.production.manager.infrastructure.persistence.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;

@Entity
@Table(name = "materials")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class MaterialJpa extends BaseJpaEntity {

    @Column(nullable = false)
    private String name;

    @Column(nullable = false, unique = true)
    private String code;

    private String description;

    @Column(nullable = false)
    private String unitOfMeasure;

    @Column(precision = 10, scale = 2)
    private BigDecimal unitCost;

    @Column(precision = 19, scale = 4)
    private BigDecimal minStockLevel;

    @Column(precision = 19, scale = 4)
    private BigDecimal currentStock;

    private String supplierName;

    private String sapMaterialNumber;
}
