package com.production.manager.presentation.controller;

import com.production.manager.application.dto.request.*;
import com.production.manager.application.dto.response.*;
import com.production.manager.application.service.*;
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
@RequestMapping("/api/v1/worker-portal")
@RequiredArgsConstructor
@Tag(name = "Worker Portal", description = "Operator workstation endpoints")
public class WorkerPortalController {

    private final WorkerPortalService workerPortalService;
    private final WorkerAssignmentService workerAssignmentService;
    private final IssueService issueService;
    private final QualityIssueService qualityIssueService;
    private final AttendanceService attendanceService;

    @GetMapping("/{workerId}/dashboard")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get worker dashboard with aggregated data")
    public ResponseEntity<WorkerDashboardResponse> getDashboard(@PathVariable UUID workerId) {
        return ResponseEntity.ok(workerPortalService.getDashboard(workerId));
    }

    @GetMapping("/{workerId}/work-orders")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get work orders assigned to the worker")
    public ResponseEntity<List<WorkerAssignmentResponse>> getMyWorkOrders(@PathVariable UUID workerId) {
        return ResponseEntity.ok(workerPortalService.getMyWorkOrders(workerId));
    }

    @GetMapping("/{workerId}/current-operation")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get the worker's currently active operation")
    public ResponseEntity<OperationExecutionDetailResponse> getCurrentOperation(@PathVariable UUID workerId) {
        return ResponseEntity.ok(workerPortalService.getCurrentOperation(workerId));
    }

    @PostMapping("/operations/{operationId}/start")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Start an operation")
    public ResponseEntity<OperationExecutionDetailResponse> startOperation(
            @PathVariable UUID operationId,
            @Valid @RequestBody StartOperationRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(workerPortalService.startOperation(operationId, request));
    }

    @PostMapping("/operations/{operationId}/pause")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Pause an active operation")
    public ResponseEntity<OperationExecutionDetailResponse> pauseOperation(
            @PathVariable UUID operationId,
            @Valid @RequestBody PauseOperationRequest request) {
        return ResponseEntity.ok(workerPortalService.pauseOperation(operationId, request));
    }

    @PostMapping("/operations/{operationId}/resume")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Resume a paused operation")
    public ResponseEntity<OperationExecutionDetailResponse> resumeOperation(
            @PathVariable UUID operationId,
            @RequestParam UUID workerId) {
        return ResponseEntity.ok(workerPortalService.resumeOperation(operationId, workerId));
    }

    @PostMapping("/operations/{operationId}/finish")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Finish an operation")
    public ResponseEntity<OperationExecutionDetailResponse> finishOperation(
            @PathVariable UUID operationId,
            @Valid @RequestBody FinishOperationRequest request) {
        return ResponseEntity.ok(workerPortalService.finishOperation(operationId, request));
    }

    @PostMapping("/operations/{operationId}/scan-barcode")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Scan a barcode for an operation")
    public ResponseEntity<ScanResultResponse> scanBarcode(
            @PathVariable UUID operationId,
            @Valid @RequestBody ScanBarcodeRequest request) {
        return ResponseEntity.ok(workerPortalService.scanBarcode(request));
    }

    @PostMapping("/operations/{operationId}/scan-qr")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Scan a QR code for an operation")
    public ResponseEntity<ScanResultResponse> scanQr(
            @PathVariable UUID operationId,
            @Valid @RequestBody ScanQrRequest request) {
        return ResponseEntity.ok(workerPortalService.scanQr(request));
    }

    @PostMapping("/operations/{operationId}/confirm-material")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Confirm material usage for an operation")
    public ResponseEntity<MaterialConfirmationResponse> confirmMaterial(
            @PathVariable UUID operationId,
            @Valid @RequestBody ConfirmMaterialRequest request) {
        return ResponseEntity.ok(new MaterialConfirmationResponse(
                operationId, request.materialId(), null, request.quantity(),
                true, java.time.LocalDateTime.now()));
    }

    @PostMapping("/operations/{operationId}/report-issue")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Report an issue from the operator workstation")
    public ResponseEntity<IssueResponse> reportIssue(
            @PathVariable UUID operationId,
            @Valid @RequestBody ReportIssueRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(issueService.reportIssue(request));
    }

