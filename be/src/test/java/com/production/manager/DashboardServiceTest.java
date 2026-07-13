package com.production.manager;

import com.production.manager.application.service.DashboardService;
import com.production.manager.domain.model.*;
import com.production.manager.domain.port.in.DashboardUseCase.DashboardKPI;
import com.production.manager.domain.port.in.DashboardUseCase.BottleneckInfo;
import com.production.manager.domain.port.out.*;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyInt;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class DashboardServiceTest {

    @Mock private WorkOrderRepository workOrderRepository;
    @Mock private MachineRepository machineRepository;
    @Mock private WorkerRepository workerRepository;
    @Mock private OperationRepository operationRepository;
    @Mock private DowntimeRepository downtimeRepository;
    @Mock private ProductionPlanRepository productionPlanRepository;
    @Mock private ActualProductionRepository actualProductionRepository;
    @Mock private QualityInspectionRepository qualityInspectionRepository;
    @Mock private StationRepository stationRepository;

    private DashboardService dashboardService;

    @BeforeEach
    void setUp() {
        dashboardService = new DashboardService(
                workOrderRepository, machineRepository, workerRepository,
                operationRepository, downtimeRepository, productionPlanRepository,
                actualProductionRepository, qualityInspectionRepository, stationRepository);
    }

    @Test
    void getDashboardKPIs_shouldReturnProperValues() {
        when(workOrderRepository.countByStatus(WorkOrderStatus.IN_PROGRESS)).thenReturn(3L);
        when(workOrderRepository.countByStatus(WorkOrderStatus.ON_HOLD)).thenReturn(1L);
        when(workOrderRepository.findByDateRange(any(), any())).thenReturn(List.of());
        when(workOrderRepository.findAll(any(Pageable.class))).thenReturn(new PageImpl<>(List.of()));

        Machine m1 = new Machine();
        m1.setId(UUID.randomUUID());
        m1.setStatus(MachineStatus.IN_USE);
        m1.setOee(new BigDecimal("0.85"));

        Machine m2 = new Machine();
        m2.setId(UUID.randomUUID());
        m2.setStatus(MachineStatus.AVAILABLE);
        m2.setOee(new BigDecimal("0.90"));

        Machine m3 = new Machine();
        m3.setId(UUID.randomUUID());
        m3.setStatus(MachineStatus.UNDER_MAINTENANCE);
        m3.setOee(null);

        when(machineRepository.findByStatus(MachineStatus.IN_USE)).thenReturn(List.of(m1));
        when(machineRepository.findByStatus(MachineStatus.AVAILABLE)).thenReturn(List.of(m2));
        when(machineRepository.findByStatus(MachineStatus.UNDER_MAINTENANCE)).thenReturn(List.of(m3));
        when(machineRepository.findByStatus(MachineStatus.OUT_OF_SERVICE)).thenReturn(List.of());

        for (QualityResult result : QualityResult.values()) {
            when(qualityInspectionRepository.findByResult(result)).thenReturn(List.of());
        }

        when(downtimeRepository.findActiveDowntimes()).thenReturn(List.of());

        DashboardKPI kpi = dashboardService.getDashboardKPIs();

        assertThat(kpi.totalActiveWorkOrders()).isEqualTo(4);
        assertThat(kpi.machineUtilization()).isCloseTo(0.333, org.assertj.core.data.Offset.offset(0.01));
        assertThat(kpi.qualityPassRate()).isEqualTo(1.0);
        assertThat(kpi.totalDowntimeMinutes()).isEqualTo(0);
    }

    @Test
    void getDashboardKPIs_shouldReturnZeroWhenEmpty() {
        when(workOrderRepository.countByStatus(WorkOrderStatus.IN_PROGRESS)).thenReturn(0L);
        when(workOrderRepository.countByStatus(WorkOrderStatus.ON_HOLD)).thenReturn(0L);
        when(workOrderRepository.findByDateRange(any(), any())).thenReturn(List.of());
        when(workOrderRepository.findAll(any(Pageable.class))).thenReturn(new PageImpl<>(List.of()));
        when(machineRepository.findByStatus(any(MachineStatus.class))).thenReturn(List.of());
        for (QualityResult result : QualityResult.values()) {
            when(qualityInspectionRepository.findByResult(result)).thenReturn(List.of());
        }
        when(downtimeRepository.findActiveDowntimes()).thenReturn(List.of());

        DashboardKPI kpi = dashboardService.getDashboardKPIs();

        assertThat(kpi.totalActiveWorkOrders()).isEqualTo(0);
        assertThat(kpi.completedWorkOrders()).isEqualTo(0);
        assertThat(kpi.delayedWorkOrders()).isEqualTo(0);
        assertThat(kpi.machineUtilization()).isEqualTo(0.0);
        assertThat(kpi.qualityPassRate()).isEqualTo(1.0);
    }

    @Test
    void getCurrentBottlenecks_shouldReturnMachineDowntimeBottlenecks() {
        UUID machineId = UUID.randomUUID();
        Downtime dt = new Downtime();
        dt.setMachineId(machineId);
        dt.setDurationMinutes(120);
        when(downtimeRepository.findActiveDowntimes()).thenReturn(List.of(dt));

        Machine machine = new Machine();
        machine.setId(machineId);
        machine.setName("CNC-001");
        when(machineRepository.findById(machineId)).thenReturn(Optional.of(machine));

        when(workOrderRepository.findByStatus(WorkOrderStatus.IN_PROGRESS)).thenReturn(List.of());

        List<BottleneckInfo> bottlenecks = dashboardService.getCurrentBottlenecks();

        assertThat(bottlenecks).isNotEmpty();
        assertThat(bottlenecks.get(0).machineId()).isEqualTo(machineId);
        assertThat(bottlenecks.get(0).machineName()).isEqualTo("CNC-001");
        assertThat(bottlenecks.get(0).downtimeMinutes()).isEqualTo(120);
    }

    @Test
    void getCurrentBottlenecks_shouldReturnEmptyWhenNoBottlenecks() {
        when(downtimeRepository.findActiveDowntimes()).thenReturn(List.of());
        when(workOrderRepository.findByStatus(WorkOrderStatus.IN_PROGRESS)).thenReturn(List.of());

        List<BottleneckInfo> bottlenecks = dashboardService.getCurrentBottlenecks();

        assertThat(bottlenecks).isEmpty();
    }

}
