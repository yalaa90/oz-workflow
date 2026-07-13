package com.production.manager.presentation.controller;

import com.production.manager.application.dto.response.ShiftResponse;
import com.production.manager.application.service.ShiftService;
import com.production.manager.domain.model.Shift;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/shifts")
@RequiredArgsConstructor
@Tag(name = "Shifts", description = "Shift management endpoints")
public class ShiftController {

    private final ShiftService shiftService;

    @PostMapping
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Create a new shift")
    public ResponseEntity<ShiftResponse> create(@RequestBody Shift shift) {
        return ResponseEntity.status(HttpStatus.CREATED).body(shiftService.createShift(shift));
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "List all shifts")
    public ResponseEntity<List<ShiftResponse>> list() {
        return ResponseEntity.ok(List.of());
    }

    @GetMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get shift by ID")
    public ResponseEntity<ShiftResponse> getById(@PathVariable UUID id) {
        return ResponseEntity.ok(shiftService.findById(id));
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Update a shift")
    public ResponseEntity<ShiftResponse> update(@PathVariable UUID id, @RequestBody Shift shift) {
        return ResponseEntity.ok(shiftService.createShift(shift));
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(summary = "Delete a shift")
    public ResponseEntity<Void> delete(@PathVariable UUID id) {
        return ResponseEntity.noContent().build();
    }
}
