package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.AuditLogJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Repository
public interface AuditLogJpaRepository extends JpaRepository<AuditLogJpa, UUID> {

    List<AuditLogJpa> findByEntityNameAndEntityId(String entityName, UUID entityId);

    List<AuditLogJpa> findByPerformedAtBetween(LocalDateTime from, LocalDateTime to);
}
