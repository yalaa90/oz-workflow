package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateWorkerAssignmentRequest;
import com.production.manager.application.dto.response.WorkerAssignmentResponse;
import com.production.manager.domain.model.WorkerAssignment;
import com.production.manager.domain.model.WorkerAssignmentStatus;
import java.time.LocalDateTime;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class WorkerAssignmentMapperImpl implements WorkerAssignmentMapper {

    @Override
    public WorkerAssignment toEntity(CreateWorkerAssignmentRequest request) {
        if ( request == null ) {
            return null;
        }

        WorkerAssignment workerAssignment = createEntity();

        workerAssignment.setWorkerId( request.workerId() );
        workerAssignment.setWorkOrderId( request.workOrderId() );
        workerAssignment.setOperationId( request.operationId() );
        workerAssignment.setNotes( request.notes() );

        return workerAssignment;
    }

    @Override
    public WorkerAssignmentResponse toResponse(WorkerAssignment assignment) {
        if ( assignment == null ) {
            return null;
        }

        UUID id = null;
        UUID workerId = null;
        UUID workOrderId = null;
        UUID operationId = null;
        WorkerAssignmentStatus status = null;
        LocalDateTime assignedAt = null;
        LocalDateTime startedAt = null;
        LocalDateTime completedAt = null;
        String notes = null;

        id = assignment.getId();
        workerId = assignment.getWorkerId();
        workOrderId = assignment.getWorkOrderId();
        operationId = assignment.getOperationId();
        status = assignment.getStatus();
        assignedAt = assignment.getAssignedAt();
        startedAt = assignment.getStartedAt();
        completedAt = assignment.getCompletedAt();
        notes = assignment.getNotes();

        String workerName = null;
        String workOrderNumber = null;
        String operationName = null;

        WorkerAssignmentResponse workerAssignmentResponse = new WorkerAssignmentResponse( id, workerId, workerName, workOrderId, workOrderNumber, operationId, operationName, status, assignedAt, startedAt, completedAt, notes );

        return workerAssignmentResponse;
    }
}
