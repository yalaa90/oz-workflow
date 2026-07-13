-- Worker Assignments
CREATE TABLE worker_assignments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    worker_id UUID NOT NULL REFERENCES workers(id),
    work_order_id UUID NOT NULL REFERENCES work_orders(id),
    operation_id UUID REFERENCES operations(id),
    status VARCHAR(50) NOT NULL DEFAULT 'ASSIGNED',
    assigned_at TIMESTAMP NOT NULL DEFAULT NOW(),
    started_at TIMESTAMP,
    completed_at TIMESTAMP,
    notes VARCHAR(1000),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_assignment_status CHECK (status IN ('ASSIGNED','IN_PROGRESS','COMPLETED','RELEASED'))
);

CREATE INDEX idx_worker_assignments_worker_id ON worker_assignments(worker_id);
CREATE INDEX idx_worker_assignments_work_order_id ON worker_assignments(work_order_id);
CREATE INDEX idx_worker_assignments_operation_id ON worker_assignments(operation_id);
CREATE INDEX idx_worker_assignments_status ON worker_assignments(status);
CREATE INDEX idx_worker_assignments_worker_status ON worker_assignments(worker_id, status);

-- Issues
CREATE TABLE issues (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    worker_id UUID NOT NULL REFERENCES workers(id),
    operation_id UUID REFERENCES operations(id),
    work_order_id UUID REFERENCES work_orders(id),
    machine_id UUID REFERENCES machines(id),
    type VARCHAR(50) NOT NULL,
    priority VARCHAR(50) NOT NULL DEFAULT 'MEDIUM',
    status VARCHAR(50) NOT NULL DEFAULT 'OPEN',
    title VARCHAR(255) NOT NULL,
    description VARCHAR(2000),
    resolution VARCHAR(1000),
    reported_at TIMESTAMP NOT NULL DEFAULT NOW(),
    resolved_at TIMESTAMP,
    assigned_to_id UUID REFERENCES workers(id),
    created_by VARCHAR(255),
    updated_by VARCHAR(255),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_issue_type CHECK (type IN ('EQUIPMENT','MATERIAL','SAFETY','PROCESS','QUALITY','ENVIRONMENT','OTHER')),
    CONSTRAINT check_issue_priority CHECK (priority IN ('LOW','MEDIUM','HIGH','CRITICAL')),
    CONSTRAINT check_issue_status CHECK (status IN ('OPEN','IN_PROGRESS','RESOLVED','CLOSED'))
);

CREATE INDEX idx_issues_worker_id ON issues(worker_id);
CREATE INDEX idx_issues_operation_id ON issues(operation_id);
CREATE INDEX idx_issues_status ON issues(status);
CREATE INDEX idx_issues_type ON issues(type);
CREATE INDEX idx_issues_priority ON issues(priority);

-- Quality Issues
CREATE TABLE quality_issues (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    worker_id UUID NOT NULL REFERENCES workers(id),
    operation_id UUID REFERENCES operations(id),
    work_order_id UUID REFERENCES work_orders(id),
    machine_id UUID REFERENCES machines(id),
    defect_type VARCHAR(100) NOT NULL,
    description VARCHAR(2000),
    quantity_affected DECIMAL(19,4) DEFAULT 0,
    severity VARCHAR(50) NOT NULL DEFAULT 'MINOR',
    status VARCHAR(50) NOT NULL DEFAULT 'OPEN',
    corrective_action VARCHAR(1000),
    reported_at TIMESTAMP NOT NULL DEFAULT NOW(),
    resolved_at TIMESTAMP,
    created_by VARCHAR(255),
    updated_by VARCHAR(255),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_qi_severity CHECK (severity IN ('MINOR','MAJOR','CRITICAL')),
    CONSTRAINT check_qi_status CHECK (status IN ('OPEN','IN_PROGRESS','RESOLVED','CLOSED')),
    CONSTRAINT check_qi_quantity CHECK (quantity_affected >= 0)
);

CREATE INDEX idx_quality_issues_worker_id ON quality_issues(worker_id);
CREATE INDEX idx_quality_issues_operation_id ON quality_issues(operation_id);
CREATE INDEX idx_quality_issues_status ON quality_issues(status);
CREATE INDEX idx_quality_issues_severity ON quality_issues(severity);

-- Attendance
CREATE TABLE attendance (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    worker_id UUID NOT NULL REFERENCES workers(id),
    date DATE NOT NULL,
    shift_id UUID REFERENCES shifts(id),
    status VARCHAR(50) NOT NULL DEFAULT 'PRESENT',
    clock_in TIMESTAMP,
    clock_out TIMESTAMP,
    notes VARCHAR(500),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_attendance_status CHECK (status IN ('PRESENT','ABSENT','LATE','ON_LEAVE','HALF_DAY')),
    CONSTRAINT check_attendance_worker_date UNIQUE (worker_id, date)
);

CREATE INDEX idx_attendance_worker_id ON attendance(worker_id);
CREATE INDEX idx_attendance_date ON attendance(date);
CREATE INDEX idx_attendance_worker_date ON attendance(worker_id, date);
