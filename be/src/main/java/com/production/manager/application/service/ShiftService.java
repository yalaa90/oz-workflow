package com.production.manager.application.service;

import com.production.manager.application.dto.response.ShiftResponse;
import com.production.manager.application.mapper.ShiftMapper;
import com.production.manager.domain.model.Shift;
import com.production.manager.domain.port.out.ShiftRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.UUID;

@Service
@RequiredArgsConstructor
public class ShiftService {

    private final ShiftRepository shiftRepository;
    private final ShiftMapper shiftMapper;

    @Transactional
    public ShiftResponse createShift(Shift shift) {
        Shift saved = shiftRepository.save(shift);
        return shiftMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public ShiftResponse findById(UUID id) {
        Shift shift = shiftRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Shift not found: " + id));
        return shiftMapper.toResponse(shift);
    }
}
