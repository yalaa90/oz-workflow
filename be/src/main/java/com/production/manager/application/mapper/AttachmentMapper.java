package com.production.manager.application.mapper;

import com.production.manager.application.dto.response.AttachmentResponse;
import com.production.manager.domain.model.Attachment;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring")
public interface AttachmentMapper {

    AttachmentResponse toResponse(Attachment attachment);
}
