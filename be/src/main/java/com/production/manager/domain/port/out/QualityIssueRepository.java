package com.production.manager.domain.port.out;

import com.production.manager.domain.model.IssueStatus;
import com.production.manager.domain.model.QualityIssue;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface QualityIssueRepository {

    QualityIssue save(QualityIssue qualityIssue);

    Optional<QualityIssue> findById(UUID id);

    List<QualityIssue> findByWorkerId(UUID workerId);

    List<QualityIssue> findByOperationId(UUID operationId);

    List<QualityIssue> findByStatus(IssueStatus status);

    List<QualityIssue> findAll();
}
