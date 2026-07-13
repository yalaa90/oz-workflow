package com.production.manager.application.specification;

import com.production.manager.application.dto.request.WorkOrderFilterRequest;
import com.production.manager.domain.model.Priority;
import com.production.manager.domain.model.WorkOrder;
import com.production.manager.domain.model.WorkOrderStatus;
import jakarta.persistence.criteria.Predicate;
import org.springframework.data.jpa.domain.Specification;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class WorkOrderSpecification {

    private WorkOrderSpecification() {}

    public static Specification<WorkOrder> buildSpecification(WorkOrderFilterRequest filter) {
        return (root, query, criteriaBuilder) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (filter.status() != null) {
                predicates.add(criteriaBuilder.equal(root.get("status"), filter.status()));
            }

            if (filter.priority() != null) {
                predicates.add(criteriaBuilder.equal(root.get("priority"), filter.priority()));
            }

            if (filter.departmentId() != null) {
                predicates.add(criteriaBuilder.equal(root.get("departmentId"), filter.departmentId()));
            }

            if (filter.supervisorId() != null) {
                predicates.add(criteriaBuilder.equal(root.get("supervisorId"), filter.supervisorId()));
            }

            if (filter.dateFrom() != null) {
                predicates.add(criteriaBuilder.greaterThanOrEqualTo(root.get("plannedStartDate"), filter.dateFrom()));
            }

            if (filter.dateTo() != null) {
                predicates.add(criteriaBuilder.lessThanOrEqualTo(root.get("plannedEndDate"), filter.dateTo()));
            }

            if (filter.search() != null && !filter.search().isBlank()) {
                String searchPattern = "%" + filter.search().toLowerCase() + "%";
                Predicate productNameLike = criteriaBuilder.like(criteriaBuilder.lower(root.get("productName")), searchPattern);
                Predicate descriptionLike = criteriaBuilder.like(criteriaBuilder.lower(root.get("description")), searchPattern);
                Predicate orderNumberLike = criteriaBuilder.like(criteriaBuilder.lower(root.get("orderNumber")), searchPattern);
                predicates.add(criteriaBuilder.or(productNameLike, descriptionLike, orderNumberLike));
            }

            return criteriaBuilder.and(predicates.toArray(new Predicate[0]));
        };
    }

    public static Specification<WorkOrder> hasStatus(WorkOrderStatus status) {
        return (root, query, cb) -> cb.equal(root.get("status"), status);
    }

    public static Specification<WorkOrder> hasPriority(Priority priority) {
        return (root, query, cb) -> cb.equal(root.get("priority"), priority);
    }

    public static Specification<WorkOrder> hasDepartmentId(java.util.UUID departmentId) {
        return (root, query, cb) -> cb.equal(root.get("departmentId"), departmentId);
    }

    public static Specification<WorkOrder> hasSupervisorId(java.util.UUID supervisorId) {
        return (root, query, cb) -> cb.equal(root.get("supervisorId"), supervisorId);
    }

    public static Specification<WorkOrder> plannedDateBetween(LocalDateTime from, LocalDateTime to) {
        return (root, query, cb) -> cb.between(root.get("plannedStartDate"), from, to);
    }

    public static Specification<WorkOrder> searchByText(String text) {
        return (root, query, cb) -> {
            String pattern = "%" + text.toLowerCase() + "%";
            return cb.or(
                    cb.like(cb.lower(root.get("productName")), pattern),
                    cb.like(cb.lower(root.get("description")), pattern),
                    cb.like(cb.lower(root.get("orderNumber")), pattern)
            );
        };
    }
}
