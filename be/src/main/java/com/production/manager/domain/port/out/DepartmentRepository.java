package com.production.manager.domain.port.out;

import com.production.manager.domain.model.Department;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface DepartmentRepository {

    Department save(Department department);

    Optional<Department> findById(UUID id);

    Optional<Department> findByName(String name);

    List<Department> findAll();
}
