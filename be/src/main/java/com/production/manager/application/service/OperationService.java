package com.production.manager.application.service;

import com.production.manager.application.dto.request.CreateOperationRequest;
import com.production.manager.application.dto.request.UpdateOperationRequest;
import com.production.manager.application.dto.response.OperationResponse;
import com.production.manager.application.mapper.OperationMapper;
import com.production.manager.domain.event.OperationFinishedEvent;
import com.production.manager.domain.event.OperationStartedEvent;
import com.production.manager.domain.exception.OperationNotFoundException;
import com.production.manager.domain.exception.WorkOrderNotFoundException;
import com.production.manager.domain.model.Operation;
import com.production.manager.domain.model.OperationStatus;
import com.production.manager.domain.port.out.EventPublisher;
import com.production.manager.domain.port.out.OperationRepository;
import com.production.manager.domain.port.out.WorkOrderRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class OperationService {

    private final OperationRepository operationRepository;
    private final WorkOrderRepository workOrderRepository;
    private final EventPublisher eventPublisher;
    private final OperationMapper operationMapper;

    @Transactional
    public OperationResponse createOperation(CreateOperationRequest request) {
        if (!workOrderRepository.findById(request.workOrderId()).isPresent()) {
            throw new WorkOrderNotFoundException("Work order not found: " + request.workOrderId());
        }
        Operation operation = operationMapper.toEntity(request);
        operation.setStatus(OperationStatus.PENDING);
        Operation saved = operationRepository.save(operation);
        return operationMapper.toResponse(saved);
    }

    @Transactional
    public OperationResponse updateOperation(UUID id, UpdateOperationRequest request) {
        Operation operation = operationRepository.findById(id)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + id));
        operationMapper.toEntity(request, operation);
        Operation saved = operationRepository.save(operation);
        return operationMapper.toResponse(saved);
    }

    @Transactional
    public void deleteOperation(UUID id) {
        Operation operation = operationRepository.findById(id)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + id));
        operationRepository.deleteByWorkOrderId(operation.getWorkOrderId());
    }

    @Transactional
    public OperationResponse startOperation(UUID id, UUID machineId, UUID workerId) {
        Operation operation = operationRepository.findById(id)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + id));
        operation.setStatus(OperationStatus.IN_PROGRESS);
        operation.setMachineId(machineId);
        operation.setWorkerId(workerId);
        Operation saved = operationRepository.save(operation);
        eventPublisher.publish(new OperationStartedEvent(saved.getId(), saved.getWorkOrderId(), machineId, workerId));
        return operationMapper.toResponse(saved);
    }

    @Transactional
    public OperationResponse completeOperation(UUID id, int quantityProduced) {
        Operation operation = operationRepository.findById(id)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + id));
        operation.setStatus(OperationStatus.COMPLETED);
        operation.setActualDurationMinutes((int) java.time.Duration.between(
                operation.getCreatedAt(), LocalDateTime.now()).toMinutes());
        Operation saved = operationRepository.save(operation);
        eventPublisher.publish(new OperationFinishedEvent(saved.getId(), saved.getWorkOrderId(), quantityProduced));
        return operationMapper.toResponse(saved);
    }

    @Transactional
    public OperationResponse holdOperation(UUID id, String reason) {
        Operation operation = operationRepository.findById(id)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + id));
        operation.setStatus(OperationStatus.ON_HOLD);
        Operation saved = operationRepository.save(operation);
        return operationMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public OperationResponse findById(UUID id) {
        Operation operation = operationRepository.findById(id)
                .orElseThrow(() -> new OperationNotFoundException("Operation not found: " + id));
        return operationMapper.toResponse(operation);
    }

    @Transactional(readOnly = true)
    public List<OperationResponse> findByWorkOrderId(UUID workOrderId) {
        return operationRepository.findByWorkOrderIdOrderBySequenceNumber(workOrderId).stream()
                .map(operationMapper::toResponse)
                .toList();
    }
}
