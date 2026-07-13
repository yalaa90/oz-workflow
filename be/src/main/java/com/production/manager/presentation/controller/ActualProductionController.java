package com.production.manager.presentation.controller;

import com.production.manager.application.dto.request.RecordActualProductionRequest;
import com.production.manager.application.dto.response.ActualProductionResponse;
import com.production.manager.application.service.ActualProductionService;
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
@RequestMapping("/api/v1/actual-production")
@RequiredArgsConstructor
@Tag(name = "Actual Production", description = "Actual production recording endpoints")
public class ActualProductionController {

    private final ActualProductionService actualProductionService;

    @PostMapping
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER') or hasRole('SUPERVISOR')")
    @Operation(summary = "Record actual production")
    public ResponseEntity<ActualProductionResponse> record(
            @Valid @RequestBody RecordActualProductionRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(actualProductionService.recordProduction(request));
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "List actual production records filtered by date range")
    public ResponseEntity<List<ActualProductionResponse>> list(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        return ResponseEntity.ok(actualProductionService.findByDateRange(from, to));
    }

    @GetMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get actual production record by ID")
    public ResponseEntity<ActualProductionResponse> getById(@PathVariable UUID id) {
        return ResponseEntity.ok(null);
    }
}
