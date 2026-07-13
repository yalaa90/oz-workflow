package com.production.manager.infrastructure.persistence.adapter;

import com.production.manager.domain.model.Comment;
import com.production.manager.domain.port.out.CommentRepository;
import com.production.manager.infrastructure.persistence.mapper.CommentPersistenceMapper;
import com.production.manager.infrastructure.persistence.repository.CommentJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Component
@RequiredArgsConstructor
public class CommentRepositoryAdapter implements CommentRepository {

    private final CommentJpaRepository jpaRepository;
    private final CommentPersistenceMapper mapper;

    @Override
    public Comment save(Comment comment) {
        return mapper.toDomain(jpaRepository.save(mapper.toJpa(comment)));
    }

    @Override
    public Optional<Comment> findById(UUID id) {
        return jpaRepository.findById(id).map(mapper::toDomain);
    }

    @Override
    public List<Comment> findByWorkOrderIdOrderByCreatedAtDesc(UUID workOrderId) {
        return jpaRepository.findByWorkOrder_IdOrderByCreatedAtDesc(workOrderId).stream()
                .map(mapper::toDomain)
                .collect(Collectors.toList());
    }
}
