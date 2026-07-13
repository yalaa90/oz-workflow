package com.production.manager.application.dto.response;

import java.math.BigDecimal;
import java.util.UUID;

public record MaterialResponse(
        UUID id,
        String name,
        String code,
        String description,
        String unitOfMeasure,
        BigDecimal unitCost,
        BigDecimal minStockLevel,
        BigDecimal currentStock,
        String supplierName,
        String sapMaterialNumber
) {}
