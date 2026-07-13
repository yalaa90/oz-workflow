package com.production.manager.domain.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.EqualsAndHashCode;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode(callSuper = true)
@Builder
public class AuditLog extends BaseEntity {

    private String entityName;
    private UUID entityId;
    private AuditAction action;
    private String oldValues;
    private String newValues;
    private String performedBy;
    private LocalDateTime performedAt;
    private String ipAddress;
}
