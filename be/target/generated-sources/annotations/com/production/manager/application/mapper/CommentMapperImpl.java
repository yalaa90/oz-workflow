package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateCommentRequest;
import com.production.manager.application.dto.response.CommentResponse;
import com.production.manager.domain.model.Comment;
import java.time.LocalDateTime;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:19+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class CommentMapperImpl implements CommentMapper {

    @Override
    public Comment toEntity(CreateCommentRequest request) {
        if ( request == null ) {
            return null;
        }

        Comment comment = createEntity();

        comment.setWorkOrderId( request.workOrderId() );
        comment.setContent( request.content() );

        return comment;
    }

    @Override
    public CommentResponse toResponse(Comment comment) {
        if ( comment == null ) {
            return null;
        }

        UUID id = null;
        UUID workOrderId = null;
        String content = null;
        UUID authorId = null;
        String authorName = null;
        LocalDateTime createdAt = null;

        id = comment.getId();
        workOrderId = comment.getWorkOrderId();
        content = comment.getContent();
        authorId = comment.getAuthorId();
        authorName = comment.getAuthorName();
        createdAt = comment.getCreatedAt();

        CommentResponse commentResponse = new CommentResponse( id, workOrderId, content, authorId, authorName, createdAt );

        return commentResponse;
    }
}
