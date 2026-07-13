package com.production.manager.application.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.PositiveOrZero;

import java.math.BigDecimal;

public record CreateMaterialRequest(
        @NotBlank String name,
        @NotBlank String code,
        String description,
        @NotBlank String unitOfMeasure,
        @NotNull @PositiveOrZero BigDecimal unitCost,
        @NotNull @PositiveOrZero BigDecimal minStockLevel,
        @NotNull @PositiveOrZero BigDecimal currentStock,
        String supplierName,
        String sapMaterialNumber
) {}
