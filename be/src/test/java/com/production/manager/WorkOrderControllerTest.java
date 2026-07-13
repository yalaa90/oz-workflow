package com.production.manager;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.production.manager.application.dto.request.CreateWorkOrderRequest;
import com.production.manager.application.dto.response.WorkOrderListResponse;
import com.production.manager.application.dto.response.WorkOrderResponse;
import com.production.manager.application.service.AttachmentService;
import com.production.manager.application.service.CommentService;
import com.production.manager.application.service.WorkOrderService;
import com.production.manager.domain.exception.WorkOrderNotFoundException;
import com.production.manager.domain.model.Priority;
import com.production.manager.domain.model.WorkOrderStatus;
import com.production.manager.infrastructure.security.CustomUserDetailsService;
import com.production.manager.infrastructure.security.JwtTokenProvider;
import com.production.manager.presentation.controller.WorkOrderController;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.cache.CacheManager;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

import static org.hamcrest.Matchers.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@WebMvcTest(WorkOrderController.class)
@ActiveProfiles("test")
class WorkOrderControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private WorkOrderService workOrderService;

    @MockitoBean
    private CommentService commentService;

    @MockitoBean
    private AttachmentService attachmentService;

    @MockitoBean
    private JwtTokenProvider jwtTokenProvider;

    @MockitoBean
    private CustomUserDetailsService customUserDetailsService;

    @MockitoBean
    private CacheManager cacheManager;

    private final ObjectMapper objectMapper = new com.fasterxml.jackson.databind.ObjectMapper()
            .registerModule(new com.fasterxml.jackson.datatype.jsr310.JavaTimeModule());

    private WorkOrderResponse buildWorkOrderResponse(UUID id) {
        return new WorkOrderResponse(
                id, "WO-123", "Product A", "Description",
                BigDecimal.TEN, "pcs", WorkOrderStatus.DRAFT, Priority.MEDIUM,
                LocalDateTime.now().plusDays(1), LocalDateTime.now().plusDays(7),
                null, null, UUID.randomUUID(), null, null, null,
                null, null, null, null, null, null, null,
                List.of(), LocalDateTime.now(), LocalDateTime.now()
        );
    }

    @Test
    @WithMockUser
    void listWorkOrders_shouldReturn200() throws Exception {
        UUID id = UUID.randomUUID();
        WorkOrderListResponse listResponse = new WorkOrderListResponse(
                id, "WO-123", "Product A", WorkOrderStatus.DRAFT, Priority.MEDIUM,
                LocalDateTime.now().plusDays(1), LocalDateTime.now().plusDays(7), BigDecimal.TEN
        );
        when(workOrderService.findAll(any())).thenReturn(new PageImpl<>(List.of(listResponse), PageRequest.of(0, 20), 1));

        mockMvc.perform(get("/api/v1/work-orders")
                        .contentType(MediaType.APPLICATION_JSON))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.content", hasSize(1)))
                .andExpect(jsonPath("$.content[0].orderNumber").value("WO-123"));
    }

    @Test
    @WithMockUser(roles = "ADMIN")
    void createWorkOrder_shouldReturn201() throws Exception {
        UUID id = UUID.randomUUID();
        when(workOrderService.createWorkOrder(any(CreateWorkOrderRequest.class)))
                .thenReturn(buildWorkOrderResponse(id));

        CreateWorkOrderRequest request = new CreateWorkOrderRequest(
                "Product A", "Desc", BigDecimal.TEN, "pcs",
                Priority.MEDIUM, LocalDateTime.now().plusDays(1), LocalDateTime.now().plusDays(7),
                UUID.randomUUID(), null, null, null, null, null);

        mockMvc.perform(post("/api/v1/work-orders")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(objectMapper.writeValueAsString(request)))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.productName").value("Product A"))
                .andExpect(jsonPath("$.orderNumber").value("WO-123"));
    }

    @Test
    @WithMockUser
    void getById_shouldReturn200WhenFound() throws Exception {
        UUID id = UUID.randomUUID();
        when(workOrderService.findById(id)).thenReturn(buildWorkOrderResponse(id));

        mockMvc.perform(get("/api/v1/work-orders/{id}", id)
                        .contentType(MediaType.APPLICATION_JSON))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.id").value(id.toString()));
    }

    @Test
    @WithMockUser
    void getById_shouldReturn404WhenNotFound() throws Exception {
        UUID id = UUID.randomUUID();
        when(workOrderService.findById(id)).thenThrow(new WorkOrderNotFoundException("Work order not found: " + id));

        mockMvc.perform(get("/api/v1/work-orders/{id}", id)
                        .contentType(MediaType.APPLICATION_JSON))
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.message").value("Work order not found: " + id));
    }

    @Test
    @WithMockUser(roles = "ADMIN")
    void startWorkOrder_shouldReturn200() throws Exception {
        UUID id = UUID.randomUUID();
        WorkOrderResponse response = new WorkOrderResponse(
                id, "WO-456", "Product B", "Desc",
                BigDecimal.valueOf(5), "pcs", WorkOrderStatus.IN_PROGRESS, Priority.HIGH,
                LocalDateTime.now(), LocalDateTime.now().plusDays(3),
                LocalDateTime.now(), null, UUID.randomUUID(), null, null, null,
                null, null, null, null, null, null, null,
                List.of(), LocalDateTime.now(), LocalDateTime.now()
        );
        when(workOrderService.startWorkOrder(id)).thenReturn(response);

        mockMvc.perform(post("/api/v1/work-orders/{id}/start", id)
                        .contentType(MediaType.APPLICATION_JSON))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("IN_PROGRESS"));
    }

    @Test
    @WithMockUser(roles = "ADMIN")
    void completeWorkOrder_shouldReturn200() throws Exception {
        UUID id = UUID.randomUUID();
        WorkOrderResponse response = new WorkOrderResponse(
                id, "WO-789", "Product C", "Desc",
                BigDecimal.valueOf(20), "pcs", WorkOrderStatus.COMPLETED, Priority.LOW,
                LocalDateTime.now().minusDays(5), LocalDateTime.now().minusDays(1),
                LocalDateTime.now().minusDays(5), LocalDateTime.now(), UUID.randomUUID(), null, null, null,
                null, null, null, null, null, null, null,
                List.of(), LocalDateTime.now(), LocalDateTime.now()
        );
        when(workOrderService.completeWorkOrder(id)).thenReturn(response);

        mockMvc.perform(post("/api/v1/work-orders/{id}/complete", id)
                        .contentType(MediaType.APPLICATION_JSON))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("COMPLETED"));
    }

    @Test
    @WithMockUser(roles = "ADMIN")
    void cancelWorkOrder_shouldReturn200() throws Exception {
        UUID id = UUID.randomUUID();
        WorkOrderResponse response = new WorkOrderResponse(
                id, "WO-999", "Product D", "Desc",
                BigDecimal.valueOf(15), "pcs", WorkOrderStatus.CANCELLED, Priority.CRITICAL,
                LocalDateTime.now(), LocalDateTime.now().plusDays(5),
                null, null, UUID.randomUUID(), null, null, null,
                null, null, null, null, null, null, null,
                List.of(), LocalDateTime.now(), LocalDateTime.now()
        );
        when(workOrderService.cancelWorkOrder(id, "Customer request")).thenReturn(response);

        mockMvc.perform(post("/api/v1/work-orders/{id}/cancel", id)
                        .param("reason", "Customer request")
                        .contentType(MediaType.APPLICATION_JSON))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("CANCELLED"));
    }
}
