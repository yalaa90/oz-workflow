package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Comment;
import com.production.manager.infrastructure.persistence.entity.CommentJpa;
import com.production.manager.infrastructure.persistence.entity.WorkOrderJpa;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class CommentPersistenceMapperImpl implements CommentPersistenceMapper {

    @Override
    public Comment toDomain(CommentJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Comment comment = new Comment();

        comment.setWorkOrderId( jpaWorkOrderId( jpa ) );
        comment.setId( jpa.getId() );
        comment.setCreatedAt( jpa.getCreatedAt() );
        comment.setUpdatedAt( jpa.getUpdatedAt() );
        comment.setContent( jpa.getContent() );
        comment.setAuthorId( jpa.getAuthorId() );
        comment.setAuthorName( jpa.getAuthorName() );

        return comment;
    }

    @Override
    public CommentJpa toJpa(Comment domain) {
        if ( domain == null ) {
            return null;
        }

        CommentJpa.CommentJpaBuilder commentJpa = CommentJpa.builder();

        commentJpa.content( domain.getContent() );
        commentJpa.authorId( domain.getAuthorId() );
        commentJpa.authorName( domain.getAuthorName() );

        return commentJpa.build();
    }

    private UUID jpaWorkOrderId(CommentJpa commentJpa) {
        WorkOrderJpa workOrder = commentJpa.getWorkOrder();
        if ( workOrder == null ) {
            return null;
        }
        return workOrder.getId();
    }
}
