package com.production.manager.infrastructure.persistence.spec;

import com.production.manager.domain.model.Priority;
import com.production.manager.domain.model.WorkOrderStatus;
import com.production.manager.infrastructure.persistence.entity.WorkOrderJpa;
import jakarta.persistence.criteria.Predicate;
import org.springframework.data.jpa.domain.Specification;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public final class WorkOrderJpaSpecification {

    private WorkOrderJpaSpecification() {
    }

    public static Specification<WorkOrderJpa> withStatus(WorkOrderStatus status) {
        return (root, query, cb) -> status == null ? cb.conjunction() : cb.equal(root.get("status"), status);
    }

    public static Specification<WorkOrderJpa> withPriority(Priority priority) {
        return (root, query, cb) -> priority == null ? cb.conjunction() : cb.equal(root.get("priority"), priority);
    }

    public static Specification<WorkOrderJpa> withDepartmentId(String departmentId) {
        return (root, query, cb) -> departmentId == null
            ? cb.conjunction()
            : cb.equal(root.get("department").get("id").as(String.class), departmentId);
    }

    public static Specification<WorkOrderJpa> withSupervisorId(String supervisorId) {
        return (root, query, cb) -> supervisorId == null
            ? cb.conjunction()
            : cb.equal(root.get("supervisor").get("id").as(String.class), supervisorId);
    }

    public static Specification<WorkOrderJpa> withDateRange(LocalDateTime from, LocalDateTime to) {
        return (root, query, cb) -> {
            if (from == null && to == null) {
                return cb.conjunction();
            }
            if (from != null && to != null) {
                return cb.between(root.get("plannedStartDate"), from, to);
            }
            if (from != null) {
                return cb.greaterThanOrEqualTo(root.get("plannedStartDate"), from);
            }
            return cb.lessThanOrEqualTo(root.get("plannedStartDate"), to);
        };
    }

    public static Specification<WorkOrderJpa> withSearch(String search) {
        return (root, query, cb) -> {
            if (search == null || search.isBlank()) {
                return cb.conjunction();
            }
            String pattern = "%" + search.toLowerCase() + "%";
            List<Predicate> predicates = new ArrayList<>();
            predicates.add(cb.like(cb.lower(root.get("orderNumber")), pattern));
            predicates.add(cb.like(cb.lower(root.get("productName")), pattern));
            predicates.add(cb.like(cb.lower(root.get("description")), pattern));
            predicates.add(cb.like(cb.lower(root.get("sapOrderReference")), pattern));
            return cb.or(predicates.toArray(new Predicate[0]));
        };
    }

    public static Specification<WorkOrderJpa> withFilters(WorkOrderStatus status, Priority priority,
                                                           String departmentId, String supervisorId,
                                                           LocalDateTime dateFrom, LocalDateTime dateTo,
                                                           String search) {
        return Specification
            .where(withStatus(status))
            .and(withPriority(priority))
            .and(withDepartmentId(departmentId))
            .and(withSupervisorId(supervisorId))
            .and(withDateRange(dateFrom, dateTo))
            .and(withSearch(search));
    }
}
