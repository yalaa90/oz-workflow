package com.production.manager.application.service;

import com.production.manager.application.dto.request.RecordDowntimeRequest;
import com.production.manager.application.dto.response.DowntimeResponse;
import com.production.manager.application.mapper.DowntimeMapper;
import com.production.manager.domain.event.MachineDownEvent;
import com.production.manager.domain.event.MachineRecoveredEvent;
import com.production.manager.domain.exception.MachineNotFoundException;
import com.production.manager.domain.model.Downtime;
import com.production.manager.domain.model.Machine;
import com.production.manager.domain.model.MachineStatus;
import com.production.manager.domain.port.out.DowntimeRepository;
import com.production.manager.domain.port.out.EventPublisher;
import com.production.manager.domain.port.out.MachineRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class DowntimeService {

    private final DowntimeRepository downtimeRepository;
    private final MachineRepository machineRepository;
    private final EventPublisher eventPublisher;
    private final DowntimeMapper downtimeMapper;

    @Transactional
    public DowntimeResponse recordDowntime(RecordDowntimeRequest request) {
        Machine machine = machineRepository.findById(request.machineId())
                .orElseThrow(() -> new MachineNotFoundException("Machine not found: " + request.machineId()));

        machine.setStatus(MachineStatus.OUT_OF_SERVICE);
        machine.setAvailable(false);
        machineRepository.save(machine);

        Downtime downtime = downtimeMapper.toEntity(request);
        Downtime saved = downtimeRepository.save(downtime);
        eventPublisher.publish(new MachineDownEvent(machine.getId(), machine.getName(), request.reason(), request.severity()));
        return downtimeMapper.toResponse(saved);
    }

    @Transactional
    public DowntimeResponse recoverMachine(UUID downtimeId) {
        Downtime downtime = downtimeRepository.findById(downtimeId)
                .orElseThrow(() -> new RuntimeException("Downtime not found: " + downtimeId));

        downtime.setEndTime(LocalDateTime.now());
        downtime.setDurationMinutes((int) Duration.between(downtime.getStartTime(), downtime.getEndTime()).toMinutes());
        Downtime saved = downtimeRepository.save(downtime);

        Machine machine = machineRepository.findById(downtime.getMachineId())
                .orElseThrow(() -> new MachineNotFoundException("Machine not found: " + downtime.getMachineId()));
        machine.setStatus(MachineStatus.AVAILABLE);
        machine.setAvailable(true);
        machineRepository.save(machine);

        eventPublisher.publish(new MachineRecoveredEvent(machine.getId(), machine.getName(), saved.getDurationMinutes()));
        return downtimeMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public List<DowntimeResponse> findByMachineId(UUID machineId) {
        return downtimeRepository.findByMachineId(machineId).stream()
                .map(downtimeMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<DowntimeResponse> findActiveDowntimes() {
        return downtimeRepository.findActiveDowntimes().stream()
                .map(downtimeMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<DowntimeResponse> findByDateRange(LocalDateTime from, LocalDateTime to) {
        return downtimeRepository.findByStartTimeBetween(from, to).stream()
                .map(downtimeMapper::toResponse)
                .toList();
    }
}
