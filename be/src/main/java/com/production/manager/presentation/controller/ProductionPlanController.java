package com.production.manager.presentation.controller;

import com.production.manager.application.dto.request.CreateProductionPlanRequest;
import com.production.manager.application.dto.response.ProductionPlanResponse;
import com.production.manager.application.service.ProductionPlanService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/production-plans")
@RequiredArgsConstructor
@Tag(name = "Production Plans", description = "Production plan management endpoints")
public class ProductionPlanController {

    private final ProductionPlanService productionPlanService;

    @PostMapping
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Create a production plan")
    public ResponseEntity<ProductionPlanResponse> create(@Valid @RequestBody CreateProductionPlanRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(productionPlanService.createPlan(request));
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "List production plans filtered by date range")
    public ResponseEntity<List<ProductionPlanResponse>> list(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        return ResponseEntity.ok(productionPlanService.findByDateRange(from, to));
    }

    @GetMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get production plan by ID")
    public ResponseEntity<ProductionPlanResponse> getById(@PathVariable UUID id) {
        return ResponseEntity.ok(productionPlanService.findById(id));
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Update a production plan")
    public ResponseEntity<ProductionPlanResponse> update(
            @PathVariable UUID id,
            @Valid @RequestBody CreateProductionPlanRequest request) {
        return ResponseEntity.ok(productionPlanService.createPlan(request));
    }
}
