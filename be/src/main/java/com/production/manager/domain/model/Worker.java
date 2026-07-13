package com.production.manager.domain.model;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.Setter;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import java.util.List;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode(callSuper = true)
public class Worker extends BaseEntity {

    private String employeeId;
    private String firstName;
    private String lastName;
    private String email;
    private UUID departmentId;
    private WorkerRole role;
    private UUID shiftId;
    private List<String> skills;
    private boolean isActive;
}
