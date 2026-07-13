CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Departments
CREATE TABLE departments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(1000),
    manager_id UUID,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP
);

-- Stations
CREATE TABLE stations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(1000),
    department_id UUID NOT NULL REFERENCES departments(id),
    capacity INTEGER,
    status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP
);

-- Shifts
CREATE TABLE shifts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_shift_time CHECK (start_time != end_time)
);

-- Workers
CREATE TABLE workers (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    employee_id VARCHAR(50) NOT NULL UNIQUE,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    department_id UUID REFERENCES departments(id),
    role VARCHAR(50) NOT NULL DEFAULT 'OPERATOR',
    shift_id UUID REFERENCES shifts(id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP
);

-- Worker skills (element collection)
CREATE TABLE worker_skills (
    worker_id UUID NOT NULL REFERENCES workers(id) ON DELETE CASCADE,
    skill VARCHAR(100) NOT NULL,
    PRIMARY KEY (worker_id, skill)
);

-- Materials
CREATE TABLE materials (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(1000),
    unit_of_measure VARCHAR(50) NOT NULL,
    unit_cost DECIMAL(19,4) DEFAULT 0,
    min_stock_level DECIMAL(19,4) DEFAULT 0,
    current_stock DECIMAL(19,4) DEFAULT 0,
    supplier_name VARCHAR(255),
    sap_material_number VARCHAR(100),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_unit_cost CHECK (unit_cost >= 0),
    CONSTRAINT check_min_stock CHECK (min_stock_level >= 0),
    CONSTRAINT check_current_stock CHECK (current_stock >= 0)
);

-- Inventory
CREATE TABLE inventory (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    material_id UUID NOT NULL REFERENCES materials(id),
    warehouse_location VARCHAR(255),
    quantity DECIMAL(19,4) NOT NULL DEFAULT 0,
    reserved_quantity DECIMAL(19,4) NOT NULL DEFAULT 0,
    available_quantity DECIMAL(19,4) NOT NULL DEFAULT 0,
    last_updated TIMESTAMP NOT NULL DEFAULT NOW(),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_quantity CHECK (quantity >= 0),
    CONSTRAINT check_reserved CHECK (reserved_quantity >= 0),
    CONSTRAINT check_available CHECK (available_quantity >= 0)
);

-- Machines
CREATE TABLE machines (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(1000),
    machine_type VARCHAR(100) NOT NULL,
    station_id UUID REFERENCES stations(id),
    department_id UUID REFERENCES departments(id),
    status VARCHAR(50) NOT NULL DEFAULT 'AVAILABLE',
    is_available BOOLEAN NOT NULL DEFAULT TRUE,
    last_maintenance_date TIMESTAMP,
    next_maintenance_date TIMESTAMP,
    total_operating_hours DECIMAL(19,4) DEFAULT 0,
    oee DECIMAL(5,4) DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_total_hours CHECK (total_operating_hours >= 0),
    CONSTRAINT check_oee CHECK (oee >= 0 AND oee <= 1)
);

-- Downtimes
CREATE TABLE downtimes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    machine_id UUID NOT NULL REFERENCES machines(id),
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP,
    reason VARCHAR(50) NOT NULL,
    description VARCHAR(1000),
    severity VARCHAR(50) NOT NULL DEFAULT 'MEDIUM',
    duration_minutes INTEGER,
    work_order_id UUID,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_downtime_duration CHECK (duration_minutes IS NULL OR duration_minutes >= 0)
);

