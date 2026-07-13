package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateMaterialRequest;
import com.production.manager.application.dto.response.MaterialResponse;
import com.production.manager.domain.model.Material;
import java.math.BigDecimal;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class MaterialMapperImpl implements MaterialMapper {

    @Override
    public Material toEntity(CreateMaterialRequest request) {
        if ( request == null ) {
            return null;
        }

        Material material = createEntity();

        material.setName( request.name() );
        material.setCode( request.code() );
        material.setDescription( request.description() );
        material.setUnitOfMeasure( request.unitOfMeasure() );
        material.setUnitCost( request.unitCost() );
        material.setMinStockLevel( request.minStockLevel() );
        material.setCurrentStock( request.currentStock() );
        material.setSupplierName( request.supplierName() );
        material.setSapMaterialNumber( request.sapMaterialNumber() );

        return material;
    }

    @Override
    public MaterialResponse toResponse(Material material) {
        if ( material == null ) {
            return null;
        }

        UUID id = null;
        String name = null;
        String code = null;
        String description = null;
        String unitOfMeasure = null;
        BigDecimal unitCost = null;
        BigDecimal minStockLevel = null;
        BigDecimal currentStock = null;
        String supplierName = null;
        String sapMaterialNumber = null;

        id = material.getId();
        name = material.getName();
        code = material.getCode();
        description = material.getDescription();
        unitOfMeasure = material.getUnitOfMeasure();
        unitCost = material.getUnitCost();
        minStockLevel = material.getMinStockLevel();
        currentStock = material.getCurrentStock();
        supplierName = material.getSupplierName();
        sapMaterialNumber = material.getSapMaterialNumber();

        MaterialResponse materialResponse = new MaterialResponse( id, name, code, description, unitOfMeasure, unitCost, minStockLevel, currentStock, supplierName, sapMaterialNumber );

        return materialResponse;
    }
}
