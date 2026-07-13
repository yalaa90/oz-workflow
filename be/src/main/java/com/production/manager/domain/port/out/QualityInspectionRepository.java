package com.production.manager.domain.port.out;

import com.production.manager.domain.model.QualityInspection;
import com.production.manager.domain.model.QualityResult;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface QualityInspectionRepository {

    QualityInspection save(QualityInspection qualityInspection);

    Optional<QualityInspection> findById(UUID id);

    List<QualityInspection> findByWorkOrderId(UUID workOrderId);

    List<QualityInspection> findByResult(QualityResult result);
}
