package com.production.manager.presentation.controller;

import com.production.manager.application.dto.request.CreateWorkerRequest;
import com.production.manager.application.dto.request.UpdateWorkerRequest;
import com.production.manager.application.dto.response.WorkerProductivityResponse;
import com.production.manager.application.dto.response.WorkerResponse;
import com.production.manager.application.service.WorkerService;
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
@RequestMapping("/api/v1/workers")
@RequiredArgsConstructor
@Tag(name = "Workers", description = "Worker management endpoints")
public class WorkerController {

    private final WorkerService workerService;

    @PostMapping
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Create a new worker")
    public ResponseEntity<WorkerResponse> create(@Valid @RequestBody CreateWorkerRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(workerService.createWorker(request));
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "List all workers")
    public ResponseEntity<List<WorkerResponse>> list() {
        return ResponseEntity.ok(workerService.findAll());
    }

    @GetMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get worker by ID")
    public ResponseEntity<WorkerResponse> getById(@PathVariable UUID id) {
        return ResponseEntity.ok(workerService.findById(id));
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Update a worker")
    public ResponseEntity<WorkerResponse> update(
            @PathVariable UUID id,
            @Valid @RequestBody UpdateWorkerRequest request) {
        return ResponseEntity.ok(workerService.updateWorker(id, request));
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Soft delete a worker")
    public ResponseEntity<Void> delete(@PathVariable UUID id) {
        workerService.deleteWorker(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/{id}/productivity")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get worker productivity data")
    public ResponseEntity<WorkerProductivityResponse> getProductivity(@PathVariable UUID id) {
        return ResponseEntity.ok(null);
    }
}
