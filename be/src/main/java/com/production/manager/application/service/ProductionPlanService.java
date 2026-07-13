package com.production.manager.application.service;

import com.production.manager.application.dto.request.CreateProductionPlanRequest;
import com.production.manager.application.dto.response.ProductionPlanResponse;
import com.production.manager.application.mapper.ProductionPlanMapper;
import com.production.manager.domain.model.ProductionPlan;
import com.production.manager.domain.port.out.ProductionPlanRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class ProductionPlanService {

    private final ProductionPlanRepository productionPlanRepository;
    private final ProductionPlanMapper productionPlanMapper;

    @Transactional
    public ProductionPlanResponse createPlan(CreateProductionPlanRequest request) {
        ProductionPlan plan = productionPlanMapper.toEntity(request);
        ProductionPlan saved = productionPlanRepository.save(plan);
        return productionPlanMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public ProductionPlanResponse findById(UUID id) {
        ProductionPlan plan = productionPlanRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Production plan not found: " + id));
        return productionPlanMapper.toResponse(plan);
    }

    @Transactional(readOnly = true)
    public List<ProductionPlanResponse> findByDateRange(LocalDate from, LocalDate to) {
        return productionPlanRepository.findByPlannedDateBetween(from, to).stream()
                .map(productionPlanMapper::toResponse)
                .toList();
    }

    @Transactional
    public ProductionPlanResponse updateActualQuantity(UUID id, java.math.BigDecimal actualQuantity) {
        ProductionPlan plan = productionPlanRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Production plan not found: " + id));
        plan.setActualQuantity(actualQuantity);
        plan.setVariance(actualQuantity.subtract(plan.getPlannedQuantity()));
        ProductionPlan saved = productionPlanRepository.save(plan);
        return productionPlanMapper.toResponse(saved);
    }
}
