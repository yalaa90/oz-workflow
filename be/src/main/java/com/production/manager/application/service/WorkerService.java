package com.production.manager.application.service;

import com.production.manager.application.dto.request.CreateWorkerRequest;
import com.production.manager.application.dto.request.UpdateWorkerRequest;
import com.production.manager.application.dto.response.WorkerResponse;
import com.production.manager.application.mapper.WorkerMapper;
import com.production.manager.domain.exception.WorkerNotFoundException;
import com.production.manager.domain.model.Worker;
import com.production.manager.domain.port.out.WorkerRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class WorkerService {

    private final WorkerRepository workerRepository;
    private final WorkerMapper workerMapper;

    @Transactional
    public WorkerResponse createWorker(CreateWorkerRequest request) {
        Worker worker = workerMapper.toEntity(request);
        worker.setActive(true);
        Worker saved = workerRepository.save(worker);
        return workerMapper.toResponse(saved);
    }

    @Transactional
    public WorkerResponse updateWorker(UUID id, UpdateWorkerRequest request) {
        Worker worker = workerRepository.findById(id)
                .orElseThrow(() -> new WorkerNotFoundException("Worker not found: " + id));
        workerMapper.toEntity(request, worker);
        Worker saved = workerRepository.save(worker);
        return workerMapper.toResponse(saved);
    }

    @Transactional
    public void deleteWorker(UUID id) {
        Worker worker = workerRepository.findById(id)
                .orElseThrow(() -> new WorkerNotFoundException("Worker not found: " + id));
        worker.setActive(false);
        workerRepository.save(worker);
    }

    @Transactional(readOnly = true)
    public WorkerResponse findById(UUID id) {
        Worker worker = workerRepository.findById(id)
                .orElseThrow(() -> new WorkerNotFoundException("Worker not found: " + id));
        return workerMapper.toResponse(worker);
    }

    @Transactional(readOnly = true)
    public List<WorkerResponse> findByDepartmentId(UUID departmentId) {
        return workerRepository.findByDepartmentId(departmentId).stream()
                .map(workerMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<WorkerResponse> findByShiftId(UUID shiftId) {
        return workerRepository.findByShiftId(shiftId).stream()
                .map(workerMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<WorkerResponse> findAll() {
        return workerRepository.findAll().stream()
                .map(workerMapper::toResponse)
                .toList();
    }
}
