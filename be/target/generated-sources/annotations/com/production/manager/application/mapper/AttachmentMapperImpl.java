package com.production.manager.application.mapper;

import com.production.manager.application.dto.response.AttachmentResponse;
import com.production.manager.domain.model.Attachment;
import java.time.LocalDateTime;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class AttachmentMapperImpl implements AttachmentMapper {

    @Override
    public AttachmentResponse toResponse(Attachment attachment) {
        if ( attachment == null ) {
            return null;
        }

        UUID id = null;
        UUID workOrderId = null;
        String fileName = null;
        String fileUrl = null;
        String fileType = null;
        Long fileSize = null;
        UUID uploadedById = null;
        String uploadedByName = null;
        LocalDateTime uploadedAt = null;

        id = attachment.getId();
        workOrderId = attachment.getWorkOrderId();
        fileName = attachment.getFileName();
        fileUrl = attachment.getFileUrl();
        fileType = attachment.getFileType();
        fileSize = attachment.getFileSize();
        uploadedById = attachment.getUploadedById();
        uploadedByName = attachment.getUploadedByName();
        uploadedAt = attachment.getUploadedAt();

        AttachmentResponse attachmentResponse = new AttachmentResponse( id, workOrderId, fileName, fileUrl, fileType, fileSize, uploadedById, uploadedByName, uploadedAt );

        return attachmentResponse;
    }
}
