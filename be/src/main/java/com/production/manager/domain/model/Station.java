package com.production.manager.domain.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode(callSuper = true)
public class Station extends BaseEntity {

    private String name;
    private String code;
    private String description;
    private UUID departmentId;
    private Integer capacity;
    private StationStatus status;
}
