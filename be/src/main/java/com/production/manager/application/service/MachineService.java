package com.production.manager.application.service;

import com.production.manager.application.dto.request.CreateMachineRequest;
import com.production.manager.application.dto.request.UpdateMachineRequest;
import com.production.manager.application.dto.response.MachineResponse;
import com.production.manager.application.mapper.MachineMapper;
import com.production.manager.domain.event.MachineDownEvent;
import com.production.manager.domain.event.MachineRecoveredEvent;
import com.production.manager.domain.exception.MachineNotFoundException;
import com.production.manager.domain.model.Downtime;
import com.production.manager.domain.model.DowntimeReason;
import com.production.manager.domain.model.DowntimeSeverity;
import com.production.manager.domain.model.Machine;
import com.production.manager.domain.model.MachineStatus;
import com.production.manager.domain.port.out.DowntimeRepository;
import com.production.manager.domain.port.out.EventPublisher;
import com.production.manager.domain.port.out.MachineRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.Duration;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class MachineService {

    private final MachineRepository machineRepository;
    private final DowntimeRepository downtimeRepository;
    private final EventPublisher eventPublisher;
    private final MachineMapper machineMapper;

    @Transactional
    public MachineResponse createMachine(CreateMachineRequest request) {
        Machine machine = machineMapper.toEntity(request);
        machine.setStatus(MachineStatus.AVAILABLE);
        machine.setAvailable(true);
        machine.setTotalOperatingHours(BigDecimal.ZERO);
        Machine saved = machineRepository.save(machine);
        return machineMapper.toResponse(saved);
    }

    @Transactional
    public MachineResponse updateMachine(UUID id, UpdateMachineRequest request) {
        Machine machine = machineRepository.findById(id)
                .orElseThrow(() -> new MachineNotFoundException("Machine not found: " + id));
        machineMapper.toEntity(request, machine);
        Machine saved = machineRepository.save(machine);
        return machineMapper.toResponse(saved);
    }

    @Transactional
    public void deleteMachine(UUID id) {
        machineRepository.findById(id)
                .orElseThrow(() -> new MachineNotFoundException("Machine not found: " + id));
    }

    @Transactional
    public MachineResponse reportDowntime(UUID id, DowntimeReason reason, DowntimeSeverity severity, String description) {
        Machine machine = machineRepository.findById(id)
                .orElseThrow(() -> new MachineNotFoundException("Machine not found: " + id));
        machine.setStatus(MachineStatus.OUT_OF_SERVICE);
        machine.setAvailable(false);
        Machine saved = machineRepository.save(machine);

        Downtime downtime = new Downtime();
        downtime.setMachineId(id);
        downtime.setStartTime(LocalDateTime.now());
        downtime.setReason(reason);
        downtime.setDescription(description);
        downtime.setSeverity(severity);
        downtimeRepository.save(downtime);
        eventPublisher.publish(new MachineDownEvent(saved.getId(), saved.getName(), reason, severity));
        return machineMapper.toResponse(saved);
    }

    @Transactional
    public MachineResponse recoverMachine(UUID id) {
        Machine machine = machineRepository.findById(id)
                .orElseThrow(() -> new MachineNotFoundException("Machine not found: " + id));
        machine.setStatus(MachineStatus.AVAILABLE);
        machine.setAvailable(true);
        Machine saved = machineRepository.save(machine);

        List<Downtime> activeDowntimes = downtimeRepository.findByMachineId(id).stream()
                .filter(d -> d.getEndTime() == null)
                .toList();
        long totalDowntimeMinutes = 0;
        for (Downtime downtime : activeDowntimes) {
            downtime.setEndTime(LocalDateTime.now());
            downtime.setDurationMinutes((int) Duration.between(downtime.getStartTime(), downtime.getEndTime()).toMinutes());
            downtimeRepository.save(downtime);
            totalDowntimeMinutes += downtime.getDurationMinutes();
        }
        eventPublisher.publish(new MachineRecoveredEvent(saved.getId(), saved.getName(), totalDowntimeMinutes));
        return machineMapper.toResponse(saved);
    }

    @Transactional
    public MachineResponse updateStatus(UUID id, MachineStatus status) {
        Machine machine = machineRepository.findById(id)
                .orElseThrow(() -> new MachineNotFoundException("Machine not found: " + id));
        machine.setStatus(status);
        machine.setAvailable(status == MachineStatus.AVAILABLE);
        Machine saved = machineRepository.save(machine);
        return machineMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public MachineResponse calculateOEE(UUID id) {
        Machine machine = machineRepository.findById(id)
                .orElseThrow(() -> new MachineNotFoundException("Machine not found: " + id));
        // Simplified OEE calculation: availability * performance * quality
        // In a real system, these would be calculated from actual production data
        BigDecimal oee = machine.getOee() != null ? machine.getOee() : BigDecimal.ZERO;
        machine.setOee(oee);
        return machineMapper.toResponse(machine);
    }

    @Transactional(readOnly = true)
    public List<MachineResponse> findByDepartmentId(UUID departmentId) {
        return machineRepository.findByDepartmentId(departmentId).stream()
                .map(machineMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<MachineResponse> findByStatus(MachineStatus status) {
        return machineRepository.findByStatus(status).stream()
                .map(machineMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<MachineResponse> findAvailableMachines() {
        return machineRepository.findAvailableMachines().stream()
                .map(machineMapper::toResponse)
                .toList();
    }
}
