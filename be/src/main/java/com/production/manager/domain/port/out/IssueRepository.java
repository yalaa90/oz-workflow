package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Issue;
import com.production.manager.domain.model.IssueStatus;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface IssueRepository {

    Issue save(Issue issue);

    Optional<Issue> findById(UUID id);

    List<Issue> findByWorkerId(UUID workerId);

    List<Issue> findByOperationId(UUID operationId);

    List<Issue> findByStatus(IssueStatus status);

    List<Issue> findAll();
}
