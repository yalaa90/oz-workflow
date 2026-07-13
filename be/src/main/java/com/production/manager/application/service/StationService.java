package com.production.manager.application.service;

import com.production.manager.application.dto.request.CreateStationRequest;
import com.production.manager.application.dto.response.StationResponse;
import com.production.manager.application.mapper.StationMapper;
import com.production.manager.domain.model.Station;
import com.production.manager.domain.model.StationStatus;
import com.production.manager.domain.port.out.StationRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class StationService {

    private final StationRepository stationRepository;
    private final StationMapper stationMapper;

    @Transactional
    public StationResponse createStation(CreateStationRequest request) {
        Station station = stationMapper.toEntity(request);
        station.setStatus(StationStatus.ACTIVE);
        Station saved = stationRepository.save(station);
        return stationMapper.toResponse(saved);
    }

    @Transactional
    public StationResponse updateStation(UUID id, CreateStationRequest request) {
        Station station = stationRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Station not found: " + id));
        Station updated = stationMapper.toEntity(request);
        updated.setId(id);
        updated.setStatus(station.getStatus());
        Station saved = stationRepository.save(updated);
        return stationMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public StationResponse findById(UUID id) {
        Station station = stationRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Station not found: " + id));
        return stationMapper.toResponse(station);
    }

    @Transactional(readOnly = true)
    public List<StationResponse> findByDepartmentId(UUID departmentId) {
        return stationRepository.findByDepartmentId(departmentId).stream()
                .map(stationMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<StationResponse> findAll() {
        return stationRepository.findAll().stream()
                .map(stationMapper::toResponse)
                .toList();
    }
}
