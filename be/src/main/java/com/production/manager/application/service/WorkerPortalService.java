package com.production.manager.application.service;

import com.production.manager.application.dto.request.*;
import com.production.manager.application.dto.response.*;
import com.production.manager.domain.event.*;
import com.production.manager.domain.exception.*;
import com.production.manager.domain.model.*;
import com.production.manager.domain.port.out.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Slf4j
@Service
@RequiredArgsConstructor
public class WorkerPortalService {

    private final WorkerRepository workerRepository;
    private final WorkOrderRepository workOrderRepository;
    private final OperationRepository operationRepository;
    private final MachineRepository machineRepository;
    private final WorkerAssignmentRepository workerAssignmentRepository;
    private final OperationExecutionRepository operationExecutionRepository;
    private final DowntimeRepository downtimeRepository;
    private final AttachmentRepository attachmentRepository;
    private final ShiftRepository shiftRepository;
    private final EventPublisher eventPublisher;

    @Transactional(readOnly = true)
    public WorkerDashboardResponse getDashboard(UUID workerId) {
        Worker worker = workerRepository.findById(workerId)
                .orElseThrow(() -> new WorkerNotFoundException("Worker not found: " + workerId));

        List<WorkerAssignment> activeAssignments = workerAssignmentRepository
                .findByWorkerIdAndStatus(workerId, WorkerAssignmentStatus.IN_PROGRESS);

        List<WorkerAssignment> assignedOrders = workerAssignmentRepository
                .findByWorkerIdAndStatus(workerId, WorkerAssignmentStatus.ASSIGNED);

        WorkerAssignment currentAssignment = !activeAssignments.isEmpty() ? activeAssignments.get(0) : null;
        WorkerDashboardResponse.CurrentOperationSummary currentOp = null;

        if (currentAssignment != null && currentAssignment.getOperationId() != null) {
            Operation operation = operationRepository.findById(currentAssignment.getOperationId()).orElse(null);
            if (operation != null) {
                String machineName = null;
                if (operation.getMachineId() != null) {
                    machineName = machineRepository.findById(operation.getMachineId())
                            .map(Machine::getName).orElse(null);
                }
                OperationExecution activeExecution = operationExecutionRepository
                        .findActiveExecutionByOperationId(operation.getId()).orElse(null);

                currentOp = new WorkerDashboardResponse.CurrentOperationSummary(
                        operation.getId(),
                        operation.getName(),
                        resolveWorkOrderNumber(operation.getWorkOrderId()),
                        machineName,
                        operation.getPlannedDurationMinutes(),
                        activeExecution != null ? activeExecution.getStartTime() : null,
                        activeExecution != null ? activeExecution.getStatus().name() : null
                );
            }
        }

        List<WorkerDashboardResponse.AssignedWorkOrderSummary> workOrderSummaries = new ArrayList<>();
        List<WorkerAssignment> allAssignments = workerAssignmentRepository.findByWorkerId(workerId);
        java.util.Set<UUID> seenWorkOrderIds = new java.util.HashSet<>();
        for (WorkerAssignment a : allAssignments) {
            if (a.getWorkOrderId() != null && seenWorkOrderIds.add(a.getWorkOrderId())) {
                WorkOrder wo = workOrderRepository.findById(a.getWorkOrderId()).orElse(null);
                if (wo != null) {
                    List<Operation> ops = operationRepository.findByWorkOrderId(wo.getId());
                    long completed = ops.stream().filter(o -> o.getStatus() == OperationStatus.COMPLETED).count();
                    workOrderSummaries.add(new WorkerDashboardResponse.AssignedWorkOrderSummary(
                            wo.getId(), wo.getOrderNumber(), wo.getProductName(),
                            wo.getStatus().name(), ops.size(), (int) completed));
                }
            }
        }

        Shift shift = null;
        if (worker.getShiftId() != null) {
            shift = shiftRepository.findById(worker.getShiftId()).orElse(null);
        }

        DailyPerformanceResponse perf = calculateDailyPerformance(workerId, LocalDate.now());
        int todayCompleted = perf != null ? perf.operationsCompleted() : 0;

        return new WorkerDashboardResponse(
                worker.getId(),
                worker.getFirstName() + " " + worker.getLastName(),
                shift != null ? shift.getName() : null,
                null,
                currentOp,
                workOrderSummaries,
                new WorkerDashboardResponse.DailyPerformanceSummary(
                        todayCompleted,
                        perf != null ? perf.totalQuantityProduced() : BigDecimal.ZERO,
                        perf != null ? perf.efficiency() : BigDecimal.ZERO,
                        perf != null ? perf.totalActiveMinutes() : 0),
                0,
                todayCompleted
        );
    }

