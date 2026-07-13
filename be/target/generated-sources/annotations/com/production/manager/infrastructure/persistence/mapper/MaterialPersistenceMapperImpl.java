package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Material;
import com.production.manager.infrastructure.persistence.entity.MaterialJpa;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class MaterialPersistenceMapperImpl implements MaterialPersistenceMapper {

    @Override
    public Material toDomain(MaterialJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Material material = new Material();

        material.setId( jpa.getId() );
        material.setCreatedAt( jpa.getCreatedAt() );
        material.setUpdatedAt( jpa.getUpdatedAt() );
        material.setName( jpa.getName() );
        material.setCode( jpa.getCode() );
        material.setDescription( jpa.getDescription() );
        material.setUnitOfMeasure( jpa.getUnitOfMeasure() );
        material.setUnitCost( jpa.getUnitCost() );
        material.setMinStockLevel( jpa.getMinStockLevel() );
        material.setCurrentStock( jpa.getCurrentStock() );
        material.setSupplierName( jpa.getSupplierName() );
        material.setSapMaterialNumber( jpa.getSapMaterialNumber() );

        return material;
    }

    @Override
    public MaterialJpa toJpa(Material domain) {
        if ( domain == null ) {
            return null;
        }

        MaterialJpa.MaterialJpaBuilder materialJpa = MaterialJpa.builder();

        materialJpa.name( domain.getName() );
        materialJpa.code( domain.getCode() );
        materialJpa.description( domain.getDescription() );
        materialJpa.unitOfMeasure( domain.getUnitOfMeasure() );
        materialJpa.unitCost( domain.getUnitCost() );
        materialJpa.minStockLevel( domain.getMinStockLevel() );
        materialJpa.currentStock( domain.getCurrentStock() );
        materialJpa.supplierName( domain.getSupplierName() );
        materialJpa.sapMaterialNumber( domain.getSapMaterialNumber() );

        return materialJpa.build();
    }
}
