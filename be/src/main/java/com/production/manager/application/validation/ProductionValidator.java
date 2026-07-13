package com.production.manager.application.validation;

import com.production.manager.domain.exception.InvalidWorkOrderStateException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;

@Slf4j
@Component
public class ProductionValidator {

    public void validateProductionQuantity(BigDecimal quantityProduced, BigDecimal quantityScrapped,
                                           BigDecimal plannedQuantity) {
        if (quantityProduced == null || quantityProduced.compareTo(BigDecimal.ZERO) < 0) {
            throw new InvalidWorkOrderStateException("Quantity produced cannot be negative");
        }
        if (quantityScrapped == null || quantityScrapped.compareTo(BigDecimal.ZERO) < 0) {
            throw new InvalidWorkOrderStateException("Quantity scrapped cannot be negative");
        }
        if (plannedQuantity != null) {
            BigDecimal totalQuantity = quantityProduced.add(quantityScrapped);
            if (totalQuantity.compareTo(plannedQuantity) > 0) {
                throw new InvalidWorkOrderStateException(
                        "Total production quantity (" + totalQuantity +
                                ") exceeds planned quantity (" + plannedQuantity + ")");
            }
        }
    }

    public void validateGoodQuantity(BigDecimal goodQuantity, BigDecimal quantityProduced) {
        if (goodQuantity == null || goodQuantity.compareTo(BigDecimal.ZERO) < 0) {
            throw new InvalidWorkOrderStateException("Good quantity cannot be negative");
        }
        if (quantityProduced != null && goodQuantity.compareTo(quantityProduced) > 0) {
            throw new InvalidWorkOrderStateException("Good quantity cannot exceed quantity produced");
        }
    }
}