    @Transactional(readOnly = true)
    public List<WorkerAssignmentResponse> getMyWorkOrders(UUID workerId) {
        workerRepository.findById(workerId)
                .orElseThrow(() -> new WorkerNotFoundException("Worker not found: " + workerId));
        return workerAssignmentRepository.findByWorkerId(workerId).stream()
                .map(this::buildAssignmentResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public OperationExecutionDetailResponse getCurrentOperation(UUID workerId) {
        Worker worker = workerRepository.findById(workerId)
                .orElseThrow(() -> new WorkerNotFoundException("Worker not found: " + workerId));

        List<WorkerAssignment> activeAssignments = workerAssignmentRepository
                .findByWorkerIdAndStatus(workerId, WorkerAssignmentStatus.IN_PROGRESS);

        if (activeAssignments.isEmpty()) {
            return null;
        }

        WorkerAssignment assignment = activeAssignments.get(0);
        if (assignment.getOperationId() == null) {
            return null;
        }

        Operation operation = operationRepository.findById(assignment.getOperationId())
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + assignment.getOperationId()));

        OperationExecution activeExecution = operationExecutionRepository
                .findActiveExecutionByOperationId(operation.getId()).orElse(null);

        String machineName = null;
        if (operation.getMachineId() != null) {
            machineName = machineRepository.findById(operation.getMachineId())
                    .map(Machine::getName).orElse(null);
        }

        long durationMinutes = 0;
        if (activeExecution != null && activeExecution.getStartTime() != null) {
            LocalDateTime endTime = activeExecution.getEndTime() != null ? activeExecution.getEndTime() : LocalDateTime.now();
            durationMinutes = Duration.between(activeExecution.getStartTime(), endTime).toMinutes();
        }

        return new OperationExecutionDetailResponse(
                activeExecution != null ? activeExecution.getId() : null,
                operation.getId(),
                workerId,
                worker.getFirstName() + " " + worker.getLastName(),
                operation.getMachineId(),
                machineName,
                activeExecution != null ? activeExecution.getStartTime() : null,
                activeExecution != null ? activeExecution.getEndTime() : null,
                activeExecution != null ? activeExecution.getQuantityProduced() : null,
                activeExecution != null ? activeExecution.getQuantityScrapped() : null,
                activeExecution != null ? activeExecution.getStatus() : null,
                activeExecution != null ? activeExecution.getNotes() : null,
                durationMinutes
        );
    }

