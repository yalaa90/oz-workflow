package com.production.manager.infrastructure.persistence.entity;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.Index;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import jakarta.persistence.Version;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.annotations.SQLRestriction;
import com.production.manager.domain.model.Priority;
import com.production.manager.domain.model.WorkOrderStatus;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Entity
@Table(name = "work_orders", indexes = {
    @Index(name = "idx_work_orders_status", columnList = "status"),
    @Index(name = "idx_work_orders_order_number", columnList = "orderNumber"),
    @Index(name = "idx_work_orders_department_id", columnList = "department_id")
})
@SQLRestriction("deleted = false")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class WorkOrderJpa extends BaseJpaEntity {

    @Column(nullable = false, unique = true)
    private String orderNumber;

    private String description;

    private String productName;

    @Column(nullable = false, precision = 19, scale = 4)
    private BigDecimal quantity;

    private String unitOfMeasure;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private WorkOrderStatus status;

    @Enumerated(EnumType.STRING)
    private Priority priority;

    private LocalDateTime plannedStartDate;

    private LocalDateTime plannedEndDate;

    private LocalDateTime actualStartDate;

    private LocalDateTime actualEndDate;

    @ManyToOne
    @JoinColumn(name = "department_id")
    private DepartmentJpa department;

    @ManyToOne
    @JoinColumn(name = "station_id")
    private StationJpa station;

    @ManyToOne
    @JoinColumn(name = "supervisor_id")
    private WorkerJpa supervisor;

    @ManyToOne
    @JoinColumn(name = "material_id")
    private MaterialJpa material;

    @Column(precision = 19, scale = 4)
    private BigDecimal requiredMaterialQuantity;

    @Column(precision = 19, scale = 4)
    private BigDecimal allocatedMaterialQuantity;

    private String sapOrderReference;

    private boolean deleted;

    @Version
    private Long version;

    @OneToMany(mappedBy = "workOrder", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<OperationJpa> operations = new ArrayList<>();

    @OneToMany(mappedBy = "workOrder", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<CommentJpa> comments = new ArrayList<>();

    @OneToMany(mappedBy = "workOrder", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<AttachmentJpa> attachments = new ArrayList<>();
}
