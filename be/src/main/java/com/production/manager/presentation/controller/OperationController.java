package com.production.manager.presentation.controller;

import com.production.manager.application.dto.request.CreateOperationRequest;
import com.production.manager.application.dto.request.UpdateOperationRequest;
import com.production.manager.application.dto.response.OperationResponse;
import com.production.manager.application.service.OperationService;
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
@RequestMapping("/api/v1/operations")
@RequiredArgsConstructor
@Tag(name = "Operations", description = "Operation management endpoints")
public class OperationController {

    private final OperationService operationService;

    @PostMapping
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Create a new operation")
    public ResponseEntity<OperationResponse> create(@Valid @RequestBody CreateOperationRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(operationService.createOperation(request));
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "List operations, optionally filtered by work order ID")
    public ResponseEntity<List<OperationResponse>> list(
            @RequestParam(required = false) UUID workOrderId) {
        if (workOrderId != null) {
            return ResponseEntity.ok(operationService.findByWorkOrderId(workOrderId));
        }
        return ResponseEntity.ok(List.of());
    }

    @GetMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get operation by ID")
    public ResponseEntity<OperationResponse> getById(@PathVariable UUID id) {
        return ResponseEntity.ok(operationService.findById(id));
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Update an operation")
    public ResponseEntity<OperationResponse> update(
            @PathVariable UUID id,
            @Valid @RequestBody UpdateOperationRequest request) {
        return ResponseEntity.ok(operationService.updateOperation(id, request));
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Delete an operation")
    public ResponseEntity<Void> delete(@PathVariable UUID id) {
        operationService.deleteOperation(id);
        return ResponseEntity.noContent().build();
    }
}
