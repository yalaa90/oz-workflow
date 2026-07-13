package com.production.manager.presentation.controller;

import com.production.manager.application.dto.response.BottleneckInfoResponse;
import com.production.manager.application.dto.response.DashboardKPIResponse;
import com.production.manager.application.dto.response.PlanVsActualResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.time.LocalDate;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

@RestController
@RequestMapping("/api/v1/dashboard")
@RequiredArgsConstructor
@Tag(name = "Dashboard", description = "Dashboard and real-time monitoring endpoints")
public class DashboardController {

    private final ExecutorService executorService = Executors.newCachedThreadPool();

    @GetMapping("/kpis")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get dashboard KPIs")
    public ResponseEntity<DashboardKPIResponse> getKPIs() {
        return ResponseEntity.ok(null);
    }

    @GetMapping("/bottlenecks")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get current bottlenecks")
    public ResponseEntity<List<BottleneckInfoResponse>> getBottlenecks() {
        return ResponseEntity.ok(List.of());
    }

    @GetMapping("/plan-vs-actual")
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get plan vs actual comparison")
    public ResponseEntity<List<PlanVsActualResponse>> getPlanVsActual(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
        return ResponseEntity.ok(List.of());
    }

    @GetMapping(value = "/realtime", produces = MediaType.TEXT_EVENT_STREAM_VALUE)
    @PreAuthorize("isAuthenticated()")
    @Operation(summary = "Get realtime dashboard data via Server-Sent Events")
    public SseEmitter getRealtimeData() {
        SseEmitter emitter = new SseEmitter(0L);

        executorService.execute(() -> {
            try {
                while (true) {
                    emitter.send(SseEmitter.event()
                            .name("dashboard-update")
                            .data("{}"));
                    Thread.sleep(5000);
                }
            } catch (Exception e) {
                emitter.completeWithError(e);
            }
        });

        emitter.onTimeout(emitter::complete);
        emitter.onError(t -> emitter.complete());

        return emitter;
    }
}
