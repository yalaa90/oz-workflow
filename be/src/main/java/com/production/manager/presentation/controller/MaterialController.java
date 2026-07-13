package com.production.manager.presentation.controller;

import com.production.manager.application.dto.request.CreateMaterialRequest;
import com.production.manager.application.dto.response.InventoryResponse;
import com.production.manager.application.dto.response.MaterialResponse;
import com.production.manager.application.service.MaterialService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/materials")
@RequiredArgsConstructor
@Tag(name = "Materials", description = "Material and inventory management endpoints")
public class MaterialController {

    private final MaterialService materialService;

    @PostMapping
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Create a new material")
    public ResponseEntity<MaterialResponse> create(@Valid @RequestBody CreateMaterialRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(materialService.createMaterial(request));
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "List all materials")
    public ResponseEntity<List<MaterialResponse>> list() {
        return ResponseEntity.ok(materialService.findAll());
    }

    @GetMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get material by ID")
    public ResponseEntity<MaterialResponse> getById(@PathVariable UUID id) {
        return ResponseEntity.ok(materialService.findById(id));
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Update a material")
    public ResponseEntity<MaterialResponse> update(
            @PathVariable UUID id,
            @Valid @RequestBody CreateMaterialRequest request) {
        return ResponseEntity.ok(materialService.createMaterial(request));
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(summary = "Delete a material")
    public ResponseEntity<Void> delete(@PathVariable UUID id) {
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/{id}/inventory")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get inventory for a material")
    public ResponseEntity<InventoryResponse> getInventory(@PathVariable UUID id) {
        return ResponseEntity.ok(materialService.getInventory(id));
    }
}
