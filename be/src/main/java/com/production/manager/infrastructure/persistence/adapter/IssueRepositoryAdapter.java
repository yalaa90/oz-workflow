package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Issue;
import com.production.manager.domain.model.IssueStatus;
import com.production.manager.domain.port.out.IssueRepository;
import com.production.manager.infrastructure.persistence.mapper.IssuePersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.IssueJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class IssueRepositoryAdapter implements IssueRepository {

    private final IssueJpaRepository jpaRepository;
    private final IssuePersistenceMapper mapper;

    @Override
    public Issue save(Issue issue) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(issue)));
    }

    @Override
    public Optional<Issue> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<Issue> findByWorkerId(UUID workerId) {
        return jpaRepository.findByWorker_Id(workerId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<Issue> findByOperationId(UUID operationId) {
        return jpaRepository.findByOperation_Id(operationId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<Issue> findByStatus(IssueStatus status) {
        return jpaRepository.findByStatus(status).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<Issue> findAll() {
        return jpaRepository.findAllByOrderByReportedAtDesc().stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
