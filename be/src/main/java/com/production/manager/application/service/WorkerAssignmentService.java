package com.production.manager.application.service;

import com.production.manager.application.dto.request.CreateWorkerAssignmentRequest;
import com.production.manager.application.dto.response.WorkerAssignmentResponse;
import com.production.manager.application.mapper.WorkerAssignmentMapper;
import com.production.manager.domain.model.WorkerAssignment;
import com.production.manager.domain.model.WorkerAssignmentStatus;
import com.production.manager.domain.port.out.WorkerAssignmentRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class WorkerAssignmentService {

    private final WorkerAssignmentRepository workerAssignmentRepository;
    private final WorkerAssignmentMapper workerAssignmentMapper;

    @Transactional
    public WorkerAssignmentResponse createAssignment(CreateWorkerAssignmentRequest request) {
        WorkerAssignment assignment = workerAssignmentMapper.toEntity(request);
        assignment.setStatus(WorkerAssignmentStatus.ASSIGNED);
        assignment.setAssignedAt(LocalDateTime.now());
        WorkerAssignment saved = workerAssignmentRepository.save(assignment);
        return workerAssignmentMapper.toResponse(saved);
    }

    @Transactional
    public WorkerAssignmentResponse startAssignment(UUID assignmentId) {
        WorkerAssignment assignment = workerAssignmentRepository.findById(assignmentId)
                .orElseThrow(() -> new com.production.manager.domain.exception.DomainException("Assignment not found: " + assignmentId));
        assignment.setStatus(WorkerAssignmentStatus.IN_PROGRESS);
        assignment.setStartedAt(LocalDateTime.now());
        WorkerAssignment saved = workerAssignmentRepository.save(assignment);
        return workerAssignmentMapper.toResponse(saved);
    }

    @Transactional
    public WorkerAssignmentResponse completeAssignment(UUID assignmentId) {
        WorkerAssignment assignment = workerAssignmentRepository.findById(assignmentId)
                .orElseThrow(() -> new com.production.manager.domain.exception.DomainException("Assignment not found: " + assignmentId));
        assignment.setStatus(WorkerAssignmentStatus.COMPLETED);
        assignment.setCompletedAt(LocalDateTime.now());
        WorkerAssignment saved = workerAssignmentRepository.save(assignment);
        return workerAssignmentMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public List<WorkerAssignmentResponse> getWorkerAssignments(UUID workerId) {
        return workerAssignmentRepository.findByWorkerId(workerId).stream()
                .map(workerAssignmentMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<WorkerAssignmentResponse> getWorkerActiveAssignments(UUID workerId) {
        return workerAssignmentRepository.findByWorkerIdAndStatus(workerId, WorkerAssignmentStatus.IN_PROGRESS).stream()
                .map(workerAssignmentMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public boolean isWorkerAssignedToOperation(UUID workerId, UUID operationId) {
        return workerAssignmentRepository.existsByWorkerIdAndOperationIdAndStatus(
                workerId, operationId, WorkerAssignmentStatus.ASSIGNED)
                || workerAssignmentRepository.existsByWorkerIdAndOperationIdAndStatus(
                workerId, operationId, WorkerAssignmentStatus.IN_PROGRESS);
    }
}
