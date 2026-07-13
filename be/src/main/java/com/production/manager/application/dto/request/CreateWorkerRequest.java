package com.production.manager.application.dto.request;

import com.production.manager.domain.model.WorkerRole;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.util.List;
import java.util.UUID;

public record CreateWorkerRequest(
        @NotBlank String employeeId,
        @NotBlank String firstName,
        @NotBlank String lastName,
        @NotBlank @Email String email,
        @NotNull UUID departmentId,
        @NotNull WorkerRole role,
        @NotNull UUID shiftId,
        List<String> skills
) {}
