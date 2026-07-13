package com.production.manager.domain.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode(callSuper = true)
public class Attachment extends BaseEntity {

    private UUID workOrderId;
    private String fileName;
    private String fileUrl;
    private String fileType;
    private Long fileSize;
    private UUID uploadedById;
    private String uploadedByName;
    private LocalDateTime uploadedAt;
}
