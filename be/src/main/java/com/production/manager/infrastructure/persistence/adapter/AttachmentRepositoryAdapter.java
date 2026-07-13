package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Attachment;
import com.production.manager.domain.port.out.AttachmentRepository;
import com.production.manager.infrastructure.persistence.mapper.AttachmentPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.AttachmentJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class AttachmentRepositoryAdapter implements AttachmentRepository {

    private final AttachmentJpaRepository jpaRepository;
    private final AttachmentPersistenceMapper mapper;

    @Override
    public Attachment save(Attachment attachment) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(attachment)));
    }

    @Override
    public Optional<Attachment> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<Attachment> findByWorkOrderId(UUID workOrderId) {
        return jpaRepository.findByWorkOrder_Id(workOrderId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
