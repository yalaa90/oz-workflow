package com.production.manager.application.service;

import com.production.manager.application.dto.request.CreateWorkOrderRequest;
import com.production.manager.application.dto.request.UpdateWorkOrderRequest;
import com.production.manager.application.dto.request.WorkOrderFilterRequest;
import com.production.manager.application.dto.response.OperationResponse;
import com.production.manager.application.dto.response.WorkOrderHistoryResponse;
import com.production.manager.application.dto.response.WorkOrderListResponse;
import com.production.manager.application.dto.response.WorkOrderResponse;
import com.production.manager.application.mapper.WorkOrderMapper;
import com.production.manager.domain.event.WorkOrderCompletedEvent;
import com.production.manager.domain.event.WorkOrderCreatedEvent;
import com.production.manager.domain.event.WorkOrderStartedEvent;
import com.production.manager.domain.exception.InvalidWorkOrderStateException;
import com.production.manager.domain.exception.WorkOrderNotFoundException;
import com.production.manager.domain.model.*;
import com.production.manager.domain.port.out.*;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class WorkOrderService {

    private final WorkOrderRepository workOrderRepository;
    private final OperationRepository operationRepository;
    private final WorkOrderHistoryRepository workOrderHistoryRepository;
    private final EventPublisher eventPublisher;
    private final WorkOrderMapper workOrderMapper;

    @Transactional
    public WorkOrderResponse createWorkOrder(CreateWorkOrderRequest request) {
        WorkOrder workOrder = workOrderMapper.toEntity(request);
        workOrder.setStatus(WorkOrderStatus.DRAFT);
        workOrder.setOrderNumber("WO-" + System.currentTimeMillis());
        WorkOrder saved = workOrderRepository.save(workOrder);
        eventPublisher.publish(new WorkOrderCreatedEvent(saved.getId(), saved.getOrderNumber(), saved.getProductName()));
        return buildResponse(saved);
    }

    @Transactional
    public WorkOrderResponse updateWorkOrder(UUID id, UpdateWorkOrderRequest request) {
        WorkOrder workOrder = workOrderRepository.findById(id)
                .orElseThrow(() -> new WorkOrderNotFoundException("Work order not found: " + id));
        workOrderMapper.toEntity(request, workOrder);
        WorkOrder saved = workOrderRepository.save(workOrder);
        return buildResponse(saved);
    }

    @Transactional(readOnly = true)
    public WorkOrderResponse findById(UUID id) {
        WorkOrder workOrder = workOrderRepository.findById(id)
                .orElseThrow(() -> new WorkOrderNotFoundException("Work order not found: " + id));
        return buildResponse(workOrder);
    }

    @Transactional(readOnly = true)
    public Page<WorkOrderListResponse> findAll(Pageable pageable) {
        return workOrderRepository.findAll(pageable).map(workOrderMapper::toListResponse);
    }

    @Transactional(readOnly = true)
    public List<WorkOrderResponse> findByFilter(WorkOrderFilterRequest filter) {
        List<WorkOrder> results;
        if (filter.status() != null) {
            results = new ArrayList<>(workOrderRepository.findByStatus(filter.status()));
        } else if (filter.departmentId() != null) {
            results = new ArrayList<>(workOrderRepository.findByDepartment(filter.departmentId()));
        } else if (filter.dateFrom() != null && filter.dateTo() != null) {
            results = new ArrayList<>(workOrderRepository.findByDateRange(filter.dateFrom(), filter.dateTo()));
        } else {
            results = new ArrayList<>(workOrderRepository.findAll(Pageable.unpaged()).getContent());
        }
        return results.stream().map(this::buildResponse).toList();
    }

    @Transactional(readOnly = true)
    public List<WorkOrderResponse> findByStatus(WorkOrderStatus status) {
        return workOrderRepository.findByStatus(status).stream()
                .map(this::buildResponse)
                .toList();
    }

    @Transactional
    public WorkOrderResponse startWorkOrder(UUID id) {
        WorkOrder workOrder = workOrderRepository.findById(id)
                .orElseThrow(() -> new WorkOrderNotFoundException("Work order not found: " + id));

        if (workOrder.getStatus() != WorkOrderStatus.PLANNED && workOrder.getStatus() != WorkOrderStatus.SCHEDULED) {
            throw new InvalidWorkOrderStateException("Cannot start work order in status: " + workOrder.getStatus());
        }

        WorkOrderStatus previousStatus = workOrder.getStatus();
        workOrder.setStatus(WorkOrderStatus.IN_PROGRESS);
        workOrder.setActualStartDate(LocalDateTime.now());
        WorkOrder saved = workOrderRepository.save(workOrder);
        recordHistory(id, "START", previousStatus, WorkOrderStatus.IN_PROGRESS, null);
        eventPublisher.publish(new WorkOrderStartedEvent(saved.getId(), saved.getOrderNumber(), null));
        return buildResponse(saved);
    }

    @Transactional
    public WorkOrderResponse completeWorkOrder(UUID id) {
        WorkOrder workOrder = workOrderRepository.findById(id)
                .orElseThrow(() -> new WorkOrderNotFoundException("Work order not found: " + id));

        if (workOrder.getStatus() != WorkOrderStatus.IN_PROGRESS) {
            throw new InvalidWorkOrderStateException("Cannot complete work order in status: " + workOrder.getStatus());
        }

        WorkOrderStatus previousStatus = workOrder.getStatus();
        workOrder.setStatus(WorkOrderStatus.COMPLETED);
        workOrder.setActualEndDate(LocalDateTime.now());
        WorkOrder saved = workOrderRepository.save(workOrder);
        recordHistory(id, "COMPLETE", previousStatus, WorkOrderStatus.COMPLETED, null);
        eventPublisher.publish(new WorkOrderCompletedEvent(saved.getId(), saved.getOrderNumber(), null));
        return buildResponse(saved);
    }

    @Transactional
    public WorkOrderResponse cancelWorkOrder(UUID id, String reason) {
        WorkOrder workOrder = workOrderRepository.findById(id)
                .orElseThrow(() -> new WorkOrderNotFoundException("Work order not found: " + id));

        if (workOrder.getStatus() == WorkOrderStatus.COMPLETED || workOrder.getStatus() == WorkOrderStatus.CANCELLED) {
            throw new InvalidWorkOrderStateException("Cannot cancel work order in status: " + workOrder.getStatus());
        }

        WorkOrderStatus previousStatus = workOrder.getStatus();
        workOrder.setStatus(WorkOrderStatus.CANCELLED);
        WorkOrder saved = workOrderRepository.save(workOrder);
        recordHistory(id, "CANCEL", previousStatus, WorkOrderStatus.CANCELLED, reason);
        return buildResponse(saved);
    }

    @Transactional
    public WorkOrderResponse holdWorkOrder(UUID id, String reason) {
        WorkOrder workOrder = workOrderRepository.findById(id)
                .orElseThrow(() -> new WorkOrderNotFoundException("Work order not found: " + id));

        if (workOrder.getStatus() != WorkOrderStatus.IN_PROGRESS) {
            throw new InvalidWorkOrderStateException("Cannot put work order on hold in status: " + workOrder.getStatus());
        }

        WorkOrderStatus previousStatus = workOrder.getStatus();
        workOrder.setStatus(WorkOrderStatus.ON_HOLD);
        WorkOrder saved = workOrderRepository.save(workOrder);
        recordHistory(id, "HOLD", previousStatus, WorkOrderStatus.ON_HOLD, reason);
        return buildResponse(saved);
    }

    @Transactional(readOnly = true)
    public List<WorkOrderHistoryResponse> getHistory(UUID workOrderId) {
        workOrderRepository.findById(workOrderId)
                .orElseThrow(() -> new WorkOrderNotFoundException("Work order not found: " + workOrderId));
        return workOrderHistoryRepository.findByWorkOrderIdOrderByChangedAtDesc(workOrderId).stream()
                .map(h -> new WorkOrderHistoryResponse(
                        h.getId(), h.getWorkOrderId(), h.getAction(),
                        h.getPreviousStatus(), h.getNewStatus(), h.getChangedBy(),
                        h.getChangedAt(), h.getComments()
                ))
                .toList();
    }

    private void recordHistory(UUID workOrderId, String action, WorkOrderStatus previousStatus,
                               WorkOrderStatus newStatus, String comments) {
        WorkOrderHistory history = new WorkOrderHistory();
        history.setWorkOrderId(workOrderId);
        history.setAction(action);
        history.setPreviousStatus(previousStatus);
        history.setNewStatus(newStatus);
        history.setChangedAt(LocalDateTime.now());
        history.setComments(comments);
        workOrderHistoryRepository.save(history);
    }

    private WorkOrderResponse buildResponse(WorkOrder workOrder) {
        WorkOrderResponse response = workOrderMapper.toResponse(workOrder);
        List<OperationResponse> operations = operationRepository.findByWorkOrderId(workOrder.getId()).stream()
                .map(op -> new OperationResponse(
                        op.getId(), op.getWorkOrderId(), op.getName(), op.getDescription(),
                        op.getSequenceNumber(), op.getOperationType(), op.getPlannedDurationMinutes(),
                        op.getActualDurationMinutes(), op.getStatus(), op.getMachineId(), null,
                        op.getWorkerId(), null, op.getQuantity(), op.getDefectQuantity(), op.isBottleneck()
                ))
                .toList();
        return new WorkOrderResponse(
                response.id(), response.orderNumber(), response.productName(), response.description(),
                response.quantity(), response.unitOfMeasure(), response.status(), response.priority(),
                response.plannedStartDate(), response.plannedEndDate(), response.actualStartDate(),
                response.actualEndDate(), response.departmentId(), response.departmentName(),
                response.stationId(), response.stationName(), response.supervisorId(), response.supervisorName(),
                response.materialId(), response.requiredMaterialQuantity(), response.allocatedMaterialQuantity(),
                response.sapOrderReference(), response.version(), operations,
                response.createdAt(), response.updatedAt()
        );
    }
}
