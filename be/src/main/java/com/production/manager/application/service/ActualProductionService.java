package com.production.manager.application.service;

import com.production.manager.application.dto.request.RecordActualProductionRequest;
import com.production.manager.application.dto.response.ActualProductionResponse;
import com.production.manager.application.mapper.ActualProductionMapper;
import com.production.manager.domain.model.ActualProduction;
import com.production.manager.domain.port.out.ActualProductionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class ActualProductionService {

    private final ActualProductionRepository actualProductionRepository;
    private final ActualProductionMapper actualProductionMapper;

    @Transactional
    public ActualProductionResponse recordProduction(RecordActualProductionRequest request) {
        ActualProduction actual = actualProductionMapper.toEntity(request);
        if (actual.getQuantityProduced() != null && actual.getQuantityScrapped() != null) {
            actual.setGoodQuantity(actual.getQuantityProduced().subtract(actual.getQuantityScrapped()));
        }
        ActualProduction saved = actualProductionRepository.save(actual);
        return actualProductionMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public List<ActualProductionResponse> findByWorkOrderId(UUID workOrderId) {
        return actualProductionRepository.findByWorkOrderId(workOrderId).stream()
                .map(actualProductionMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<ActualProductionResponse> findByDateRange(LocalDate from, LocalDate to) {
        return actualProductionRepository.findByProducedDateBetween(from, to).stream()
                .map(actualProductionMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public int getTotalQuantityProduced(UUID workOrderId) {
        return actualProductionRepository.sumQuantityProducedByWorkOrderId(workOrderId).orElse(0);
    }
}
