package com.production.manager.application.service;

import com.production.manager.application.dto.request.ReportQualityIssueRequest;
import com.production.manager.application.dto.response.QualityIssueResponse;
import com.production.manager.application.mapper.QualityIssueMapper;
import com.production.manager.domain.event.QualityIssueReportedEvent;
import com.production.manager.domain.exception.QualityIssueNotFoundException;
import com.production.manager.domain.model.IssueStatus;
import com.production.manager.domain.model.QualityIssue;
import com.production.manager.domain.port.out.EventPublisher;
import com.production.manager.domain.port.out.QualityIssueRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class QualityIssueService {

    private final QualityIssueRepository qualityIssueRepository;
    private final QualityIssueMapper qualityIssueMapper;
    private final EventPublisher eventPublisher;

    @Transactional
    public QualityIssueResponse reportQualityIssue(ReportQualityIssueRequest request) {
        QualityIssue qualityIssue = qualityIssueMapper.toEntity(request);
        qualityIssue.setStatus(IssueStatus.OPEN);
        qualityIssue.setReportedAt(LocalDateTime.now());
        QualityIssue saved = qualityIssueRepository.save(qualityIssue);
        eventPublisher.publish(new QualityIssueReportedEvent(
                saved.getId(), saved.getWorkerId(), saved.getOperationId(), saved.getDefectType()));
        return qualityIssueMapper.toResponse(saved);
    }

    @Transactional
    public QualityIssueResponse resolveQualityIssue(UUID id, String correctiveAction) {
        QualityIssue qualityIssue = qualityIssueRepository.findById(id)
                .orElseThrow(() -> new QualityIssueNotFoundException("Quality issue not found: " + id));
        qualityIssue.setStatus(IssueStatus.RESOLVED);
        qualityIssue.setCorrectiveAction(correctiveAction);
        qualityIssue.setResolvedAt(LocalDateTime.now());
        QualityIssue saved = qualityIssueRepository.save(qualityIssue);
        return qualityIssueMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public QualityIssueResponse findById(UUID id) {
        QualityIssue qualityIssue = qualityIssueRepository.findById(id)
                .orElseThrow(() -> new QualityIssueNotFoundException("Quality issue not found: " + id));
        return qualityIssueMapper.toResponse(qualityIssue);
    }

    @Transactional(readOnly = true)
    public List<QualityIssueResponse> findByWorkerId(UUID workerId) {
        return qualityIssueRepository.findByWorkerId(workerId).stream()
                .map(qualityIssueMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<QualityIssueResponse> findByOperationId(UUID operationId) {
        return qualityIssueRepository.findByOperationId(operationId).stream()
                .map(qualityIssueMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<QualityIssueResponse> findOpenIssues() {
        return qualityIssueRepository.findByStatus(IssueStatus.OPEN).stream()
                .map(qualityIssueMapper::toResponse)
                .toList();
    }
}
