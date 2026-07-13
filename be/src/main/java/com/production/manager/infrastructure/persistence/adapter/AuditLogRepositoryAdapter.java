package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.AuditLog;
import com.production.manager.domain.port.out.AuditLogRepository;
import com.production.manager.infrastructure.persistence.mapper.AuditLogPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.AuditLogJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class AuditLogRepositoryAdapter implements AuditLogRepository {

    private final AuditLogJpaRepository jpaRepository;
    private final AuditLogPersistenceMapper mapper;

    @Override
    public AuditLog save(AuditLog auditLog) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(auditLog)));
    }

    @Override
    public Optional<AuditLog> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<AuditLog> findByEntityNameAndEntityId(String entityName, UUID entityId) {
        return jpaRepository.findByEntityNameAndEntityId(entityName, entityId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }

    @Override
    public List<AuditLog> findByPerformedAtBetween(LocalDateTime from, LocalDateTime to) {
        return jpaRepository.findByPerformedAtBetween(from, to).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
