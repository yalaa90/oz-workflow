package com.production.manager.application.service;

import com.production.manager.application.dto.request.RecordQualityInspectionRequest;
import com.production.manager.application.dto.response.DefectResponse;
import com.production.manager.application.dto.response.QualityInspectionResponse;
import com.production.manager.application.mapper.DefectMapper;
import com.production.manager.application.mapper.QualityInspectionMapper;
import com.production.manager.domain.event.QualityApprovedEvent;
import com.production.manager.domain.event.QualityRejectedEvent;
import com.production.manager.domain.model.Defect;
import com.production.manager.domain.model.QualityInspection;
import com.production.manager.domain.model.QualityResult;
import com.production.manager.domain.port.out.DefectRepository;
import com.production.manager.domain.port.out.EventPublisher;
import com.production.manager.domain.port.out.QualityInspectionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class QualityService {

    private final QualityInspectionRepository qualityInspectionRepository;
    private final DefectRepository defectRepository;
    private final EventPublisher eventPublisher;
    private final QualityInspectionMapper qualityInspectionMapper;
    private final DefectMapper defectMapper;

    @Transactional
    public QualityInspectionResponse recordInspection(RecordQualityInspectionRequest request) {
        QualityInspection inspection = qualityInspectionMapper.toEntity(request);
        QualityInspection saved = qualityInspectionRepository.save(inspection);

        if (saved.getResult() == QualityResult.PASS || saved.getResult() == QualityResult.CONDITIONAL_PASS) {
            eventPublisher.publish(new QualityApprovedEvent(saved.getId(), saved.getWorkOrderId()));
        } else {
            int defectCount = saved.getTotalRejected() != null ? saved.getTotalRejected().intValue() : 0;
            eventPublisher.publish(new QualityRejectedEvent(saved.getId(), saved.getWorkOrderId(), defectCount));
        }

        return qualityInspectionMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public List<QualityInspectionResponse> findByWorkOrderId(UUID workOrderId) {
        return qualityInspectionRepository.findByWorkOrderId(workOrderId).stream()
                .map(qualityInspectionMapper::toResponse)
                .toList();
    }

    @Transactional
    public DefectResponse recordDefect(Defect defect) {
        Defect saved = defectRepository.save(defect);
        return defectMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public List<DefectResponse> findDefectsByInspectionId(UUID inspectionId) {
        return defectRepository.findByQualityInspectionId(inspectionId).stream()
                .map(defectMapper::toResponse)
                .toList();
    }
}
