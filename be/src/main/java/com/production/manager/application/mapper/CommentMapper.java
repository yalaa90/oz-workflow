package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.CreateCommentRequest;
import com.production.manager.application.dto.response.CommentResponse;
import com.production.manager.domain.model.Comment;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.ObjectFactory;

@Mapper(componentModel = "spring")
public interface CommentMapper {

    @Mapping(target = "id", ignore = true)
    @Mapping(target = "authorId", ignore = true)
    @Mapping(target = "authorName", ignore = true)
    @Mapping(target = "createdAt", ignore = true)
    @Mapping(target = "updatedAt", ignore = true)
    Comment toEntity(CreateCommentRequest request);

    CommentResponse toResponse(Comment comment);

    @ObjectFactory
    default Comment createEntity() {
        return new Comment();
    }
}
