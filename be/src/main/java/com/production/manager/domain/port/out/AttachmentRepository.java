package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Attachment;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface AttachmentRepository {

    Attachment save(Attachment attachment);

    Optional<Attachment> findById(UUID id);

    List<Attachment> findByWorkOrderId(UUID workOrderId);
}
