package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.IssueJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface IssueJpaRepository extends JpaRepository<IssueJpa, UUID> {

    List<IssueJpa> findByWorker_Id(UUID workerId);

    List<IssueJpa> findByOperation_Id(UUID operationId);

    List<IssueJpa> findByStatus(com.production.manager.domain.model.IssueStatus status);

    List<IssueJpa> findAllByOrderByReportedAtDesc();
}
