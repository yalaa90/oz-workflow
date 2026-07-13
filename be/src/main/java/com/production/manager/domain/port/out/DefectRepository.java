package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Defect;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface DefectRepository {

    Defect save(Defect defect);

    Optional<Defect> findById(UUID id);

    List<Defect> findByQualityInspectionId(UUID qualityInspectionId);
}
