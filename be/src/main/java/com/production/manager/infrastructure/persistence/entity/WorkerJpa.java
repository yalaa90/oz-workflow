package com.production.manager.infrastructure.persistence.entity;

import jakarta.persistence.Column;
import jakarta.persistence.ElementCollection;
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
import com.production.manager.domain.model.WorkerRole;

import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "workers")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class WorkerJpa extends BaseJpaEntity {

    @Column(nullable = false, unique = true)
    private String employeeId;

    @Column(nullable = false)
    private String firstName;

    @Column(nullable = false)
    private String lastName;

    private String email;

    @ManyToOne
    @JoinColumn(name = "department_id")
    private DepartmentJpa department;

    @Enumerated(EnumType.STRING)
    private WorkerRole role;

    @ManyToOne
    @JoinColumn(name = "shift_id")
    private ShiftJpa shift;

    @ElementCollection
    @Builder.Default
    private List<String> skills = new ArrayList<>();

    private boolean isActive;
}
