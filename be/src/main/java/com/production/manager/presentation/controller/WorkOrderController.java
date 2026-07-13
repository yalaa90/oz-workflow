package com.production.manager.presentation.controller;

import com.production.manager.application.dto.request.CreateWorkOrderRequest;
import com.production.manager.application.dto.request.UpdateWorkOrderRequest;
import com.production.manager.application.dto.request.CreateCommentRequest;
import com.production.manager.application.dto.response.*;
import com.production.manager.application.service.*;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/work-orders")
@RequiredArgsConstructor
@Tag(name = "Work Orders", description = "Work order management endpoints")
public class WorkOrderController {

    private final WorkOrderService workOrderService;
    private final CommentService commentService;
    private final AttachmentService attachmentService;

    @PostMapping
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Create a new work order")
    public ResponseEntity<WorkOrderResponse> create(@Valid @RequestBody CreateWorkOrderRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(workOrderService.createWorkOrder(request));
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "List all work orders with pagination")
    public ResponseEntity<Page<WorkOrderListResponse>> list(
            @PageableDefault(size = 20, sort = "createdAt") Pageable pageable) {
        return ResponseEntity.ok(workOrderService.findAll(pageable));
    }

    @GetMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get work order by ID")
    public ResponseEntity<WorkOrderResponse> getById(@PathVariable UUID id) {
        return ResponseEntity.ok(workOrderService.findById(id));
    }

    @PutMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Update a work order")
    public ResponseEntity<WorkOrderResponse> update(
            @PathVariable UUID id,
            @Valid @RequestBody UpdateWorkOrderRequest request) {
        return ResponseEntity.ok(workOrderService.updateWorkOrder(id, request));
    }

    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Soft delete a work order")
    public ResponseEntity<Void> delete(@PathVariable UUID id) {
        workOrderService.cancelWorkOrder(id, "Soft deleted");
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/{id}/start")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER') or hasRole('SUPERVISOR')")
    @Operation(summary = "Start a work order")
    public ResponseEntity<WorkOrderResponse> start(@PathVariable UUID id) {
        return ResponseEntity.ok(workOrderService.startWorkOrder(id));
    }

    @PostMapping("/{id}/complete")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER') or hasRole('SUPERVISOR')")
    @Operation(summary = "Complete a work order")
    public ResponseEntity<WorkOrderResponse> complete(@PathVariable UUID id) {
        return ResponseEntity.ok(workOrderService.completeWorkOrder(id));
    }

    @PostMapping("/{id}/cancel")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Cancel a work order")
    public ResponseEntity<WorkOrderResponse> cancel(
            @PathVariable UUID id,
            @RequestParam(required = false) String reason) {
        return ResponseEntity.ok(workOrderService.cancelWorkOrder(id, reason));
    }

    @PostMapping("/{id}/hold")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER') or hasRole('SUPERVISOR')")
    @Operation(summary = "Put a work order on hold")
    public ResponseEntity<WorkOrderResponse> hold(
            @PathVariable UUID id,
            @RequestParam(required = false) String reason) {
        return ResponseEntity.ok(workOrderService.holdWorkOrder(id, reason));
    }

    @GetMapping("/{id}/history")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get work order history")
    public ResponseEntity<List<WorkOrderHistoryResponse>> getHistory(@PathVariable UUID id) {
        return ResponseEntity.ok(workOrderService.getHistory(id));
    }

    @GetMapping("/{id}/comments")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get comments for a work order")
    public ResponseEntity<List<CommentResponse>> getComments(@PathVariable UUID id) {
        return ResponseEntity.ok(commentService.findByWorkOrderId(id));
    }

    @PostMapping("/{id}/comments")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Add a comment to a work order")
    public ResponseEntity<CommentResponse> addComment(
            @PathVariable UUID id,
            @Valid @RequestBody CreateCommentRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(commentService.createComment(request, null, null));
    }

    @GetMapping("/{id}/attachments")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get attachments for a work order")
    public ResponseEntity<List<AttachmentResponse>> getAttachments(@PathVariable UUID id) {
        return ResponseEntity.ok(attachmentService.findByWorkOrderId(id));
    }

    @PostMapping("/{id}/attachments")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Add an attachment to a work order")
    public ResponseEntity<AttachmentResponse> addAttachment(
            @PathVariable UUID id,
            @RequestBody AttachmentResponse attachment) {
        return ResponseEntity.status(HttpStatus.CREATED).body(null);
    }

    @PostMapping("/bulk")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Bulk create work orders")
    public ResponseEntity<List<WorkOrderResponse>> bulkCreate(
            @Valid @RequestBody List<CreateWorkOrderRequest> requests) {
        List<WorkOrderResponse> created = requests.stream()
                .map(workOrderService::createWorkOrder)
                .toList();
        return ResponseEntity.status(HttpStatus.CREATED).body(created);
    }

    @PutMapping("/bulk-status")
    @PreAuthorize("hasRole('ADMIN') or hasRole('PRODUCTION_MANAGER')")
    @Operation(summary = "Bulk update work order statuses")
    public ResponseEntity<Void> bulkStatusUpdate(
            @RequestBody List<UUID> ids,
            @RequestParam String status) {
        return ResponseEntity.ok().build();
    }
}
