package com.production.manager.domain.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode(callSuper = true)
public class Machine extends BaseEntity {

    private String name;
    private String code;
    private String description;
    private String machineType;
    private UUID stationId;
    private UUID departmentId;
    private MachineStatus status;
    private boolean isAvailable;
    private LocalDateTime lastMaintenanceDate;
    private LocalDateTime nextMaintenanceDate;
    private BigDecimal totalOperatingHours;
    private BigDecimal oee;
}
