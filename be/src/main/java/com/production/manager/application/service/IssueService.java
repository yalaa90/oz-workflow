package com.production.manager.application.service;

import com.production.manager.application.dto.request.ReportIssueRequest;
import com.production.manager.application.dto.response.IssueResponse;
import com.production.manager.application.mapper.IssueMapper;
import com.production.manager.domain.event.IssueReportedEvent;
import com.production.manager.domain.exception.IssueNotFoundException;
import com.production.manager.domain.model.Issue;
import com.production.manager.domain.model.IssueStatus;
import com.production.manager.domain.port.out.EventPublisher;
import com.production.manager.domain.port.out.IssueRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class IssueService {

    private final IssueRepository issueRepository;
    private final IssueMapper issueMapper;
    private final EventPublisher eventPublisher;

    @Transactional
    public IssueResponse reportIssue(ReportIssueRequest request) {
        Issue issue = issueMapper.toEntity(request);
        issue.setStatus(IssueStatus.OPEN);
        issue.setReportedAt(LocalDateTime.now());
        Issue saved = issueRepository.save(issue);
        eventPublisher.publish(new IssueReportedEvent(
                saved.getId(), saved.getWorkerId(), saved.getOperationId(), saved.getType().name()));
        return issueMapper.toResponse(saved);
    }

    @Transactional
    public IssueResponse resolveIssue(UUID id, String resolution) {
        Issue issue = issueRepository.findById(id)
                .orElseThrow(() -> new IssueNotFoundException("Issue not found: " + id));
        issue.setStatus(IssueStatus.RESOLVED);
        issue.setResolution(resolution);
        issue.setResolvedAt(LocalDateTime.now());
        Issue saved = issueRepository.save(issue);
        return issueMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public IssueResponse findById(UUID id) {
        Issue issue = issueRepository.findById(id)
                .orElseThrow(() -> new IssueNotFoundException("Issue not found: " + id));
        return issueMapper.toResponse(issue);
    }

    @Transactional(readOnly = true)
    public List<IssueResponse> findByWorkerId(UUID workerId) {
        return issueRepository.findByWorkerId(workerId).stream()
                .map(issueMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<IssueResponse> findByOperationId(UUID operationId) {
        return issueRepository.findByOperationId(operationId).stream()
                .map(issueMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<IssueResponse> findOpenIssues() {
        return issueRepository.findByStatus(IssueStatus.OPEN).stream()
                .map(issueMapper::toResponse)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<IssueResponse> findAll() {
        return issueRepository.findAll().stream()
                .map(issueMapper::toResponse)
                .toList();
    }
}
