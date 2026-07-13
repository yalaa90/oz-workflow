package com.production.manager.application.service;

import com.production.manager.application.dto.response.AttachmentResponse;
import com.production.manager.application.mapper.AttachmentMapper;
import com.production.manager.domain.model.Attachment;
import com.production.manager.domain.port.out.AttachmentRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class AttachmentService {

    private final AttachmentRepository attachmentRepository;
    private final AttachmentMapper attachmentMapper;

    @Transactional
    public AttachmentResponse createAttachment(Attachment attachment) {
        attachment.setUploadedAt(LocalDateTime.now());
        Attachment saved = attachmentRepository.save(attachment);
        return attachmentMapper.toResponse(saved);
    }

    @Transactional(readOnly = true)
    public List<AttachmentResponse> findByWorkOrderId(UUID workOrderId) {
        return attachmentRepository.findByWorkOrderId(workOrderId).stream()
                .map(attachmentMapper::toResponse)
                .toList();
    }

    @Transactional
    public void deleteAttachment(UUID id) {
        attachmentRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Attachment not found: " + id));
    }
}
