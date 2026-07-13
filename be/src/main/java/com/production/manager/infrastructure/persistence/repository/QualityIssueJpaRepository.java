package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.QualityIssueJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface QualityIssueJpaRepository extends JpaRepository<QualityIssueJpa, UUID> {

    List<QualityIssueJpa> findByWorker_Id(UUID workerId);

    List<QualityIssueJpa> findByOperation_Id(UUID operationId);

    List<QualityIssueJpa> findByStatus(com.production.manager.domain.model.IssueStatus status);

    List<QualityIssueJpa> findAllByOrderByReportedAtDesc();
}