-- Work Orders
CREATE TABLE work_orders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    order_number VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(1000),
    product_name VARCHAR(255) NOT NULL,
    quantity DECIMAL(19,4) NOT NULL,
    unit_of_measure VARCHAR(50) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'DRAFT',
    priority VARCHAR(50) NOT NULL DEFAULT 'MEDIUM',
    planned_start_date TIMESTAMP NOT NULL,
    planned_end_date TIMESTAMP NOT NULL,
    actual_start_date TIMESTAMP,
    actual_end_date TIMESTAMP,
    department_id UUID REFERENCES departments(id),
    station_id UUID REFERENCES stations(id),
    supervisor_id UUID REFERENCES workers(id),
    material_id UUID REFERENCES materials(id),
    required_material_quantity DECIMAL(19,4),
    allocated_material_quantity DECIMAL(19,4),
    sap_order_reference VARCHAR(100),
    version BIGINT NOT NULL DEFAULT 0,
    created_by VARCHAR(255),
    updated_by VARCHAR(255),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_quantity_positive CHECK (quantity > 0),
    CONSTRAINT check_planned_dates CHECK (planned_end_date > planned_start_date),
    CONSTRAINT check_status CHECK (status IN ('DRAFT','PLANNED','SCHEDULED','IN_PROGRESS','ON_HOLD','COMPLETED','CANCELLED')),
    CONSTRAINT check_priority CHECK (priority IN ('LOW','MEDIUM','HIGH','CRITICAL'))
);

-- Operations
CREATE TABLE operations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    work_order_id UUID NOT NULL REFERENCES work_orders(id),
    name VARCHAR(255) NOT NULL,
    description VARCHAR(1000),
    sequence_number INTEGER NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    planned_duration_minutes INTEGER,
    actual_duration_minutes INTEGER,
    status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    machine_id UUID REFERENCES machines(id),
    worker_id UUID REFERENCES workers(id),
    quantity DECIMAL(19,4),
    defect_quantity DECIMAL(19,4) DEFAULT 0,
    is_bottleneck BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_sequence_positive CHECK (sequence_number > 0),
    CONSTRAINT check_operation_status CHECK (status IN ('PENDING','IN_PROGRESS','COMPLETED','ON_HOLD','CANCELLED')),
    CONSTRAINT check_operation_type CHECK (operation_type IN ('CUTTING','ASSEMBLING','MACHINING','WELDING','PAINTING','PACKAGING','QUALITY_CHECK','OTHER'))
);

-- Work Order Operations junction table
CREATE TABLE work_order_operations (
    work_order_id UUID NOT NULL REFERENCES work_orders(id) ON DELETE CASCADE,
    operation_id UUID NOT NULL REFERENCES operations(id) ON DELETE CASCADE,
    PRIMARY KEY (work_order_id, operation_id)
);

-- Operation Executions
CREATE TABLE operation_executions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    operation_id UUID NOT NULL REFERENCES operations(id),
    worker_id UUID REFERENCES workers(id),
    machine_id UUID REFERENCES machines(id),
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP,
    quantity_produced DECIMAL(19,4) DEFAULT 0,
    quantity_scrapped DECIMAL(19,4) DEFAULT 0,
    status VARCHAR(50) NOT NULL DEFAULT 'STARTED',
    notes VARCHAR(1000),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_execution_status CHECK (status IN ('STARTED','PAUSED','COMPLETED','ABORTED')),
    CONSTRAINT check_quantity_produced CHECK (quantity_produced >= 0),
    CONSTRAINT check_quantity_scrapped CHECK (quantity_scrapped >= 0)
);

-- Quality Inspections
CREATE TABLE quality_inspections (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    work_order_id UUID NOT NULL REFERENCES work_orders(id),
    operation_id UUID REFERENCES operations(id),
    inspector_id UUID REFERENCES workers(id),
    inspection_date TIMESTAMP NOT NULL DEFAULT NOW(),
    result VARCHAR(50) NOT NULL,
    total_inspected DECIMAL(19,4) NOT NULL DEFAULT 0,
    total_accepted DECIMAL(19,4) NOT NULL DEFAULT 0,
    total_rejected DECIMAL(19,4) NOT NULL DEFAULT 0,
    comments VARCHAR(1000),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_inspection_result CHECK (result IN ('PASS','FAIL','CONDITIONAL_PASS')),
    CONSTRAINT check_inspected_positive CHECK (total_inspected >= 0),
    CONSTRAINT check_accepted_positive CHECK (total_accepted >= 0),
    CONSTRAINT check_rejected_positive CHECK (total_rejected >= 0)
);

