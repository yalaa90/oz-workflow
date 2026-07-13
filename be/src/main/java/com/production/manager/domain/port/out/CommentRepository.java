package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Comment;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface CommentRepository {

    Comment save(Comment comment);

    Optional<Comment> findById(UUID id);

    List<Comment> findByWorkOrderIdOrderByCreatedAtDesc(UUID workOrderId);
}
