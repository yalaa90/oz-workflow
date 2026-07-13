package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.IssueStatus;
import com.production.manager.domain.model.QualityIssue;
import com.production.manager.domain.port.out.QualityIssueRepository;
import com.production.manager.infrastructure.persistence.mapper.QualityIssuePersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.QualityIssueJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class QualityIssueRepositoryAdapter implements QualityIssueRepository {

    private final QualityIssueJpaRepository jpaRepository;
    private final QualityIssuePersistenceMapper mapper;

    @Override
    public QualityIssue save(QualityIssue qualityIssue) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(qualityIssue)));
    }

    @Override
    public Optional<QualityIssue> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<QualityIssue> findByWorkerId(UUID workerId) {
        return jpaRepository.findByWorker_Id(workerId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<QualityIssue> findByOperationId(UUID operationId) {
        return jpaRepository.findByOperation_Id(operationId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<QualityIssue> findByStatus(IssueStatus status) {
        return jpaRepository.findByStatus(status).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<QualityIssue> findAll() {
        return jpaRepository.findAllByOrderByReportedAtDesc().stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
