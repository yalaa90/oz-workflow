package com.production.manager.application.service;

import com.production.manager.application.dto.request.CreateMaterialRequest;
import com.production.manager.application.dto.response.InventoryResponse;
import com.production.manager.application.dto.response.MaterialResponse;
import com.production.manager.application.mapper.InventoryMapper;
import com.production.manager.application.mapper.MaterialMapper;
import com.production.manager.domain.exception.MaterialNotFoundException;
import com.production.manager.domain.model.Inventory;
import com.production.manager.domain.model.Material;
import com.production.manager.domain.port.out.InventoryRepository;
import com.production.manager.domain.port.out.MaterialRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class MaterialService {

    private final MaterialRepository materialRepository;
    private final InventoryRepository inventoryRepository;
    private final MaterialMapper materialMapper;
    private final InventoryMapper inventoryMapper;

    @Transactional
    public MaterialResponse createMaterial(CreateMaterialRequest request) {
        Material material = materialMapper.toEntity(request);
        Material saved = materialRepository.save(material);

        Inventory inventory = new Inventory();
        inventory.setMaterialId(saved.getId());
        inventory.setQuantity(saved.getCurrentStock());
        inventory.setReservedQuantity(BigDecimal.ZERO);
        inventory.setAvailableQuantity(saved.getCurrentStock());
        inventory.setLastUpdated(LocalDateTime.now());
        inventoryRepository.save(inventory);

        return materialMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public MaterialResponse findById(UUID id) {
        Material material = materialRepository.findById(id)
                .orElseThrow(() -> new MaterialNotFoundException("Material not found: " + id));
        return materialMapper.toResponse(material);
    }

    @Transactional(readOnly = true)
    public InventoryResponse getInventory(UUID materialId) {
        Inventory inventory = inventoryRepository.findByMaterialId(materialId)
                .orElseThrow(() -> new RuntimeException("Inventory not found for material: " + materialId));
        return inventoryMapper.toResponse(inventory);
    }

    @Transactional
    public InventoryResponse reserveMaterial(UUID materialId, BigDecimal quantity) {
        Inventory inventory = inventoryRepository.findByMaterialId(materialId)
                .orElseThrow(() -> new RuntimeException("Inventory not found for material: " + materialId));

        if (inventory.getAvailableQuantity().compareTo(quantity) < 0) {
            throw new RuntimeException("Insufficient available quantity for material: " + materialId);
        }

        inventory.setReservedQuantity(inventory.getReservedQuantity().add(quantity));
        inventory.setAvailableQuantity(inventory.getQuantity().subtract(inventory.getReservedQuantity()));
        inventory.setLastUpdated(LocalDateTime.now());
        Inventory saved = inventoryRepository.save(inventory);
        return inventoryMapper.toResponse(saved);
    }

    @Transactional
    public InventoryResponse releaseMaterial(UUID materialId, BigDecimal quantity) {
        Inventory inventory = inventoryRepository.findByMaterialId(materialId)
                .orElseThrow(() -> new RuntimeException("Inventory not found for material: " + materialId));

        inventory.setReservedQuantity(inventory.getReservedQuantity().subtract(quantity));
        inventory.setAvailableQuantity(inventory.getQuantity().subtract(inventory.getReservedQuantity()));
        inventory.setLastUpdated(LocalDateTime.now());
        Inventory saved = inventoryRepository.save(inventory);
        return inventoryMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public List<MaterialResponse> findAll() {
        return materialRepository.findAll().stream()
                .map(materialMapper::toResponse)
                .toList();
    }
}
