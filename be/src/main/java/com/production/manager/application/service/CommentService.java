package com.production.manager.application.service;

import com.production.manager.application.dto.request.CreateCommentRequest;
import com.production.manager.application.dto.response.CommentResponse;
import com.production.manager.application.mapper.CommentMapper;
import com.production.manager.domain.model.Comment;
import com.production.manager.domain.port.out.CommentRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class CommentService {

    private final CommentRepository commentRepository;
    private final CommentMapper commentMapper;

    @Transactional
    public CommentResponse createComment(CreateCommentRequest request, UUID authorId, String authorName) {
        Comment comment = commentMapper.toEntity(request);
        comment.setAuthorId(authorId);
        comment.setAuthorName(authorName);
        Comment saved = commentRepository.save(comment);
        return commentMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public List<CommentResponse> findByWorkOrderId(UUID workOrderId) {
        return commentRepository.findByWorkOrderIdOrderByCreatedAtDesc(workOrderId).stream()
                .map(commentMapper::toResponse)
                .toList();
    }

    @Transactional
    public void deleteComment(UUID id) {
        commentRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Comment not found: " + id));
    }
}
