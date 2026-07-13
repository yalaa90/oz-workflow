package com.production.manager.application.mapper;

import com.production.manager.application.dto.response.InventoryResponse;
import com.production.manager.domain.model.Inventory;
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
public class InventoryMapperImpl implements InventoryMapper {

    @Override
    public InventoryResponse toResponse(Inventory inventory) {
        if ( inventory == null ) {
            return null;
        }

        UUID id = null;
        UUID materialId = null;
        String warehouseLocation = null;
        BigDecimal quantity = null;
        BigDecimal reservedQuantity = null;
        BigDecimal availableQuantity = null;
        LocalDateTime lastUpdated = null;

        id = inventory.getId();
        materialId = inventory.getMaterialId();
        warehouseLocation = inventory.getWarehouseLocation();
        quantity = inventory.getQuantity();
        reservedQuantity = inventory.getReservedQuantity();
        availableQuantity = inventory.getAvailableQuantity();
        lastUpdated = inventory.getLastUpdated();

        String materialName = null;

        InventoryResponse inventoryResponse = new InventoryResponse( id, materialId, materialName, warehouseLocation, quantity, reservedQuantity, availableQuantity, lastUpdated );

        return inventoryResponse;
    }
}
