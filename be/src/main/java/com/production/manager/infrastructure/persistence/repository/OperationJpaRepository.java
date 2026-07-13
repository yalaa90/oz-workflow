package com.production.manager.infrastructure.persistence.repository;

import com.production.manager.infrastructure.persistence.entity.OperationJpa;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface OperationJpaRepository extends JpaRepository<OperationJpa, UUID> {

    List<OperationJpa> findByWorkOrder_IdOrderBySequenceNumber(UUID workOrderId);

    List<OperationJpa> findByWorkOrder_Id(UUID workOrderId);
}
