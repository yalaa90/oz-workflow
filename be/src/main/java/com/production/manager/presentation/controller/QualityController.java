package com.production.manager.presentation.controller;

import com.production.manager.application.dto.request.RecordQualityInspectionRequest;
import com.production.manager.application.dto.response.DefectResponse;
import com.production.manager.application.dto.response.QualityInspectionResponse;
import com.production.manager.application.service.QualityService;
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
@RequestMapping("/api/v1/quality")
@RequiredArgsConstructor
@Tag(name = "Quality", description = "Quality inspection and defect management endpoints")
public class QualityController {

    private final QualityService qualityService;

    @PostMapping("/inspections")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER') or hasRole('QUALITY_INSPECTOR')")
    @Operation(summary = "Record a quality inspection")
    public ResponseEntity<QualityInspectionResponse> recordInspection(
            @Valid @RequestBody RecordQualityInspectionRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(qualityService.recordInspection(request));
    }

    @GetMapping("/inspections")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "List quality inspections")
    public ResponseEntity<List<QualityInspectionResponse>> listInspections(
            @RequestParam(required = false) UUID workOrderId) {
        if (workOrderId != null) {
            return ResponseEntity.ok(qualityService.findByWorkOrderId(workOrderId));
        }
        return ResponseEntity.ok(List.of());
    }

    @GetMapping("/inspections/{id}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get quality inspection by ID")
    public ResponseEntity<QualityInspectionResponse> getInspectionById(@PathVariable UUID id) {
        return ResponseEntity.ok(null);
    }

    @GetMapping("/defects")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "List all defects")
    public ResponseEntity<List<DefectResponse>> listDefects() {
        return ResponseEntity.ok(List.of());
    }

    @GetMapping("/inspections/{id}/defects")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get defects for a specific inspection")
    public ResponseEntity<List<DefectResponse>> getDefectsByInspection(@PathVariable UUID id) {
        return ResponseEntity.ok(qualityService.findDefectsByInspectionId(id));
    }
}
