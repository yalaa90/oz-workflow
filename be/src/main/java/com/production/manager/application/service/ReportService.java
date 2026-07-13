package com.production.manager.application.service;

import com.lowagie.text.Document;
import com.lowagie.text.DocumentException;
import com.lowagie.text.Element;
import com.lowagie.text.FontFactory;
import com.lowagie.text.PageSize;
import com.lowagie.text.Paragraph;
import com.lowagie.text.Phrase;
import java.awt.Color;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import com.production.manager.domain.model.*;
import com.production.manager.domain.port.in.ReportUseCase;
import com.production.manager.domain.port.out.*;
import lombok.RequiredArgsConstructor;
import org.apache.poi.ss.usermodel.BorderStyle;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.FillPatternType;
import org.apache.poi.ss.usermodel.IndexedColors;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ReportService implements ReportUseCase {

    private final WorkOrderRepository workOrderRepository;
    private final MachineRepository machineRepository;
    private final WorkerRepository workerRepository;
    private final OperationRepository operationRepository;
    private final DowntimeRepository downtimeRepository;
    private final ProductionPlanRepository productionPlanRepository;
    private final ActualProductionRepository actualProductionRepository;
    private final OperationExecutionRepository operationExecutionRepository;

    @Override
    @Transactional(readOnly = true)
    public WorkerProductivityReport getWorkerProductivityReport(LocalDate from, LocalDate to) {
        List<ActualProduction> productions = actualProductionRepository.findByProducedDateBetween(from, to);

        Map<UUID, List<ActualProduction>> byWorker = productions.stream()
                .filter(ap -> ap.getWorkerId() != null)
                .collect(Collectors.groupingBy(ActualProduction::getWorkerId));

        List<WorkerProductivityEntry> entries = new ArrayList<>();
        for (Map.Entry<UUID, List<ActualProduction>> entry : byWorker.entrySet()) {
            Worker worker = workerRepository.findById(entry.getKey()).orElse(null);
            String workerName = worker != null
                    ? worker.getFirstName() + " " + worker.getLastName()
                    : "Unknown";

            int totalQuantity = entry.getValue().stream()
                    .mapToInt(ap -> ap.getQuantityProduced().intValue())
                    .sum();

            Set<UUID> operationIds = entry.getValue().stream()
                    .map(ActualProduction::getOperationId)
                    .filter(Objects::nonNull)
                    .collect(Collectors.toSet());
            int tasksCompleted = operationIds.size();

            double avgCycleTime = entry.getValue().stream()
                    .filter(ap -> ap.getCycleTimeMinutes() != null)
                    .mapToDouble(ap -> ap.getCycleTimeMinutes().doubleValue())
                    .average()
                    .orElse(0.0);

            List<OperationExecution> executions = new ArrayList<>();
            for (UUID opId : operationIds) {
                List<OperationExecution> execs = operationExecutionRepository.findByOperationId(opId);
                executions.addAll(execs.stream()
                        .filter(e -> entry.getKey().equals(e.getWorkerId()))
                        .toList());
            }
            double efficiency = 0.0;
            long completedExecutions = executions.stream()
                    .filter(e -> e.getStartTime() != null && e.getEndTime() != null)
                    .count();
            if (completedExecutions > 0) {
                long totalDurationMinutes = executions.stream()
                        .filter(e -> e.getStartTime() != null && e.getEndTime() != null)
                        .mapToLong(e -> Duration.between(e.getStartTime(), e.getEndTime()).toMinutes())
                        .sum();
                long totalQuantityProduced = executions.stream()
                        .filter(e -> e.getQuantityProduced() != null)
                        .mapToLong(e -> e.getQuantityProduced().longValue())
                        .sum();
                efficiency = totalDurationMinutes > 0
                        ? (double) totalQuantityProduced / totalDurationMinutes * 100
                        : 0.0;
            }

            entries.add(new WorkerProductivityEntry(
                    entry.getKey(),
                    workerName,
                    tasksCompleted,
                    totalQuantity,
                    avgCycleTime,
                    Math.min(efficiency, 100.0)
            ));
        }

        entries.sort(Comparator.comparingInt(WorkerProductivityEntry::totalQuantityProduced).reversed());
        return new WorkerProductivityReport(from, to, entries);
    }

    @Override
    @Transactional(readOnly = true)
    public BottleneckReport getBottleneckReport(LocalDate from, LocalDate to) {
        LocalDateTime fromDateTime = from.atStartOfDay();
        LocalDateTime toDateTime = to.atTime(LocalTime.MAX);
        List<Downtime> downtimes = downtimeRepository.findByStartTimeBetween(fromDateTime, toDateTime);

        Map<UUID, List<Downtime>> downtimesByMachine = downtimes.stream()
                .filter(d -> d.getMachineId() != null)
                .collect(Collectors.groupingBy(Downtime::getMachineId));

        List<BottleneckEntry> entries = new ArrayList<>();
        for (Map.Entry<UUID, List<Downtime>> entry : downtimesByMachine.entrySet()) {
            Machine machine = machineRepository.findById(entry.getKey()).orElse(null);
            String machineName = machine != null ? machine.getName() : "Unknown";

            long totalMinutes = entry.getValue().stream()
                    .mapToLong(d -> d.getDurationMinutes() != null ? d.getDurationMinutes() : 0)
                    .sum();

            Map<DowntimeReason, Long> reasonCounts = entry.getValue().stream()
                    .filter(d -> d.getReason() != null)
                    .collect(Collectors.groupingBy(Downtime::getReason, Collectors.counting()));
            String primaryReason = reasonCounts.entrySet().stream()
                    .max(Map.Entry.comparingByValue())
                    .map(e -> e.getKey().name())
                    .orElse("UNKNOWN");

            entries.add(new BottleneckEntry(
                    entry.getKey(),
                    machineName,
                    totalMinutes,
                    entry.getValue().size(),
                    primaryReason
            ));
        }

        entries.sort(Comparator.comparingLong(BottleneckEntry::totalDowntimeMinutes).reversed());
        return new BottleneckReport(from, to, entries);
    }

    @Override
    @Transactional(readOnly = true)
    public PlanVsActualReport getPlanVsActualReport(LocalDate from, LocalDate to) {
        List<ProductionPlan> plans = productionPlanRepository.findByPlannedDateBetween(from, to);
        Map<UUID, List<ProductionPlan>> plansByOrder = plans.stream()
                .collect(Collectors.groupingBy(ProductionPlan::getWorkOrderId));

        List<PlanVsActualEntry> entries = new ArrayList<>();
        for (Map.Entry<UUID, List<ProductionPlan>> entry : plansByOrder.entrySet()) {
            WorkOrder workOrder = workOrderRepository.findById(entry.getKey()).orElse(null);
            if (workOrder == null) continue;

            int plannedQty = entry.getValue().stream()
                    .mapToInt(p -> p.getPlannedQuantity().intValue())
                    .sum();
            int actualQty = entry.getValue().stream()
                    .mapToInt(p -> p.getActualQuantity() != null ? p.getActualQuantity().intValue() : 0)
                    .sum();
            double variancePct = plannedQty > 0
                    ? ((double) (actualQty - plannedQty) / plannedQty) * 100
                    : 0.0;

            int delayDays = 0;
            if (workOrder.getPlannedEndDate() != null && workOrder.getActualEndDate() != null) {
                delayDays = (int) java.time.temporal.ChronoUnit.DAYS.between(
                        workOrder.getPlannedEndDate().toLocalDate(),
                        workOrder.getActualEndDate().toLocalDate());
                delayDays = Math.max(delayDays, 0);
            }

            entries.add(new PlanVsActualEntry(
                    entry.getKey(),
                    workOrder.getOrderNumber(),
                    plannedQty,
                    actualQty,
                    variancePct,
                    delayDays
            ));
        }

        return new PlanVsActualReport(from, to, entries);
    }

    @Override
    public byte[] exportToPdf(String reportType, LocalDate from, LocalDate to) {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Document document = new Document(PageSize.A4, 50, 50, 50, 50);

        try {
            PdfWriter.getInstance(document, baos);
            document.open();

            addPdfHeader(document, reportType, from, to);

            switch (reportType) {
                case "worker-productivity" -> addWorkerProductivityPdfContent(document, from, to);
                case "bottleneck" -> addBottleneckPdfContent(document, from, to);
                case "plan-vs-actual" -> addPlanVsActualPdfContent(document, from, to);
                default -> document.add(new Paragraph("Unknown report type: " + reportType));
            }

            document.close();
        } catch (DocumentException e) {
            throw new RuntimeException("Failed to generate PDF report", e);
        }

        return baos.toByteArray();
    }

    @Override
    public byte[] exportToExcel(String reportType, LocalDate from, LocalDate to) {
        try (Workbook workbook = new XSSFWorkbook();
             ByteArrayOutputStream baos = new ByteArrayOutputStream()) {

            Sheet sheet = workbook.createSheet(reportType);
            CellStyle headerStyle = createHeaderStyle(workbook);

            int rowIndex = 0;
            org.apache.poi.ss.usermodel.Row headerRow = sheet.createRow(rowIndex++);

            switch (reportType) {
                case "worker-productivity" -> {
                    WorkerProductivityReport report = getWorkerProductivityReport(from, to);
                    String[] headers = {"Worker ID", "Worker Name", "Tasks Completed", "Total Quantity", "Avg Cycle Time (min)", "Efficiency %"};
                    createHeaderRow(headerRow, headers, headerStyle);
                    for (WorkerProductivityEntry entry : report.entries()) {
                        org.apache.poi.ss.usermodel.Row row = sheet.createRow(rowIndex++);
                        row.createCell(0).setCellValue(entry.workerId().toString());
                        row.createCell(1).setCellValue(entry.workerName());
                        row.createCell(2).setCellValue(entry.totalOperationsCompleted());
                        row.createCell(3).setCellValue(entry.totalQuantityProduced());
                        row.createCell(4).setCellValue(entry.averageCycleTimeMinutes());
                        row.createCell(5).setCellValue(entry.efficiencyPercentage());
                    }
                }
                case "bottleneck" -> {
                    BottleneckReport report = getBottleneckReport(from, to);
                    String[] headers = {"Machine ID", "Machine Name", "Total Downtime (min)", "Occurrences", "Primary Reason"};
                    createHeaderRow(headerRow, headers, headerStyle);
                    for (BottleneckEntry entry : report.entries()) {
                        org.apache.poi.ss.usermodel.Row row = sheet.createRow(rowIndex++);
                        row.createCell(0).setCellValue(entry.machineId().toString());
                        row.createCell(1).setCellValue(entry.machineName());
                        row.createCell(2).setCellValue(entry.totalDowntimeMinutes());
                        row.createCell(3).setCellValue(entry.downtimeOccurrences());
                        row.createCell(4).setCellValue(entry.primaryReason());
                    }
                }
                case "plan-vs-actual" -> {
                    PlanVsActualReport report = getPlanVsActualReport(from, to);
                    String[] headers = {"Work Order ID", "Order Number", "Planned Qty", "Actual Qty", "Variance %", "Delay Days"};
                    createHeaderRow(headerRow, headers, headerStyle);
                    for (PlanVsActualEntry entry : report.entries()) {
                        org.apache.poi.ss.usermodel.Row row = sheet.createRow(rowIndex++);
                        row.createCell(0).setCellValue(entry.workOrderId().toString());
                        row.createCell(1).setCellValue(entry.orderNumber());
                        row.createCell(2).setCellValue(entry.plannedQuantity());
                        row.createCell(3).setCellValue(entry.actualQuantity());
                        row.createCell(4).setCellValue(entry.variancePercentage());
                        row.createCell(5).setCellValue(entry.delayDays());
                    }
                }
                default -> {
                    org.apache.poi.ss.usermodel.Row row = sheet.createRow(0);
                    row.createCell(0).setCellValue("Unknown report type: " + reportType);
                }
            }

            for (int i = 0; i < 10; i++) {
                sheet.autoSizeColumn(i);
            }

            workbook.write(baos);
            return baos.toByteArray();
        } catch (IOException e) {
            throw new RuntimeException("Failed to generate Excel report", e);
        }
    }

    private void addPdfHeader(Document document, String reportType, LocalDate from, LocalDate to) throws DocumentException {
        com.lowagie.text.Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 18);
        com.lowagie.text.Font subtitleFont = FontFactory.getFont(FontFactory.HELVETICA, 12);

        String title = switch (reportType) {
            case "worker-productivity" -> "Worker Productivity Report";
            case "bottleneck" -> "Bottleneck Analysis Report";
            case "plan-vs-actual" -> "Plan vs Actual Report";
            default -> "Production Report";
        };

        Paragraph titlePara = new Paragraph(title, titleFont);
        titlePara.setAlignment(Element.ALIGN_CENTER);
        titlePara.setSpacingAfter(10);
        document.add(titlePara);

        Paragraph datePara = new Paragraph(
                "Period: " + from.format(DateTimeFormatter.ISO_LOCAL_DATE)
                        + " to " + to.format(DateTimeFormatter.ISO_LOCAL_DATE), subtitleFont);
        datePara.setAlignment(Element.ALIGN_CENTER);
        datePara.setSpacingAfter(20);
        document.add(datePara);
    }

    private void addWorkerProductivityPdfContent(Document document, LocalDate from, LocalDate to) throws DocumentException {
        WorkerProductivityReport report = getWorkerProductivityReport(from, to);

        PdfPTable table = new PdfPTable(6);
        table.setWidthPercentage(100);
        table.setSpacingBefore(10);

        com.lowagie.text.Font headerFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 10);
        com.lowagie.text.Font dataFont = FontFactory.getFont(FontFactory.HELVETICA, 9);

        String[] headers = {"Worker ID", "Name", "Tasks", "Quantity", "Avg Cycle (min)", "Efficiency %"};
        for (String header : headers) {
            PdfPCell cell = new PdfPCell(new Phrase(header, headerFont));
            cell.setBackgroundColor(Color.LIGHT_GRAY);
            cell.setHorizontalAlignment(Element.ALIGN_CENTER);
            table.addCell(cell);
        }

        for (WorkerProductivityEntry entry : report.entries()) {
            table.addCell(new Phrase(entry.workerId().toString().substring(0, 8), dataFont));
            table.addCell(new Phrase(entry.workerName(), dataFont));
            table.addCell(new Phrase(String.valueOf(entry.totalOperationsCompleted()), dataFont));
            table.addCell(new Phrase(String.valueOf(entry.totalQuantityProduced()), dataFont));
            table.addCell(new Phrase(String.format("%.1f", entry.averageCycleTimeMinutes()), dataFont));
            table.addCell(new Phrase(String.format("%.1f", entry.efficiencyPercentage()), dataFont));
        }

        document.add(table);
    }

    private void addBottleneckPdfContent(Document document, LocalDate from, LocalDate to) throws DocumentException {
        BottleneckReport report = getBottleneckReport(from, to);

        PdfPTable table = new PdfPTable(5);
        table.setWidthPercentage(100);
        table.setSpacingBefore(10);

        com.lowagie.text.Font headerFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 10);
        com.lowagie.text.Font dataFont = FontFactory.getFont(FontFactory.HELVETICA, 9);

        String[] headers = {"Machine ID", "Machine Name", "Downtime (min)", "Occurrences", "Primary Reason"};
        for (String header : headers) {
            PdfPCell cell = new PdfPCell(new Phrase(header, headerFont));
            cell.setBackgroundColor(Color.LIGHT_GRAY);
            cell.setHorizontalAlignment(Element.ALIGN_CENTER);
            table.addCell(cell);
        }

        for (BottleneckEntry entry : report.entries()) {
            table.addCell(new Phrase(entry.machineId().toString().substring(0, 8), dataFont));
            table.addCell(new Phrase(entry.machineName(), dataFont));
            table.addCell(new Phrase(String.valueOf(entry.totalDowntimeMinutes()), dataFont));
            table.addCell(new Phrase(String.valueOf(entry.downtimeOccurrences()), dataFont));
            table.addCell(new Phrase(entry.primaryReason(), dataFont));
        }

        document.add(table);
    }

    private void addPlanVsActualPdfContent(Document document, LocalDate from, LocalDate to) throws DocumentException {
        PlanVsActualReport report = getPlanVsActualReport(from, to);

        PdfPTable table = new PdfPTable(6);
        table.setWidthPercentage(100);
        table.setSpacingBefore(10);

        com.lowagie.text.Font headerFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 10);
        com.lowagie.text.Font dataFont = FontFactory.getFont(FontFactory.HELVETICA, 9);

        String[] headers = {"Order ID", "Order Number", "Planned", "Actual", "Variance %", "Delay (days)"};
        for (String header : headers) {
            PdfPCell cell = new PdfPCell(new Phrase(header, headerFont));
            cell.setBackgroundColor(Color.LIGHT_GRAY);
            cell.setHorizontalAlignment(Element.ALIGN_CENTER);
            table.addCell(cell);
        }

        for (PlanVsActualEntry entry : report.entries()) {
            table.addCell(new Phrase(entry.workOrderId().toString().substring(0, 8), dataFont));
            table.addCell(new Phrase(entry.orderNumber(), dataFont));
            table.addCell(new Phrase(String.valueOf(entry.plannedQuantity()), dataFont));
            table.addCell(new Phrase(String.valueOf(entry.actualQuantity()), dataFont));
            table.addCell(new Phrase(String.format("%.1f", entry.variancePercentage()), dataFont));
            table.addCell(new Phrase(String.valueOf(entry.delayDays()), dataFont));
        }

        document.add(table);
    }

    private CellStyle createHeaderStyle(Workbook workbook) {
        CellStyle style = workbook.createCellStyle();
        org.apache.poi.ss.usermodel.Font font = workbook.createFont();
        font.setBold(true);
        font.setFontHeightInPoints((short) 11);
        style.setFont(font);
        style.setFillForegroundColor(IndexedColors.GREY_25_PERCENT.getIndex());
        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        style.setBorderBottom(BorderStyle.THIN);
        style.setBorderTop(BorderStyle.THIN);
        style.setBorderLeft(BorderStyle.THIN);
        style.setBorderRight(BorderStyle.THIN);
        return style;
    }

    private void createHeaderRow(org.apache.poi.ss.usermodel.Row row, String[] headers, CellStyle style) {
        for (int i = 0; i < headers.length; i++) {
            org.apache.poi.ss.usermodel.Cell cell = row.createCell(i);
            cell.setCellValue(headers[i]);
            cell.setCellStyle(style);
        }
    }
}
