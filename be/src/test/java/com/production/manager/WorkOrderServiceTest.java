package com.production.manager;

import com.production.manager.application.dto.request.CreateWorkOrderRequest;
import com.production.manager.application.dto.request.UpdateWorkOrderRequest;
import com.production.manager.application.dto.response.WorkOrderListResponse;
import com.production.manager.application.dto.response.WorkOrderResponse;
import com.production.manager.application.mapper.WorkOrderMapper;
import com.production.manager.application.service.WorkOrderService;
import com.production.manager.domain.event.WorkOrderCompletedEvent;
import com.production.manager.domain.event.WorkOrderCreatedEvent;
import com.production.manager.domain.event.WorkOrderStartedEvent;
import com.production.manager.domain.exception.InvalidWorkOrderStateException;
import com.production.manager.domain.exception.WorkOrderNotFoundException;
import com.production.manager.domain.model.*;
import com.production.manager.domain.port.out.EventPublisher;
import com.production.manager.domain.port.out.OperationRepository;
import com.production.manager.domain.port.out.WorkOrderHistoryRepository;
import com.production.manager.domain.port.out.WorkOrderRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.data.domain.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class WorkOrderServiceTest {

    @Mock private WorkOrderRepository workOrderRepository;
    @Mock private OperationRepository operationRepository;
    @Mock private WorkOrderHistoryRepository workOrderHistoryRepository;
    @Mock private EventPublisher eventPublisher;

    private WorkOrderMapper workOrderMapper;
    private WorkOrderService workOrderService;

    private WorkOrder workOrder;
    private UUID workOrderId;

    @BeforeEach
    void setUp() {
        workOrderMapper = new WorkOrderMapper() {
            @Override
            public WorkOrder toEntity(CreateWorkOrderRequest request) {
                WorkOrder wo = new WorkOrder();
                wo.setProductName(request.productName());
                wo.setDescription(request.description());
                wo.setQuantity(request.quantity());
                wo.setUnitOfMeasure(request.unitOfMeasure());
                wo.setPriority(request.priority());
                wo.setPlannedStartDate(request.plannedStartDate());
                wo.setPlannedEndDate(request.plannedEndDate());
                wo.setDepartmentId(request.departmentId());
                wo.setStationId(request.stationId());
                wo.setSupervisorId(request.supervisorId());
                wo.setMaterialId(request.materialId());
                wo.setRequiredMaterialQuantity(request.requiredMaterialQuantity());
                wo.setSapOrderReference(request.sapOrderReference());
                return wo;
            }

            @Override
            public WorkOrderResponse toResponse(WorkOrder workOrder) {
                return new WorkOrderResponse(
                        workOrder.getId(), workOrder.getOrderNumber(), workOrder.getProductName(),
                        workOrder.getDescription(), workOrder.getQuantity(), workOrder.getUnitOfMeasure(),
                        workOrder.getStatus(), workOrder.getPriority(),
                        workOrder.getPlannedStartDate(), workOrder.getPlannedEndDate(),
                        workOrder.getActualStartDate(), workOrder.getActualEndDate(),
                        workOrder.getDepartmentId(), null, workOrder.getStationId(), null,
                        workOrder.getSupervisorId(), null, workOrder.getMaterialId(),
                        workOrder.getRequiredMaterialQuantity(), workOrder.getAllocatedMaterialQuantity(),
                        workOrder.getSapOrderReference(), workOrder.getVersion(),
                        List.of(), workOrder.getCreatedAt(), workOrder.getUpdatedAt()
                );
            }

            @Override
            public WorkOrderListResponse toListResponse(WorkOrder workOrder) {
                return new WorkOrderListResponse(
                        workOrder.getId(), workOrder.getOrderNumber(), workOrder.getProductName(),
                        workOrder.getStatus(), workOrder.getPriority(),
                        workOrder.getPlannedStartDate(), workOrder.getPlannedEndDate(),
                        workOrder.getQuantity()
                );
            }

            @Override
            public void toEntity(UpdateWorkOrderRequest request, WorkOrder workOrder) {
                if (request.productName() != null) workOrder.setProductName(request.productName());
                if (request.description() != null) workOrder.setDescription(request.description());
                if (request.quantity() != null) workOrder.setQuantity(request.quantity());
                if (request.unitOfMeasure() != null) workOrder.setUnitOfMeasure(request.unitOfMeasure());
                if (request.priority() != null) workOrder.setPriority(request.priority());
                if (request.plannedStartDate() != null) workOrder.setPlannedStartDate(request.plannedStartDate());
                if (request.plannedEndDate() != null) workOrder.setPlannedEndDate(request.plannedEndDate());
                if (request.departmentId() != null) workOrder.setDepartmentId(request.departmentId());
                if (request.stationId() != null) workOrder.setStationId(request.stationId());
                if (request.supervisorId() != null) workOrder.setSupervisorId(request.supervisorId());
                if (request.materialId() != null) workOrder.setMaterialId(request.materialId());
                if (request.requiredMaterialQuantity() != null) workOrder.setRequiredMaterialQuantity(request.requiredMaterialQuantity());
                if (request.sapOrderReference() != null) workOrder.setSapOrderReference(request.sapOrderReference());
            }
        };
        workOrderService = new WorkOrderService(
                workOrderRepository, operationRepository, workOrderHistoryRepository,
                eventPublisher, workOrderMapper);

        workOrderId = UUID.randomUUID();
        workOrder = new WorkOrder();
        workOrder.setId(workOrderId);
        workOrder.setOrderNumber("WO-1234567890");
        workOrder.setProductName("Test Product");
        workOrder.setDescription("Test Description");
        workOrder.setQuantity(BigDecimal.TEN);
        workOrder.setUnitOfMeasure("pcs");
        workOrder.setStatus(WorkOrderStatus.DRAFT);
        workOrder.setPriority(Priority.MEDIUM);
        workOrder.setPlannedStartDate(LocalDateTime.now().plusDays(1));
        workOrder.setPlannedEndDate(LocalDateTime.now().plusDays(7));
        workOrder.setDepartmentId(UUID.randomUUID());
    }

    @Test
    void createWorkOrder_shouldSaveAndPublishEvent() {
        CreateWorkOrderRequest request = new CreateWorkOrderRequest(
                "New Product", "Desc", BigDecimal.valueOf(100), "kg",
                Priority.HIGH, LocalDateTime.now().plusDays(1), LocalDateTime.now().plusDays(5),
                UUID.randomUUID(), null, null, null, null, null);

        when(workOrderRepository.save(any())).thenAnswer(invocation -> {
            WorkOrder wo = invocation.getArgument(0);
            wo.setId(UUID.randomUUID());
            return wo;
        });

        WorkOrderResponse response = workOrderService.createWorkOrder(request);

        assertThat(response).isNotNull();
        assertThat(response.productName()).isEqualTo("New Product");
        assertThat(response.status()).isEqualTo(WorkOrderStatus.DRAFT);
        assertThat(response.orderNumber()).startsWith("WO-");

        ArgumentCaptor<WorkOrderCreatedEvent> eventCaptor = ArgumentCaptor.forClass(WorkOrderCreatedEvent.class);
        verify(eventPublisher).publish(eventCaptor.capture());
        assertThat(eventCaptor.getValue().getOrderNumber()).startsWith("WO-");
    }

    @Test
    void startWorkOrder_shouldTransitionFromPlanned() {
        workOrder.setStatus(WorkOrderStatus.PLANNED);
        when(workOrderRepository.findById(workOrderId)).thenReturn(Optional.of(workOrder));
        when(workOrderRepository.save(any())).thenReturn(workOrder);
        when(operationRepository.findByWorkOrderId(workOrderId)).thenReturn(List.of());

        WorkOrderResponse response = workOrderService.startWorkOrder(workOrderId);

        assertThat(response.status()).isEqualTo(WorkOrderStatus.IN_PROGRESS);
        assertThat(response.actualStartDate()).isNotNull();

        verify(workOrderHistoryRepository).save(any());
        ArgumentCaptor<WorkOrderStartedEvent> eventCaptor = ArgumentCaptor.forClass(WorkOrderStartedEvent.class);
        verify(eventPublisher).publish(eventCaptor.capture());
        assertThat(eventCaptor.getValue().getWorkOrderId()).isEqualTo(workOrderId);
    }

    @Test
    void startWorkOrder_shouldTransitionFromScheduled() {
        workOrder.setStatus(WorkOrderStatus.SCHEDULED);
        when(workOrderRepository.findById(workOrderId)).thenReturn(Optional.of(workOrder));
        when(workOrderRepository.save(any())).thenReturn(workOrder);
        when(operationRepository.findByWorkOrderId(workOrderId)).thenReturn(List.of());

        WorkOrderResponse response = workOrderService.startWorkOrder(workOrderId);

        assertThat(response.status()).isEqualTo(WorkOrderStatus.IN_PROGRESS);
    }

    @Test
    void startWorkOrder_shouldThrowWhenInvalidState() {
        workOrder.setStatus(WorkOrderStatus.DRAFT);
        when(workOrderRepository.findById(workOrderId)).thenReturn(Optional.of(workOrder));

        assertThatThrownBy(() -> workOrderService.startWorkOrder(workOrderId))
                .isInstanceOf(InvalidWorkOrderStateException.class);
    }

    @Test
    void completeWorkOrder_shouldTransitionFromInProgress() {
        workOrder.setStatus(WorkOrderStatus.IN_PROGRESS);
        workOrder.setActualStartDate(LocalDateTime.now().minusHours(2));
        when(workOrderRepository.findById(workOrderId)).thenReturn(Optional.of(workOrder));
        when(workOrderRepository.save(any())).thenReturn(workOrder);
        when(operationRepository.findByWorkOrderId(workOrderId)).thenReturn(List.of());

        WorkOrderResponse response = workOrderService.completeWorkOrder(workOrderId);

        assertThat(response.status()).isEqualTo(WorkOrderStatus.COMPLETED);
        assertThat(response.actualEndDate()).isNotNull();

        verify(workOrderHistoryRepository).save(any());
        ArgumentCaptor<WorkOrderCompletedEvent> eventCaptor = ArgumentCaptor.forClass(WorkOrderCompletedEvent.class);
        verify(eventPublisher).publish(eventCaptor.capture());
        assertThat(eventCaptor.getValue().getWorkOrderId()).isEqualTo(workOrderId);
    }

    @Test
    void completeWorkOrder_shouldThrowWhenNotInProgress() {
        workOrder.setStatus(WorkOrderStatus.DRAFT);
        when(workOrderRepository.findById(workOrderId)).thenReturn(Optional.of(workOrder));

        assertThatThrownBy(() -> workOrderService.completeWorkOrder(workOrderId))
                .isInstanceOf(InvalidWorkOrderStateException.class);
    }

    @Test
    void cancelWorkOrder_shouldCancel() {
        workOrder.setStatus(WorkOrderStatus.IN_PROGRESS);
        when(workOrderRepository.findById(workOrderId)).thenReturn(Optional.of(workOrder));
        when(workOrderRepository.save(any())).thenReturn(workOrder);
        when(operationRepository.findByWorkOrderId(workOrderId)).thenReturn(List.of());

        WorkOrderResponse response = workOrderService.cancelWorkOrder(workOrderId, "Customer request");

        assertThat(response.status()).isEqualTo(WorkOrderStatus.CANCELLED);
        verify(workOrderHistoryRepository).save(any());
    }

    @Test
    void cancelWorkOrder_shouldThrowWhenAlreadyCompleted() {
        workOrder.setStatus(WorkOrderStatus.COMPLETED);
        when(workOrderRepository.findById(workOrderId)).thenReturn(Optional.of(workOrder));

        assertThatThrownBy(() -> workOrderService.cancelWorkOrder(workOrderId, "reason"))
                .isInstanceOf(InvalidWorkOrderStateException.class);
    }

    @Test
    void cancelWorkOrder_shouldThrowWhenAlreadyCancelled() {
        workOrder.setStatus(WorkOrderStatus.CANCELLED);
        when(workOrderRepository.findById(workOrderId)).thenReturn(Optional.of(workOrder));

        assertThatThrownBy(() -> workOrderService.cancelWorkOrder(workOrderId, "reason"))
                .isInstanceOf(InvalidWorkOrderStateException.class);
    }

    @Test
    void findById_shouldReturnWorkOrder() {
        when(workOrderRepository.findById(workOrderId)).thenReturn(Optional.of(workOrder));
        when(operationRepository.findByWorkOrderId(workOrderId)).thenReturn(List.of());

        WorkOrderResponse response = workOrderService.findById(workOrderId);

        assertThat(response).isNotNull();
        assertThat(response.id()).isEqualTo(workOrderId);
        assertThat(response.orderNumber()).isEqualTo("WO-1234567890");
    }

    @Test
    void findById_shouldThrowWhenNotFound() {
        when(workOrderRepository.findById(any())).thenReturn(Optional.empty());

        assertThatThrownBy(() -> workOrderService.findById(UUID.randomUUID()))
                .isInstanceOf(WorkOrderNotFoundException.class);
    }

    @Test
    void findAll_shouldReturnPagedResults() {
        WorkOrder wo2 = new WorkOrder();
        wo2.setId(UUID.randomUUID());
        wo2.setOrderNumber("WO-2");
        wo2.setProductName("Product 2");
        wo2.setStatus(WorkOrderStatus.PLANNED);
        wo2.setPriority(Priority.LOW);
        wo2.setPlannedStartDate(LocalDateTime.now());
        wo2.setPlannedEndDate(LocalDateTime.now().plusDays(3));
        wo2.setQuantity(BigDecimal.valueOf(5));

        Page<WorkOrder> page = new PageImpl<>(List.of(workOrder, wo2),
                PageRequest.of(0, 20, Sort.by(Sort.Direction.DESC, "createdAt")), 2);

        when(workOrderRepository.findAll(any(Pageable.class))).thenReturn(page);

        Page<WorkOrderListResponse> result = workOrderService.findAll(PageRequest.of(0, 20));

        assertThat(result.getContent()).hasSize(2);
        assertThat(result.getContent().get(0).orderNumber()).isEqualTo("WO-1234567890");
        assertThat(result.getContent().get(1).productName()).isEqualTo("Product 2");
    }

    @Test
    void updateWorkOrder_shouldUpdateAndSave() {
        when(workOrderRepository.findById(workOrderId)).thenReturn(Optional.of(workOrder));
        when(workOrderRepository.save(any())).thenAnswer(invocation -> invocation.getArgument(0));
        when(operationRepository.findByWorkOrderId(workOrderId)).thenReturn(List.of());

        UpdateWorkOrderRequest request = new UpdateWorkOrderRequest(
                "Updated Product", null, null, null, null, null, null,
                null, null, null, null, null, null);

        WorkOrderResponse response = workOrderService.updateWorkOrder(workOrderId, request);

        assertThat(response.productName()).isEqualTo("Updated Product");
    }

    @Test
    void updateWorkOrder_shouldThrowWhenNotFound() {
        when(workOrderRepository.findById(any())).thenReturn(Optional.empty());

        UpdateWorkOrderRequest request = new UpdateWorkOrderRequest(
                "Updated", null, null, null, null, null, null,
                null, null, null, null, null, null);

        assertThatThrownBy(() -> workOrderService.updateWorkOrder(UUID.randomUUID(), request))
                .isInstanceOf(WorkOrderNotFoundException.class);
    }
}
