package com.production.manager;

import com.production.manager.application.dto.request.CreateMachineRequest;
import com.production.manager.application.dto.response.MachineResponse;
import com.production.manager.application.mapper.MachineMapper;
import com.production.manager.application.service.MachineService;
import com.production.manager.domain.event.MachineDownEvent;
import com.production.manager.domain.event.MachineRecoveredEvent;
import com.production.manager.domain.exception.MachineNotFoundException;
import com.production.manager.domain.model.*;
import com.production.manager.domain.port.out.DowntimeRepository;
import com.production.manager.domain.port.out.EventPublisher;
import com.production.manager.domain.port.out.MachineRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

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
class MachineServiceTest {

    @Mock private MachineRepository machineRepository;
    @Mock private DowntimeRepository downtimeRepository;
    @Mock private EventPublisher eventPublisher;

    private MachineMapper machineMapper;
    private MachineService machineService;

    private Machine machine;
    private UUID machineId;

    @BeforeEach
    void setUp() {
        machineMapper = new MachineMapper() {
            @Override
            public Machine toEntity(CreateMachineRequest request) {
                Machine m = new Machine();
                m.setName(request.name());
                m.setCode(request.code());
                m.setDescription(request.description());
                m.setMachineType(request.machineType());
                m.setStationId(request.stationId());
                m.setDepartmentId(request.departmentId());
                return m;
            }

            @Override
            public MachineResponse toResponse(Machine machine) {
                return new MachineResponse(
                        machine.getId(), machine.getName(), machine.getCode(),
                        machine.getDescription(), machine.getMachineType(),
                        machine.getStationId(), null, machine.getDepartmentId(), null,
                        machine.getStatus(), machine.isAvailable(),
                        machine.getLastMaintenanceDate(), machine.getNextMaintenanceDate(),
                        machine.getTotalOperatingHours(), machine.getOee()
                );
            }

            @Override
            public void toEntity(com.production.manager.application.dto.request.UpdateMachineRequest request, Machine machine) {
                if (request.name() != null) machine.setName(request.name());
                if (request.description() != null) machine.setDescription(request.description());
            }
        };
        machineService = new MachineService(machineRepository, downtimeRepository, eventPublisher, machineMapper);

        machineId = UUID.randomUUID();
        machine = new Machine();
        machine.setId(machineId);
        machine.setName("CNC-001");
        machine.setCode("CNC-001");
        machine.setDescription("CNC Machine");
        machine.setMachineType("CNC");
        machine.setStatus(MachineStatus.AVAILABLE);
        machine.setAvailable(true);
        machine.setTotalOperatingHours(BigDecimal.ZERO);
    }

    @Test
    void createMachine_shouldSaveAndReturnResponse() {
        CreateMachineRequest request = new CreateMachineRequest(
                "CNC-002", "CNC-002", "New CNC", "CNC",
                UUID.randomUUID(), UUID.randomUUID());

        when(machineRepository.save(any())).thenAnswer(invocation -> {
            Machine m = invocation.getArgument(0);
            m.setId(UUID.randomUUID());
            return m;
        });

        MachineResponse response = machineService.createMachine(request);

        assertThat(response).isNotNull();
        assertThat(response.name()).isEqualTo("CNC-002");
        assertThat(response.status()).isEqualTo(MachineStatus.AVAILABLE);
        assertThat(response.isAvailable()).isTrue();
        assertThat(response.totalOperatingHours()).isEqualTo(BigDecimal.ZERO);

        verify(machineRepository).save(any());
    }

