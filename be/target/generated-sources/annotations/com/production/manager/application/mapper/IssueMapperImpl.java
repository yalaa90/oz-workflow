package com.production.manager.application.mapper;

import com.production.manager.application.dto.request.ReportIssueRequest;
import com.production.manager.application.dto.response.IssueResponse;
import com.production.manager.domain.model.Issue;
import com.production.manager.domain.model.IssuePriority;
import com.production.manager.domain.model.IssueStatus;
import com.production.manager.domain.model.IssueType;
import java.time.LocalDateTime;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class IssueMapperImpl implements IssueMapper {

    @Override
    public Issue toEntity(ReportIssueRequest request) {
        if ( request == null ) {
            return null;
        }

        Issue issue = createEntity();

        issue.setWorkerId( request.workerId() );
        issue.setOperationId( request.operationId() );
        issue.setMachineId( request.machineId() );
        issue.setType( request.type() );
        issue.setPriority( request.priority() );
        issue.setTitle( request.title() );
        issue.setDescription( request.description() );

        return issue;
    }

    @Override
    public IssueResponse toResponse(Issue issue) {
        if ( issue == null ) {
            return null;
        }

        UUID id = null;
        UUID workerId = null;
        UUID operationId = null;
        UUID workOrderId = null;
        UUID machineId = null;
        IssueType type = null;
        IssuePriority priority = null;
        IssueStatus status = null;
        String title = null;
        String description = null;
        String resolution = null;
        LocalDateTime reportedAt = null;
        LocalDateTime resolvedAt = null;
        UUID assignedToId = null;
        LocalDateTime createdAt = null;

        id = issue.getId();
        workerId = issue.getWorkerId();
        operationId = issue.getOperationId();
        workOrderId = issue.getWorkOrderId();
        machineId = issue.getMachineId();
        type = issue.getType();
        priority = issue.getPriority();
        status = issue.getStatus();
        title = issue.getTitle();
        description = issue.getDescription();
        resolution = issue.getResolution();
        reportedAt = issue.getReportedAt();
        resolvedAt = issue.getResolvedAt();
        assignedToId = issue.getAssignedToId();
        createdAt = issue.getCreatedAt();

        String workerName = null;
        String operationName = null;
        String machineName = null;
        String assignedToName = null;

        IssueResponse issueResponse = new IssueResponse( id, workerId, workerName, operationId, operationName, workOrderId, machineId, machineName, type, priority, status, title, description, resolution, reportedAt, resolvedAt, assignedToId, assignedToName, createdAt );

        return issueResponse;
    }
}