    @Transactional
    public OperationExecutionDetailResponse startOperation(UUID operationId, StartOperationRequest request) {
        Worker worker = workerRepository.findById(request.workerId())
                .orElseThrow(() -> new WorkerNotFoundException("Worker not found: " + request.workerId()));

        Operation operation = operationRepository.findById(operationId)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + operationId));

        if (operation.getStatus() == OperationStatus.COMPLETED) {
            throw new InvalidOperationStateException("Cannot start a completed operation");
        }

        boolean hasActiveExecution = operationExecutionRepository
                .findActiveExecutionByOperationId(operationId).isPresent();
        if (hasActiveExecution) {
            throw new InvalidOperationStateException("Operation already has an active execution");
        }

        OperationExecution execution = new OperationExecution();
        execution.setOperationId(operationId);
        execution.setWorkerId(request.workerId());
        execution.setMachineId(request.machineId());
        execution.setStartTime(LocalDateTime.now());
        execution.setStatus(OperationExecutionStatus.STARTED);
        execution.setQuantityProduced(BigDecimal.ZERO);
        execution.setQuantityScrapped(BigDecimal.ZERO);
        OperationExecution saved = operationExecutionRepository.save(execution);

        operation.setStatus(OperationStatus.IN_PROGRESS);
        operation.setWorkerId(request.workerId());
        operation.setMachineId(request.machineId());
        operationRepository.save(operation);

        eventPublisher.publish(new OperationStartedEvent(operationId, operation.getWorkOrderId(), request.machineId(), request.workerId()));

        String machineName = machineRepository.findById(request.machineId())
                .map(Machine::getName).orElse(null);
        long durationMinutes = Duration.between(saved.getStartTime(), LocalDateTime.now()).toMinutes();

        return new OperationExecutionDetailResponse(
                saved.getId(), operationId, request.workerId(),
                worker.getFirstName() + " " + worker.getLastName(),
                request.machineId(), machineName,
                saved.getStartTime(), null, saved.getQuantityProduced(), saved.getQuantityScrapped(),
                saved.getStatus(), null, durationMinutes
        );
    }

    @Transactional
    public OperationExecutionDetailResponse pauseOperation(UUID operationId, PauseOperationRequest request) {
        Operation operation = operationRepository.findById(operationId)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + operationId));

        OperationExecution activeExecution = operationExecutionRepository
                .findActiveExecutionByOperationId(operationId)
                .orElseThrow(() -> new InvalidOperationStateException("No active execution found for operation"));

        if (activeExecution.getStatus() != OperationExecutionStatus.STARTED) {
            throw new InvalidOperationStateException("Can only pause a started execution, current status: " + activeExecution.getStatus());
        }

        activeExecution.setEndTime(LocalDateTime.now());
        activeExecution.setStatus(OperationExecutionStatus.PAUSED);
        activeExecution.setNotes(request.reason());
        operationExecutionRepository.save(activeExecution);

        eventPublisher.publish(new OperationPausedEvent(operationId, activeExecution.getId(), activeExecution.getWorkerId(), request.reason()));

        long durationMinutes = Duration.between(activeExecution.getStartTime(), activeExecution.getEndTime()).toMinutes();

        return new OperationExecutionDetailResponse(
                activeExecution.getId(), operationId, activeExecution.getWorkerId(),
                null, activeExecution.getMachineId(), null,
                activeExecution.getStartTime(), activeExecution.getEndTime(),
                activeExecution.getQuantityProduced(), activeExecution.getQuantityScrapped(),
                activeExecution.getStatus(), activeExecution.getNotes(), durationMinutes
        );
    }

    @Transactional
    public OperationExecutionDetailResponse resumeOperation(UUID operationId, UUID workerId) {
        Operation operation = operationRepository.findById(operationId)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + operationId));

        Worker worker = workerRepository.findById(workerId)
                .orElseThrow(() -> new WorkerNotFoundException("Worker not found: " + workerId));

        List<OperationExecution> executions = operationExecutionRepository.findByOperationId(operationId);
        boolean hasPaused = executions.stream()
                .anyMatch(e -> e.getStatus() == OperationExecutionStatus.PAUSED);
        if (!hasPaused) {
            throw new InvalidOperationStateException("No paused execution found to resume");
        }

        OperationExecution newExecution = new OperationExecution();
        newExecution.setOperationId(operationId);
        newExecution.setWorkerId(workerId);
        newExecution.setStartTime(LocalDateTime.now());
        newExecution.setStatus(OperationExecutionStatus.STARTED);
        newExecution.setQuantityProduced(BigDecimal.ZERO);
        newExecution.setQuantityScrapped(BigDecimal.ZERO);
        OperationExecution saved = operationExecutionRepository.save(newExecution);

        eventPublisher.publish(new OperationResumedEvent(operationId, workerId));

        return new OperationExecutionDetailResponse(
                saved.getId(), operationId, workerId,
                worker.getFirstName() + " " + worker.getLastName(),
                saved.getMachineId(), null,
                saved.getStartTime(), null, BigDecimal.ZERO, BigDecimal.ZERO,
                saved.getStatus(), null, 0L
        );
    }

    @Transactional
    public OperationExecutionDetailResponse finishOperation(UUID operationId, FinishOperationRequest request) {
        Operation operation = operationRepository.findById(operationId)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + operationId));

        OperationExecution activeExecution = operationExecutionRepository
                .findActiveExecutionByOperationId(operationId)
                .orElseThrow(() -> new InvalidOperationStateException("No active execution found for operation"));

        if (activeExecution.getStatus() != OperationExecutionStatus.STARTED) {
            throw new InvalidOperationStateException("Can only finish a started execution, current status: " + activeExecution.getStatus());
        }

        activeExecution.setEndTime(LocalDateTime.now());
        activeExecution.setStatus(OperationExecutionStatus.COMPLETED);
        activeExecution.setQuantityProduced(request.quantityProduced());
        activeExecution.setQuantityScrapped(request.quantityScrapped() != null ? request.quantityScrapped() : BigDecimal.ZERO);
        activeExecution.setNotes(request.notes());
        operationExecutionRepository.save(activeExecution);

        operation.setStatus(OperationStatus.COMPLETED);
        int totalMinutes = (int) Duration.between(operation.getCreatedAt(), LocalDateTime.now()).toMinutes();
        operation.setActualDurationMinutes(totalMinutes);
        operation.setQuantity(request.quantityProduced());
        operation.setDefectQuantity(request.quantityScrapped() != null ? request.quantityScrapped() : BigDecimal.ZERO);
        operationRepository.save(operation);

        eventPublisher.publish(new OperationFinishedEvent(operationId, operation.getWorkOrderId(),
                request.quantityProduced().intValue()));

        long durationMinutes = Duration.between(activeExecution.getStartTime(), activeExecution.getEndTime()).toMinutes();

        String workerName = null;
        if (activeExecution.getWorkerId() != null) {
            workerName = workerRepository.findById(activeExecution.getWorkerId())
                    .map(w -> w.getFirstName() + " " + w.getLastName()).orElse(null);
        }
        String machineName = null;
        if (activeExecution.getMachineId() != null) {
            machineName = machineRepository.findById(activeExecution.getMachineId())
                    .map(Machine::getName).orElse(null);
        }

        return new OperationExecutionDetailResponse(
                activeExecution.getId(), operationId, activeExecution.getWorkerId(),
                workerName,
                activeExecution.getMachineId(), machineName,
                activeExecution.getStartTime(), activeExecution.getEndTime(),
                activeExecution.getQuantityProduced(), activeExecution.getQuantityScrapped(),
                activeExecution.getStatus(), activeExecution.getNotes(), durationMinutes
        );
    }

    @Transactional(readOnly = true)
    public ScanResultResponse scanBarcode(ScanBarcodeRequest request) {
        workerRepository.findById(request.workerId())
                .orElseThrow(() -> new WorkerNotFoundException("Worker not found: " + request.workerId()));

        Operation operation = operationRepository.findById(request.operationId())
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + request.operationId()));

        WorkOrder workOrder = workOrderRepository.findById(operation.getWorkOrderId()).orElse(null);

        return new ScanResultResponse(
                true,
                operation.getId(),
                operation.getName(),
                workOrder != null ? workOrder.getOrderNumber() : null,
                workOrder != null ? workOrder.getProductName() : null,
                "Barcode scanned successfully",
                LocalDateTime.now()
        );
    }

    @Transactional(readOnly = true)
    public ScanResultResponse scanQr(ScanQrRequest request) {
        workerRepository.findById(request.workerId())
                .orElseThrow(() -> new WorkerNotFoundException("Worker not found: " + request.workerId()));

        Operation operation = operationRepository.findById(request.operationId())
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + request.operationId()));

        WorkOrder workOrder = workOrderRepository.findById(operation.getWorkOrderId()).orElse(null);

        return new ScanResultResponse(
                true,
                operation.getId(),
                operation.getName(),
                workOrder != null ? workOrder.getOrderNumber() : null,
                workOrder != null ? workOrder.getProductName() : null,
                "QR code scanned successfully",
                LocalDateTime.now()
        );
    }

    @Transactional(readOnly = true)
    public WorkInstructionResponse viewInstructions(UUID operationId) {
        Operation operation = operationRepository.findById(operationId)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + operationId));

        List<AttachmentResponse> attachments = attachmentRepository.findByWorkOrderId(operation.getWorkOrderId()).stream()
                .map(a -> new AttachmentResponse(
                        a.getId(), a.getWorkOrderId(), a.getFileName(), a.getFileUrl(), a.getFileType(),
                        a.getFileSize(), a.getUploadedById(), a.getUploadedByName(), a.getUploadedAt()))
                .toList();

        return new WorkInstructionResponse(
                operation.getId(),
                operation.getName(),
                operation.getOperationType() != null ? operation.getOperationType().name() : null,
                operation.getDescription(),
                List.of("Follow standard operating procedure", "Wear required PPE", "Check machine before starting"),
                List.of("Ensure machine is locked out before maintenance", "Report any safety hazards immediately"),
                List.of("Quality check at 10%, 50%, and 100% completion", "Document any deviations"),
                attachments
        );
    }

    @Transactional(readOnly = true)
    public List<AttachmentResponse> viewDrawings(UUID operationId) {
        Operation operation = operationRepository.findById(operationId)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + operationId));

        return attachmentRepository.findByWorkOrderId(operation.getWorkOrderId()).stream()
                .filter(a -> a.getFileType() != null && (a.getFileType().contains("image") || a.getFileType().contains("pdf")))
                .map(a -> new AttachmentResponse(
                        a.getId(), a.getWorkOrderId(), a.getFileName(), a.getFileUrl(), a.getFileType(),
                        a.getFileSize(), a.getUploadedById(), a.getUploadedByName(), a.getUploadedAt()))
                .toList();
    }

    @Transactional
    public AttachmentResponse uploadImage(UUID operationId, UploadImageRequest request) {
        Operation operation = operationRepository.findById(operationId)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + operationId));

        Attachment attachment = new Attachment();
        attachment.setWorkOrderId(operation.getWorkOrderId());
        attachment.setFileName(request.fileName());
        attachment.setFileUrl("/uploads/" + request.fileName());
        attachment.setFileType(request.fileType());
        attachment.setFileSize(request.fileSize());
        attachment.setUploadedAt(LocalDateTime.now());
        Attachment saved = attachmentRepository.save(attachment);

        return new AttachmentResponse(
                saved.getId(), saved.getWorkOrderId(), saved.getFileName(), saved.getFileUrl(), saved.getFileType(),
                saved.getFileSize(), saved.getUploadedById(), saved.getUploadedByName(), saved.getUploadedAt());
    }

    @Transactional
    public void reportMachineBreakdown(ReportMachineBreakdownRequest request) {
        workerRepository.findById(request.workerId())
                .orElseThrow(() -> new WorkerNotFoundException("Worker not found: " + request.workerId()));

        Downtime downtime = new Downtime();
        downtime.setMachineId(request.machineId());
        downtime.setStartTime(LocalDateTime.now());
        downtime.setReason(DowntimeReason.MECHANICAL_FAILURE);
        downtime.setDescription(request.description());
        downtime.setSeverity(request.severity());
        downtimeRepository.save(downtime);

        eventPublisher.publish(new MachineFailureReportedEvent(
                request.machineId(), request.workerId(), request.operationId(), request.description()));
    }

    @Transactional(readOnly = true)
    public List<OperationExecutionDetailResponse> getOperationHistory(UUID operationId) {
        return operationExecutionRepository.findByOperationId(operationId).stream()
                .map(this::buildExecutionResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public DailyPerformanceResponse getDailyPerformance(UUID workerId, LocalDate date) {
        return calculateDailyPerformance(workerId, date);
    }

    @Transactional(readOnly = true)
    public ShiftInfoResponse getShiftInfo(UUID workerId) {
        Worker worker = workerRepository.findById(workerId)
                .orElseThrow(() -> new WorkerNotFoundException("Worker not found: " + workerId));

        if (worker.getShiftId() == null) {
            return null;
        }

        Shift shift = shiftRepository.findById(worker.getShiftId())
                .orElseThrow(() -> new DomainException("Shift not found: " + worker.getShiftId()));

        LocalTime now = LocalTime.now();
        boolean isCurrentlyWorking = shift.getStartTime().isBefore(shift.getEndTime())
                ? !now.isBefore(shift.getStartTime()) && !now.isAfter(shift.getEndTime())
                : !now.isBefore(shift.getStartTime()) || !now.isAfter(shift.getEndTime());

        return new ShiftInfoResponse(
                shift.getId(),
                shift.getName(),
                shift.getStartTime(),
                shift.getEndTime(),
                isCurrentlyWorking,
                worker.getShiftId()
        );
    }

    private DailyPerformanceResponse calculateDailyPerformance(UUID workerId, LocalDate date) {
        List<OperationExecution> executions = operationExecutionRepository
                .findByWorkerIdAndDateBetween(workerId, date.atStartOfDay(), date.atTime(LocalTime.MAX));

        int started = 0;
        int completed = 0;
        int paused = 0;
        BigDecimal totalProduced = BigDecimal.ZERO;
        BigDecimal totalScrapped = BigDecimal.ZERO;
        long totalActiveMinutes = 0;

        for (OperationExecution exec : executions) {
            if (exec.getStatus() == OperationExecutionStatus.STARTED || exec.getStatus() == OperationExecutionStatus.COMPLETED) {
                started++;
            }
            if (exec.getStatus() == OperationExecutionStatus.COMPLETED) {
                completed++;
            }
            if (exec.getStatus() == OperationExecutionStatus.PAUSED) {
                paused++;
            }
            if (exec.getQuantityProduced() != null) {
                totalProduced = totalProduced.add(exec.getQuantityProduced());
            }
            if (exec.getQuantityScrapped() != null) {
                totalScrapped = totalScrapped.add(exec.getQuantityScrapped());
            }
            if (exec.getStartTime() != null) {
                LocalDateTime endTime = exec.getEndTime() != null ? exec.getEndTime() : LocalDateTime.now();
                totalActiveMinutes += Duration.between(exec.getStartTime(), endTime).toMinutes();
            }
        }

        BigDecimal efficiency = BigDecimal.ZERO;
        if (totalActiveMinutes > 0 && totalProduced.compareTo(BigDecimal.ZERO) > 0) {
            efficiency = totalProduced.multiply(BigDecimal.valueOf(60))
                    .divide(BigDecimal.valueOf(totalActiveMinutes), 2, RoundingMode.HALF_UP);
        }

        return new DailyPerformanceResponse(
                workerId, null, date, started, completed, paused,
                totalProduced, totalScrapped, efficiency,
                totalActiveMinutes, 0, 0);
    }

    private String resolveWorkOrderNumber(UUID workOrderId) {
        return workOrderRepository.findById(workOrderId)
                .map(WorkOrder::getOrderNumber)
                .orElse("N/A");
    }

    private WorkerAssignmentResponse buildAssignmentResponse(WorkerAssignment assignment) {
        String workerName = workerRepository.findById(assignment.getWorkerId())
                .map(w -> w.getFirstName() + " " + w.getLastName())
                .orElse("Unknown");

        String workOrderNumber = assignment.getWorkOrderId() != null
                ? resolveWorkOrderNumber(assignment.getWorkOrderId())
                : null;

        String operationName = null;
        if (assignment.getOperationId() != null) {
            operationName = operationRepository.findById(assignment.getOperationId())
                    .map(Operation::getName)
                    .orElse(null);
        }

        return new WorkerAssignmentResponse(
                assignment.getId(), assignment.getWorkerId(), workerName,
                assignment.getWorkOrderId(), workOrderNumber,
                assignment.getOperationId(), operationName,
                assignment.getStatus(), assignment.getAssignedAt(),
                assignment.getStartedAt(), assignment.getCompletedAt(),
                assignment.getNotes());
    }

    private OperationExecutionDetailResponse buildExecutionResponse(OperationExecution exec) {
        String workerName = null;
        if (exec.getWorkerId() != null) {
            workerName = workerRepository.findById(exec.getWorkerId())
                    .map(w -> w.getFirstName() + " " + w.getLastName())
                    .orElse(null);
        }
        String machineName = null;
        if (exec.getMachineId() != null) {
            machineName = machineRepository.findById(exec.getMachineId())
                    .map(Machine::getName).orElse(null);
        }
        long durationMinutes = 0;
        if (exec.getStartTime() != null) {
            LocalDateTime endTime = exec.getEndTime() != null ? exec.getEndTime() : LocalDateTime.now();
            durationMinutes = Duration.between(exec.getStartTime(), endTime).toMinutes();
        }

        return new OperationExecutionDetailResponse(
                exec.getId(), exec.getOperationId(), exec.getWorkerId(), workerName,
                exec.getMachineId(), machineName,
                exec.getStartTime(), exec.getEndTime(),
                exec.getQuantityProduced(), exec.getQuantityScrapped(),
                exec.getStatus(), exec.getNotes(), durationMinutes);
    }
}
