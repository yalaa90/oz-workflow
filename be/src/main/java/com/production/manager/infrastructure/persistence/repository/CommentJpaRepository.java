package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.CommentJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface CommentJpaRepository extends JpaRepository<CommentJpa, UUID> {

    List<CommentJpa> findByWorkOrder_IdOrderByCreatedAtDesc(UUID workOrderId);
}
