package com.production.manager.presentation.controller;

import com.production.manager.domain.port.in.ReportUseCase;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;

@RestController
@RequestMapping("/api/v1/reports")
@RequiredArgsConstructor
@Tag(name = "Reports", description = "Reporting and export endpoints")
public class ReportController {

    private final ReportUseCase reportUseCase;

    @GetMapping("/worker-productivity")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get worker productivity report")
    public ResponseEntity<ReportUseCase.WorkerProductivityReport> getWorkerProductivity(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        return ResponseEntity.ok(reportUseCase.getWorkerProductivityReport(from, to));
    }

    @GetMapping("/bottleneck")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get bottleneck report")
    public ResponseEntity<ReportUseCase.BottleneckReport> getBottleneckReport(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        return ResponseEntity.ok(reportUseCase.getBottleneckReport(from, to));
    }

    @GetMapping("/plan-vs-actual")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get plan vs actual report")
    public ResponseEntity<ReportUseCase.PlanVsActualReport> getPlanVsActualReport(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        return ResponseEntity.ok(reportUseCase.getPlanVsActualReport(from, to));
    }

    @GetMapping(value = "/export/pdf/{reportType}", produces = "application/pdf")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Export report to PDF")
    public ResponseEntity<byte[]> exportPdf(
            @PathVariable String reportType,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        byte[] pdfBytes = reportUseCase.exportToPdf(reportType, from, to);
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=" + reportType + "-report.pdf")
                .contentType(MediaType.APPLICATION_PDF)
                .body(pdfBytes);
    }

    @GetMapping(value = "/export/excel/{reportType}", produces = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Export report to Excel")
    public ResponseEntity<byte[]> exportExcel(
            @PathVariable String reportType,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        byte[] excelBytes = reportUseCase.exportToExcel(reportType, from, to);
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=" + reportType + "-report.xlsx")
                .contentType(MediaType.parseMediaType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"))
                .body(excelBytes);
    }
}