-- Defects
CREATE TABLE defects (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    quality_inspection_id UUID NOT NULL REFERENCES quality_inspections(id),
    defect_type VARCHAR(100) NOT NULL,
    description VARCHAR(1000),
    quantity DECIMAL(19,4) NOT NULL DEFAULT 0,
    severity VARCHAR(50) NOT NULL DEFAULT 'MINOR',
    corrective_action VARCHAR(1000),
    reported_by_id UUID REFERENCES workers(id),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_defect_severity CHECK (severity IN ('MINOR','MAJOR','CRITICAL')),
    CONSTRAINT check_defect_quantity CHECK (quantity >= 0)
);

-- Production Plans
CREATE TABLE production_plans (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    work_order_id UUID NOT NULL REFERENCES work_orders(id),
    planned_date DATE NOT NULL,
    planned_quantity DECIMAL(19,4) NOT NULL,
    shift_id UUID REFERENCES shifts(id),
    station_id UUID REFERENCES stations(id),
    actual_quantity DECIMAL(19,4),
    variance DECIMAL(19,4),
    notes VARCHAR(1000),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_planned_qty CHECK (planned_quantity > 0)
);

-- Actual Production
CREATE TABLE actual_production (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    work_order_id UUID NOT NULL REFERENCES work_orders(id),
    operation_id UUID REFERENCES operations(id),
    produced_date DATE NOT NULL,
    shift_id UUID REFERENCES shifts(id),
    quantity_produced DECIMAL(19,4) NOT NULL DEFAULT 0,
    quantity_scrapped DECIMAL(19,4) NOT NULL DEFAULT 0,
    good_quantity DECIMAL(19,4) NOT NULL DEFAULT 0,
    worker_id UUID REFERENCES workers(id),
    machine_id UUID REFERENCES machines(id),
    cycle_time_minutes DECIMAL(19,4),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_qty_produced CHECK (quantity_produced >= 0),
    CONSTRAINT check_qty_scrapped CHECK (quantity_scrapped >= 0),
    CONSTRAINT check_good_qty CHECK (good_quantity >= 0)
);

-- Work Order History
CREATE TABLE work_order_history (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    work_order_id UUID NOT NULL REFERENCES work_orders(id),
    action VARCHAR(50) NOT NULL,
    previous_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_by UUID,
    changed_at TIMESTAMP NOT NULL DEFAULT NOW(),
    comments VARCHAR(1000),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP
);

-- Audit Logs
CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entity_name VARCHAR(255) NOT NULL,
    entity_id UUID NOT NULL,
    action VARCHAR(50) NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(255),
    performed_at TIMESTAMP NOT NULL DEFAULT NOW(),
    ip_address VARCHAR(50),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP,
    CONSTRAINT check_audit_action CHECK (action IN ('CREATE','UPDATE','DELETE'))
);

-- Comments
CREATE TABLE comments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    work_order_id UUID NOT NULL REFERENCES work_orders(id),
    content TEXT NOT NULL,
    author_id UUID,
    author_name VARCHAR(255),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP
);

-- Attachments
CREATE TABLE attachments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    work_order_id UUID NOT NULL REFERENCES work_orders(id),
    file_name VARCHAR(255) NOT NULL,
    file_url VARCHAR(1000) NOT NULL,
    file_type VARCHAR(100),
    file_size BIGINT,
    uploaded_by_id UUID,
    uploaded_by_name VARCHAR(255),
    uploaded_at TIMESTAMP NOT NULL DEFAULT NOW(),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    deleted_at TIMESTAMP
);
