package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Inventory;
import com.production.manager.infrastructure.persistence.entity.InventoryJpa;
import com.production.manager.infrastructure.persistence.entity.MaterialJpa;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class InventoryPersistenceMapperImpl implements InventoryPersistenceMapper {

    @Override
    public Inventory toDomain(InventoryJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Inventory inventory = new Inventory();

        inventory.setMaterialId( jpaMaterialId( jpa ) );
        inventory.setId( jpa.getId() );
        inventory.setCreatedAt( jpa.getCreatedAt() );
        inventory.setUpdatedAt( jpa.getUpdatedAt() );
        inventory.setWarehouseLocation( jpa.getWarehouseLocation() );
        inventory.setQuantity( jpa.getQuantity() );
        inventory.setReservedQuantity( jpa.getReservedQuantity() );
        inventory.setAvailableQuantity( jpa.getAvailableQuantity() );
        inventory.setLastUpdated( jpa.getLastUpdated() );

        return inventory;
    }

    @Override
    public InventoryJpa toJpa(Inventory domain) {
        if ( domain == null ) {
            return null;
        }

        InventoryJpa.InventoryJpaBuilder inventoryJpa = InventoryJpa.builder();

        inventoryJpa.warehouseLocation( domain.getWarehouseLocation() );
        inventoryJpa.quantity( domain.getQuantity() );
        inventoryJpa.reservedQuantity( domain.getReservedQuantity() );
        inventoryJpa.availableQuantity( domain.getAvailableQuantity() );
        inventoryJpa.lastUpdated( domain.getLastUpdated() );

        return inventoryJpa.build();
    }

    private UUID jpaMaterialId(InventoryJpa inventoryJpa) {
        MaterialJpa material = inventoryJpa.getMaterial();
        if ( material == null ) {
            return null;
        }
        return material.getId();
    }
}
