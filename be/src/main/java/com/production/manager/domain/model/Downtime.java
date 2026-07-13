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
public class Downtime extends BaseEntity {

    private UUID machineId;
    private LocalDateTime startTime;
    private LocalDateTime endTime;
    private DowntimeReason reason;
    private String description;
    private DowntimeSeverity severity;
    private Integer durationMinutes;
    private UUID workOrderId;
}
