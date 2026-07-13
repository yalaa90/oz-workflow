package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.Attachment;
import com.production.manager.infrastructure.persistence.entity.AttachmentJpa;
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
public class AttachmentPersistenceMapperImpl implements AttachmentPersistenceMapper {

    @Override
    public Attachment toDomain(AttachmentJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        Attachment attachment = new Attachment();

        attachment.setWorkOrderId( jpaWorkOrderId( jpa ) );
        attachment.setId( jpa.getId() );
        attachment.setCreatedAt( jpa.getCreatedAt() );
        attachment.setUpdatedAt( jpa.getUpdatedAt() );
        attachment.setFileName( jpa.getFileName() );
        attachment.setFileUrl( jpa.getFileUrl() );
        attachment.setFileType( jpa.getFileType() );
        attachment.setFileSize( jpa.getFileSize() );
        attachment.setUploadedById( jpa.getUploadedById() );
        attachment.setUploadedByName( jpa.getUploadedByName() );
        attachment.setUploadedAt( jpa.getUploadedAt() );

        return attachment;
    }

    @Override
    public AttachmentJpa toJpa(Attachment domain) {
        if ( domain == null ) {
            return null;
        }

        AttachmentJpa.AttachmentJpaBuilder attachmentJpa = AttachmentJpa.builder();

        attachmentJpa.fileName( domain.getFileName() );
        attachmentJpa.fileUrl( domain.getFileUrl() );
        attachmentJpa.fileType( domain.getFileType() );
        attachmentJpa.fileSize( domain.getFileSize() );
        attachmentJpa.uploadedById( domain.getUploadedById() );
        attachmentJpa.uploadedByName( domain.getUploadedByName() );
        attachmentJpa.uploadedAt( domain.getUploadedAt() );

        return attachmentJpa.build();
    }

    private UUID jpaWorkOrderId(AttachmentJpa attachmentJpa) {
        WorkOrderJpa workOrder = attachmentJpa.getWorkOrder();
        if ( workOrder == null ) {
            return null;
        }
        return workOrder.getId();
    }
}
