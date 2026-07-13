package com.production.manager.presentation.controller;

import com.production.manager.application.dto.request.CreateStationRequest;
import com.production.manager.application.dto.response.StationResponse;
import com.production.manager.application.service.StationService;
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
@RequestMapping("/api/v1/stations")
@RequiredArgsConstructor
@Tag(name = "Stations", description = "Station management endpoints")
public class StationController {

    private final StationService stationService;

    @PostMapping
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Create a new station")
    public ResponseEntity<StationResponse> create(@Valid @RequestBody CreateStationRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(stationService.createStation(request));
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "List all stations")
    public ResponseEntity<List<StationResponse>> list(
            @RequestParam(required = false) UUID departmentId) {
        if (departmentId != null) {
            return ResponseEntity.ok(stationService.findByDepartmentId(departmentId));
        }
        return ResponseEntity.ok(stationService.findAll());
    }

    @GetMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get station by ID")
    public ResponseEntity<StationResponse> getById(@PathVariable UUID id) {
        return ResponseEntity.ok(stationService.findById(id));
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Update a station")
    public ResponseEntity<StationResponse> update(
            @PathVariable UUID id,
            @Valid @RequestBody CreateStationRequest request) {
        return ResponseEntity.ok(stationService.updateStation(id, request));
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(summary = "Delete a station")
    public ResponseEntity<Void> delete(@PathVariable UUID id) {
        return ResponseEntity.noContent().build();
    }
}
