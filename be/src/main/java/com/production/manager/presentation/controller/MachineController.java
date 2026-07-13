package com.production.manager.presentation.controller;

import com.production.manager.application.dto.request.CreateMachineRequest;
import com.production.manager.application.dto.request.RecordDowntimeRequest;
import com.production.manager.application.dto.request.UpdateMachineRequest;
import com.production.manager.application.dto.response.DowntimeResponse;
import com.production.manager.application.dto.response.MachineResponse;
import com.production.manager.application.service.DowntimeService;
import com.production.manager.application.service.MachineService;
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
@RequestMapping("/api/v1/machines")
@RequiredArgsConstructor
@Tag(name = "Machines", description = "Machine management and downtime endpoints")
public class MachineController {

    private final MachineService machineService;
    private final DowntimeService downtimeService;

    @PostMapping
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Create a new machine")
    public ResponseEntity<MachineResponse> create(@Valid @RequestBody CreateMachineRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(machineService.createMachine(request));
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "List all machines")
    public ResponseEntity<List<MachineResponse>> list() {
        return ResponseEntity.ok(machineService.findAvailableMachines());
    }

    @GetMapping("/available")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get available machines")
    public ResponseEntity<List<MachineResponse>> getAvailable() {
        return ResponseEntity.ok(machineService.findAvailableMachines());
    }

    @GetMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get machine by ID")
    public ResponseEntity<MachineResponse> getById(@PathVariable UUID id) {
        return ResponseEntity.ok(machineService.calculateOEE(id));
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Update a machine")
    public ResponseEntity<MachineResponse> update(
            @PathVariable UUID id,
            @Valid @RequestBody UpdateMachineRequest request) {
        return ResponseEntity.ok(machineService.updateMachine(id, request));
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(summary = "Delete a machine")
    public ResponseEntity<Void> delete(@PathVariable UUID id) {
        machineService.deleteMachine(id);
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/{id}/downtime")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER') or hasRole('SUPERVISOR')")
    @Operation(summary = "Record downtime for a machine")
    public ResponseEntity<DowntimeResponse> recordDowntime(
            @PathVariable UUID id,
            @Valid @RequestBody RecordDowntimeRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(downtimeService.recordDowntime(request));
    }

    @GetMapping("/{id}/downtime")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get downtime history for a machine")
    public ResponseEntity<List<DowntimeResponse>> getDowntimeHistory(@PathVariable UUID id) {
        return ResponseEntity.ok(downtimeService.findByMachineId(id));
    }
}