    @PostMapping("/operations/{operationId}/machine-breakdown")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Report a machine breakdown")
    public ResponseEntity<Void> reportMachineBreakdown(
            @PathVariable UUID operationId,
            @Valid @RequestBody ReportMachineBreakdownRequest request) {
        workerPortalService.reportMachineBreakdown(request);
        return ResponseEntity.status(HttpStatus.CREATED).build();
    }

    @PostMapping("/operations/{operationId}/quality-issue")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Submit a quality issue report")
    public ResponseEntity<QualityIssueResponse> submitQualityIssue(
            @PathVariable UUID operationId,
            @Valid @RequestBody ReportQualityIssueRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(qualityIssueService.reportQualityIssue(request));
    }

    @PostMapping("/operations/{operationId}/notes")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Add operator notes to an operation")
    public ResponseEntity<Void> addOperatorNote(
            @PathVariable UUID operationId,
            @Valid @RequestBody SubmitOperatorNoteRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).build();
    }

    @PostMapping("/operations/{operationId}/attachments")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Upload an image for an operation")
    public ResponseEntity<AttachmentResponse> uploadImage(
            @PathVariable UUID operationId,
            @Valid @RequestBody UploadImageRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(workerPortalService.uploadImage(operationId, request));
    }

    @GetMapping("/operations/{operationId}/instructions")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "View work instructions for an operation")
    public ResponseEntity<WorkInstructionResponse> viewInstructions(@PathVariable UUID operationId) {
        return ResponseEntity.ok(workerPortalService.viewInstructions(operationId));
    }

    @GetMapping("/operations/{operationId}/drawings")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "View drawings for an operation")
    public ResponseEntity<List<AttachmentResponse>> viewDrawings(@PathVariable UUID operationId) {
        return ResponseEntity.ok(workerPortalService.viewDrawings(operationId));
    }

    @GetMapping("/operations/{operationId}/history")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get operation execution history")
    public ResponseEntity<List<OperationExecutionDetailResponse>> getOperationHistory(
            @PathVariable UUID operationId) {
        return ResponseEntity.ok(workerPortalService.getOperationHistory(operationId));
    }

    @GetMapping("/{workerId}/performance")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get daily performance summary")
    public ResponseEntity<DailyPerformanceResponse> getDailyPerformance(
            @PathVariable UUID workerId,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return ResponseEntity.ok(workerPortalService.getDailyPerformance(workerId, date != null ? date : LocalDate.now()));
    }

    @PostMapping("/{workerId}/attendance")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Clock in or update attendance")
    public ResponseEntity<AttendanceResponse> clockIn(
            @PathVariable UUID workerId,
            @Valid @RequestBody CreateAttendanceRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(attendanceService.clockIn(request));
    }

    @PostMapping("/{workerId}/attendance/clock-out")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Clock out")
    public ResponseEntity<AttendanceResponse> clockOut(@PathVariable UUID workerId) {
        return ResponseEntity.ok(attendanceService.clockOut(workerId));
    }

    @GetMapping("/{workerId}/attendance")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get attendance history")
    public ResponseEntity<List<AttendanceResponse>> getAttendanceHistory(
            @PathVariable UUID workerId,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        return ResponseEntity.ok(attendanceService.getAttendanceHistory(workerId, from, to));
    }

    @GetMapping("/{workerId}/shift-info")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get current shift information")
    public ResponseEntity<ShiftInfoResponse> getShiftInfo(@PathVariable UUID workerId) {
        return ResponseEntity.ok(workerPortalService.getShiftInfo(workerId));
    }

    @GetMapping("/issues")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "List all open issues")
    public ResponseEntity<List<IssueResponse>> getOpenIssues() {
        return ResponseEntity.ok(issueService.findOpenIssues());
    }

    @PutMapping("/issues/{id}/resolve")
    @PreAuthorize("hasRole('SUPERVISOR') or hasRole('ADMIN')")
    @Operation(summary = "Resolve an issue")
    public ResponseEntity<IssueResponse> resolveIssue(
            @PathVariable UUID id,
            @RequestParam String resolution) {
        return ResponseEntity.ok(issueService.resolveIssue(id, resolution));
    }

    @PostMapping("/assignments")
    @PreAuthorize("hasRole('SUPERVISOR') or hasRole('ADMIN')")
    @Operation(summary = "Create a worker assignment")
    public ResponseEntity<WorkerAssignmentResponse> createAssignment(
            @Valid @RequestBody CreateWorkerAssignmentRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(workerAssignmentService.createAssignment(request));
    }
}
