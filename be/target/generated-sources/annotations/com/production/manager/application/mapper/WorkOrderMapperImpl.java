package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateWorkOrderRequest;
import com.production.manager.application.dto.request.UpdateWorkOrderRequest;
import com.production.manager.application.dto.response.OperationResponse;
import com.production.manager.application.dto.response.WorkOrderListResponse;
import com.production.manager.application.dto.response.WorkOrderResponse;
import com.production.manager.domain.model.Priority;
import com.production.manager.domain.model.WorkOrder;
import com.production.manager.domain.model.WorkOrderStatus;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:17+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class WorkOrderMapperImpl implements WorkOrderMapper {

    @Override
    public WorkOrder toEntity(CreateWorkOrderRequest request) {
        if ( request == null ) {
            return null;
        }

        WorkOrder workOrder = createEntity();

        workOrder.setDescription( request.description() );
        workOrder.setProductName( request.productName() );
        workOrder.setQuantity( request.quantity() );
        workOrder.setUnitOfMeasure( request.unitOfMeasure() );
        workOrder.setPriority( request.priority() );
        workOrder.setPlannedStartDate( request.plannedStartDate() );
        workOrder.setPlannedEndDate( request.plannedEndDate() );
        workOrder.setDepartmentId( request.departmentId() );
        workOrder.setStationId( request.stationId() );
        workOrder.setSupervisorId( request.supervisorId() );
        workOrder.setMaterialId( request.materialId() );
        workOrder.setRequiredMaterialQuantity( request.requiredMaterialQuantity() );
        workOrder.setSapOrderReference( request.sapOrderReference() );

        return workOrder;
    }

    @Override
    public WorkOrderResponse toResponse(WorkOrder workOrder) {
        if ( workOrder == null ) {
            return null;
        }

        UUID id = null;
        String orderNumber = null;
        String productName = null;
        String description = null;
        BigDecimal quantity = null;
        String unitOfMeasure = null;
        WorkOrderStatus status = null;
        Priority priority = null;
        LocalDateTime plannedStartDate = null;
        LocalDateTime plannedEndDate = null;
        LocalDateTime actualStartDate = null;
        LocalDateTime actualEndDate = null;
        UUID departmentId = null;
        UUID stationId = null;
        UUID supervisorId = null;
        UUID materialId = null;
        BigDecimal requiredMaterialQuantity = null;
        BigDecimal allocatedMaterialQuantity = null;
        String sapOrderReference = null;
        Long version = null;
        LocalDateTime createdAt = null;
        LocalDateTime updatedAt = null;

        id = workOrder.getId();
        orderNumber = workOrder.getOrderNumber();
        productName = workOrder.getProductName();
        description = workOrder.getDescription();
        quantity = workOrder.getQuantity();
        unitOfMeasure = workOrder.getUnitOfMeasure();
        status = workOrder.getStatus();
        priority = workOrder.getPriority();
        plannedStartDate = workOrder.getPlannedStartDate();
        plannedEndDate = workOrder.getPlannedEndDate();
        actualStartDate = workOrder.getActualStartDate();
        actualEndDate = workOrder.getActualEndDate();
        departmentId = workOrder.getDepartmentId();
        stationId = workOrder.getStationId();
        supervisorId = workOrder.getSupervisorId();
        materialId = workOrder.getMaterialId();
        requiredMaterialQuantity = workOrder.getRequiredMaterialQuantity();
        allocatedMaterialQuantity = workOrder.getAllocatedMaterialQuantity();
        sapOrderReference = workOrder.getSapOrderReference();
        version = workOrder.getVersion();
        createdAt = workOrder.getCreatedAt();
        updatedAt = workOrder.getUpdatedAt();

        String departmentName = null;
        String stationName = null;
        String supervisorName = null;
        List<OperationResponse> operations = null;

        WorkOrderResponse workOrderResponse = new WorkOrderResponse( id, orderNumber, productName, description, quantity, unitOfMeasure, status, priority, plannedStartDate, plannedEndDate, actualStartDate, actualEndDate, departmentId, departmentName, stationId, stationName, supervisorId, supervisorName, materialId, requiredMaterialQuantity, allocatedMaterialQuantity, sapOrderReference, version, operations, createdAt, updatedAt );

        return workOrderResponse;
    }

    @Override
    public WorkOrderListResponse toListResponse(WorkOrder workOrder) {
        if ( workOrder == null ) {
            return null;
        }

        UUID id = null;
        String orderNumber = null;
        String productName = null;
        WorkOrderStatus status = null;
        Priority priority = null;
        LocalDateTime plannedStartDate = null;
        LocalDateTime plannedEndDate = null;
        BigDecimal quantity = null;

        id = workOrder.getId();
        orderNumber = workOrder.getOrderNumber();
        productName = workOrder.getProductName();
        status = workOrder.getStatus();
        priority = workOrder.getPriority();
        plannedStartDate = workOrder.getPlannedStartDate();
        plannedEndDate = workOrder.getPlannedEndDate();
        quantity = workOrder.getQuantity();

        WorkOrderListResponse workOrderListResponse = new WorkOrderListResponse( id, orderNumber, productName, status, priority, plannedStartDate, plannedEndDate, quantity );

        return workOrderListResponse;
    }

    @Override
    public void toEntity(UpdateWorkOrderRequest request, WorkOrder workOrder) {
        if ( request == null ) {
            return;
        }

        if ( request.description() != null ) {
            workOrder.setDescription( request.description() );
        }
        if ( request.productName() != null ) {
            workOrder.setProductName( request.productName() );
        }
        if ( request.quantity() != null ) {
            workOrder.setQuantity( request.quantity() );
        }
        if ( request.unitOfMeasure() != null ) {
            workOrder.setUnitOfMeasure( request.unitOfMeasure() );
        }
        if ( request.priority() != null ) {
            workOrder.setPriority( request.priority() );
        }
        if ( request.plannedStartDate() != null ) {
            workOrder.setPlannedStartDate( request.plannedStartDate() );
        }
        if ( request.plannedEndDate() != null ) {
            workOrder.setPlannedEndDate( request.plannedEndDate() );
        }
        if ( request.departmentId() != null ) {
            workOrder.setDepartmentId( request.departmentId() );
        }
        if ( request.stationId() != null ) {
            workOrder.setStationId( request.stationId() );
        }
        if ( request.supervisorId() != null ) {
            workOrder.setSupervisorId( request.supervisorId() );
        }
        if ( request.materialId() != null ) {
            workOrder.setMaterialId( request.materialId() );
        }
        if ( request.requiredMaterialQuantity() != null ) {
            workOrder.setRequiredMaterialQuantity( request.requiredMaterialQuantity() );
        }
        if ( request.sapOrderReference() != null ) {
            workOrder.setSapOrderReference( request.sapOrderReference() );
        }
    }
}
