package com.production.manager.infrastructure.persistence.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import com.production.manager.domain.model.MachineStatus;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "machines")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class MachineJpa extends BaseJpaEntity {

    @Column(nullable = false)
    private String name;

    @Column(nullable = false, unique = true)
    private String code;

    private String description;

    private String machineType;

    @ManyToOne
    @JoinColumn(name = "station_id")
    private StationJpa station;

    @ManyToOne
    @JoinColumn(name = "department_id")
    private DepartmentJpa department;

    @Enumerated(EnumType.STRING)
    private MachineStatus status;

    private boolean isAvailable;

    private LocalDateTime lastMaintenanceDate;

    private LocalDateTime nextMaintenanceDate;

    @Column(precision = 19, scale = 4)
    private BigDecimal totalOperatingHours;

    @Column(precision = 5, scale = 2)
    private BigDecimal oee;
}
