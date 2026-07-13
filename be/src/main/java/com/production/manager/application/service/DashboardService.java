package com.production.manager.application.service;

import com.production.manager.domain.model.*;
import com.production.manager.domain.port.in.DashboardUseCase;
import com.production.manager.domain.port.out.*;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.YearMonth;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class DashboardService implements DashboardUseCase {

    private final WorkOrderRepository workOrderRepository;
    private final MachineRepository machineRepository;
    private final WorkerRepository workerRepository;
    private final OperationRepository operationRepository;
    private final DowntimeRepository downtimeRepository;
    private final ProductionPlanRepository productionPlanRepository;
    private final ActualProductionRepository actualProductionRepository;
    private final QualityInspectionRepository qualityInspectionRepository;
    private final StationRepository stationRepository;

    @Override
    @Transactional(readOnly = true)
    public DashboardKPI getDashboardKPIs() {
        long totalActive = workOrderRepository.countByStatus(WorkOrderStatus.IN_PROGRESS)
                + workOrderRepository.countByStatus(WorkOrderStatus.ON_HOLD);

        YearMonth currentMonth = YearMonth.now();
        LocalDateTime monthStart = currentMonth.atDay(1).atStartOfDay();
        LocalDateTime monthEnd = currentMonth.atEndOfMonth().atTime(LocalTime.MAX);
        long completedThisMonth = workOrderRepository.findByDateRange(monthStart, monthEnd).stream()
                .filter(wo -> wo.getStatus() == WorkOrderStatus.COMPLETED)
                .count();

        List<Machine> inUse = machineRepository.findByStatus(MachineStatus.IN_USE);
        List<Machine> available = machineRepository.findByStatus(MachineStatus.AVAILABLE);
        List<Machine> underMaintenance = machineRepository.findByStatus(MachineStatus.UNDER_MAINTENANCE);
        List<Machine> outOfService = machineRepository.findByStatus(MachineStatus.OUT_OF_SERVICE);

        List<Machine> allMachines = new ArrayList<>();
        allMachines.addAll(inUse);
        allMachines.addAll(available);
        allMachines.addAll(underMaintenance);
        allMachines.addAll(outOfService);

        long totalMachines = allMachines.size();
        long runningMachines = inUse.size();
        double machineUtilization = totalMachines > 0 ? (double) runningMachines / totalMachines : 0.0;

        double avgOee = allMachines.stream()
                .filter(m -> m.getOee() != null)
                .mapToDouble(m -> m.getOee().doubleValue())
                .average()
                .orElse(0.0);

        List<WorkOrder> allWorkOrders = workOrderRepository.findAll(Pageable.unpaged()).getContent();

        long delayedWorkOrders = allWorkOrders.stream()
                .filter(wo -> wo.getStatus() != WorkOrderStatus.COMPLETED && wo.getStatus() != WorkOrderStatus.CANCELLED)
                .filter(wo -> wo.getPlannedEndDate() != null && wo.getPlannedEndDate().isBefore(LocalDateTime.now()))
                .count();

        long completedTotal = allWorkOrders.stream()
                .filter(wo -> wo.getStatus() == WorkOrderStatus.COMPLETED)
                .count();
        long onTimeCount = allWorkOrders.stream()
                .filter(wo -> wo.getStatus() == WorkOrderStatus.COMPLETED)
                .filter(wo -> wo.getPlannedEndDate() != null && wo.getActualEndDate() != null)
                .filter(wo -> !wo.getActualEndDate().isAfter(wo.getPlannedEndDate()))
                .count();
        double overallEfficiency = completedTotal > 0 ? (double) onTimeCount / completedTotal : 0.0;

        BigDecimal totalInspected = BigDecimal.ZERO;
        BigDecimal totalRejected = BigDecimal.ZERO;
        for (QualityResult result : QualityResult.values()) {
            List<QualityInspection> inspections = qualityInspectionRepository.findByResult(result);
            totalInspected = totalInspected.add(inspections.stream()
                    .map(QualityInspection::getTotalInspected)
                    .reduce(BigDecimal.ZERO, BigDecimal::add));
            totalRejected = totalRejected.add(inspections.stream()
                    .map(QualityInspection::getTotalRejected)
                    .reduce(BigDecimal.ZERO, BigDecimal::add));
        }
        double qualityPassRate = totalInspected.compareTo(BigDecimal.ZERO) > 0
                ? BigDecimal.ONE.subtract(totalRejected.divide(totalInspected, 4, RoundingMode.HALF_UP)).doubleValue()
                : 1.0;

        long totalDowntimeMinutes = downtimeRepository.findActiveDowntimes().stream()
                .mapToLong(d -> d.getDurationMinutes() != null ? d.getDurationMinutes() : 0)
                .sum();

        return new DashboardKPI(
                totalActive,
                completedThisMonth,
                delayedWorkOrders,
                overallEfficiency,
                qualityPassRate,
                machineUtilization,
                totalDowntimeMinutes
        );
    }

    @Override
    @Transactional(readOnly = true)
    public List<BottleneckInfo> getCurrentBottlenecks() {
        List<BottleneckInfo> bottlenecks = new ArrayList<>();

        List<Downtime> activeDowntimes = downtimeRepository.findActiveDowntimes();
        Map<UUID, Long> downtimeByMachine = activeDowntimes.stream()
                .filter(d -> d.getMachineId() != null)
                .collect(Collectors.groupingBy(
                        Downtime::getMachineId,
                        Collectors.summingLong(d -> d.getDurationMinutes() != null ? d.getDurationMinutes() : 0)));

        downtimeByMachine.entrySet().stream()
                .sorted(Map.Entry.<UUID, Long>comparingByValue().reversed())
                .limit(10)
                .forEach(entry -> {
                    Machine machine = machineRepository.findById(entry.getKey()).orElse(null);
                    if (machine != null) {
                        bottlenecks.add(new BottleneckInfo(
                                entry.getKey(),
                                machine.getName(),
                                0,
                                entry.getValue(),
                                "Active downtime"
                        ));
                    }
                });

        List<WorkOrder> inProgress = workOrderRepository.findByStatus(WorkOrderStatus.IN_PROGRESS);
        Map<UUID, Long> opsPerWorker = new HashMap<>();
        for (WorkOrder wo : inProgress) {
            List<Operation> ops = operationRepository.findByWorkOrderId(wo.getId());
            for (Operation op : ops) {
                if (op.getWorkerId() != null && op.getStatus() != OperationStatus.COMPLETED) {
                    opsPerWorker.merge(op.getWorkerId(), 1L, Long::sum);
                }
            }
        }
        opsPerWorker.entrySet().stream()
                .filter(e -> e.getValue() > 3)
                .forEach(entry -> {
                    Worker worker = workerRepository.findById(entry.getKey()).orElse(null);
                    if (worker != null) {
                        bottlenecks.add(new BottleneckInfo(
                                null,
                                "Worker: " + worker.getFirstName() + " " + worker.getLastName(),
                                entry.getValue(),
                                0,
                                "Overloaded worker"
                        ));
                    }
                });

        List<Station> allStations = new ArrayList<>();
        for (WorkOrder wo : inProgress) {
            if (wo.getStationId() != null) {
                stationRepository.findById(wo.getStationId()).ifPresent(s -> {
                    if (allStations.stream().noneMatch(existing -> existing.getId().equals(s.getId()))) {
                        allStations.add(s);
                    }
                });
            }
        }
        Map<UUID, Long> woPerStation = new HashMap<>();
        for (WorkOrder wo : inProgress) {
            if (wo.getStationId() != null) {
                woPerStation.merge(wo.getStationId(), 1L, Long::sum);
            }
        }
        for (Station station : allStations) {
            long capacity = station.getCapacity() != null ? station.getCapacity() : 10;
            long count = woPerStation.getOrDefault(station.getId(), 0L);
            if (count >= capacity) {
                bottlenecks.add(new BottleneckInfo(
                        null,
                        "Station: " + station.getName(),
                        count,
                        0,
                        "At capacity (" + count + "/" + capacity + ")"
                ));
            }
        }

        return bottlenecks;
    }

    @Override
    @Transactional(readOnly = true)
    public List<PlanVsActualInfo> getPlanVsActual(LocalDate from, LocalDate to) {
        List<ProductionPlan> plans = productionPlanRepository.findByPlannedDateBetween(from, to);

        Map<LocalDate, List<ProductionPlan>> plansByDate = plans.stream()
                .collect(Collectors.groupingBy(ProductionPlan::getPlannedDate));

        List<PlanVsActualInfo> result = new ArrayList<>();
        for (Map.Entry<LocalDate, List<ProductionPlan>> entry : plansByDate.entrySet()) {
            int plannedQty = entry.getValue().stream()
                    .mapToInt(p -> p.getPlannedQuantity().intValue())
                    .sum();
            int actualQty = entry.getValue().stream()
                    .mapToInt(p -> p.getActualQuantity() != null ? p.getActualQuantity().intValue() : 0)
                    .sum();
            double variancePct = plannedQty > 0
                    ? ((double) (actualQty - plannedQty) / plannedQty) * 100
                    : 0.0;
            result.add(new PlanVsActualInfo(entry.getKey(), plannedQty, actualQty, variancePct));
        }

        result.sort(Comparator.comparing(PlanVsActualInfo::date));
        return result;
    }

    @Transactional(readOnly = true)
    public RealtimeDashboardData getRealtimeDashboardData() {
        List<WorkOrder> activeWorkOrders = new ArrayList<>(workOrderRepository.findByStatus(WorkOrderStatus.IN_PROGRESS));
        activeWorkOrders.addAll(workOrderRepository.findByStatus(WorkOrderStatus.ON_HOLD));

        long runningCount = machineRepository.findByStatus(MachineStatus.IN_USE).size();
        long idleCount = machineRepository.findByStatus(MachineStatus.AVAILABLE).size();
        long maintenanceCount = machineRepository.findByStatus(MachineStatus.UNDER_MAINTENANCE).size();

        List<Downtime> activeDowntimes = downtimeRepository.findActiveDowntimes();

        return new RealtimeDashboardData(
                activeWorkOrders.size(),
                runningCount,
                idleCount,
                maintenanceCount,
                activeDowntimes.size()
        );
    }

    public record RealtimeDashboardData(
            int activeWorkOrders,
            long runningMachines,
            long idleMachines,
            long maintenanceMachines,
            int activeDowntimes
    ) {}
}