    @Test
    void reportDowntime_shouldSetOutOfServiceAndPublishEvent() {
        when(machineRepository.findById(machineId)).thenReturn(Optional.of(machine));
        when(machineRepository.save(any())).thenReturn(machine);
        when(downtimeRepository.save(any())).thenReturn(new Downtime());

        MachineResponse response = machineService.reportDowntime(
                machineId, DowntimeReason.MECHANICAL_FAILURE, DowntimeSeverity.HIGH, "Engine failure");

        assertThat(response.status()).isEqualTo(MachineStatus.OUT_OF_SERVICE);
        assertThat(response.isAvailable()).isFalse();

        verify(downtimeRepository).save(any());
        ArgumentCaptor<MachineDownEvent> eventCaptor = ArgumentCaptor.forClass(MachineDownEvent.class);
        verify(eventPublisher).publish(eventCaptor.capture());
        assertThat(eventCaptor.getValue().getMachineId()).isEqualTo(machineId);
        assertThat(eventCaptor.getValue().getReason()).isEqualTo(DowntimeReason.MECHANICAL_FAILURE);
    }

    @Test
    void reportDowntime_shouldThrowWhenMachineNotFound() {
        when(machineRepository.findById(any())).thenReturn(Optional.empty());

        assertThatThrownBy(() -> machineService.reportDowntime(
                UUID.randomUUID(), DowntimeReason.OTHER, DowntimeSeverity.LOW, "desc"))
                .isInstanceOf(MachineNotFoundException.class);
    }

    @Test
    void recoverMachine_shouldSetAvailableAndCloseDowntimes() {
        machine.setStatus(MachineStatus.OUT_OF_SERVICE);
        machine.setAvailable(false);
        when(machineRepository.findById(machineId)).thenReturn(Optional.of(machine));
        when(machineRepository.save(any())).thenReturn(machine);

        Downtime downtime = new Downtime();
        downtime.setId(UUID.randomUUID());
        downtime.setMachineId(machineId);
        downtime.setStartTime(LocalDateTime.now().minusMinutes(30));
        downtime.setEndTime(null);
        when(downtimeRepository.findByMachineId(machineId)).thenReturn(List.of(downtime));
        when(downtimeRepository.save(any())).thenReturn(downtime);

        MachineResponse response = machineService.recoverMachine(machineId);

        assertThat(response.status()).isEqualTo(MachineStatus.AVAILABLE);
        assertThat(response.isAvailable()).isTrue();
        assertThat(downtime.getEndTime()).isNotNull();
        assertThat(downtime.getDurationMinutes()).isNotNull();

        ArgumentCaptor<MachineRecoveredEvent> eventCaptor = ArgumentCaptor.forClass(MachineRecoveredEvent.class);
        verify(eventPublisher).publish(eventCaptor.capture());
        assertThat(eventCaptor.getValue().getMachineId()).isEqualTo(machineId);
    }

    @Test
    void recoverMachine_shouldThrowWhenMachineNotFound() {
        when(machineRepository.findById(any())).thenReturn(Optional.empty());

        assertThatThrownBy(() -> machineService.recoverMachine(UUID.randomUUID()))
                .isInstanceOf(MachineNotFoundException.class);
    }

    @Test
    void findByStatus_shouldReturnMatchingMachines() {
        Machine m1 = new Machine();
        m1.setId(UUID.randomUUID());
        m1.setName("Machine 1");
        m1.setStatus(MachineStatus.IN_USE);

        Machine m2 = new Machine();
        m2.setId(UUID.randomUUID());
        m2.setName("Machine 2");
        m2.setStatus(MachineStatus.IN_USE);

        when(machineRepository.findByStatus(MachineStatus.IN_USE)).thenReturn(List.of(m1, m2));

        List<MachineResponse> result = machineService.findByStatus(MachineStatus.IN_USE);

        assertThat(result).hasSize(2);
        assertThat(result.get(0).name()).isEqualTo("Machine 1");
        assertThat(result.get(1).name()).isEqualTo("Machine 2");
    }

    @Test
    void findByStatus_shouldReturnEmptyListWhenNoneFound() {
        when(machineRepository.findByStatus(MachineStatus.OUT_OF_SERVICE)).thenReturn(List.of());

        List<MachineResponse> result = machineService.findByStatus(MachineStatus.OUT_OF_SERVICE);

        assertThat(result).isEmpty();
    }
}
