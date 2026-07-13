-- Work Orders indexes
CREATE INDEX idx_work_orders_status ON work_orders(status) WHERE deleted = FALSE;
CREATE INDEX idx_work_orders_department_id ON work_orders(department_id) WHERE deleted = FALSE;
CREATE INDEX idx_work_orders_station_id ON work_orders(station_id) WHERE deleted = FALSE;
CREATE INDEX idx_work_orders_supervisor_id ON work_orders(supervisor_id) WHERE deleted = FALSE;
CREATE INDEX idx_work_orders_material_id ON work_orders(material_id) WHERE deleted = FALSE;
CREATE INDEX idx_work_orders_order_number ON work_orders(order_number);
CREATE INDEX idx_work_orders_priority ON work_orders(priority) WHERE deleted = FALSE;
CREATE INDEX idx_work_orders_planned_dates ON work_orders(planned_start_date, planned_end_date) WHERE deleted = FALSE;
CREATE INDEX idx_work_orders_actual_dates ON work_orders(actual_start_date, actual_end_date) WHERE deleted = FALSE;
CREATE INDEX idx_work_orders_created_at ON work_orders(created_at DESC) WHERE deleted = FALSE;
CREATE INDEX idx_work_orders_deleted ON work_orders(deleted) WHERE deleted = TRUE;

-- Covering index for work order listings
CREATE INDEX idx_work_orders_listing ON work_orders(status, priority, planned_start_date)
    INCLUDE (order_number, product_name, quantity, unit_of_measure)
    WHERE deleted = FALSE;

-- Full-text search index on work orders
CREATE INDEX idx_work_orders_fts ON work_orders USING gin(
    to_tsvector('english', coalesce(product_name, '') || ' ' || coalesce(description, '') || ' ' || coalesce(order_number, ''))
) WHERE deleted = FALSE;

-- Operations indexes
CREATE INDEX idx_operations_work_order_id ON operations(work_order_id) WHERE deleted = FALSE;
CREATE INDEX idx_operations_machine_id ON operations(machine_id) WHERE deleted = FALSE;
CREATE INDEX idx_operations_worker_id ON operations(worker_id) WHERE deleted = FALSE;
CREATE INDEX idx_operations_status ON operations(status) WHERE deleted = FALSE;
CREATE INDEX idx_operations_sequence ON operations(work_order_id, sequence_number) WHERE deleted = FALSE;
CREATE INDEX idx_operations_bottleneck ON operations(is_bottleneck) WHERE is_bottleneck = TRUE AND deleted = FALSE;

-- Operation Executions indexes
CREATE INDEX idx_op_executions_operation_id ON operation_executions(operation_id) WHERE deleted = FALSE;
CREATE INDEX idx_op_executions_worker_id ON operation_executions(worker_id) WHERE deleted = FALSE;
CREATE INDEX idx_op_executions_machine_id ON operation_executions(machine_id) WHERE deleted = FALSE;
CREATE INDEX idx_op_executions_start_time ON operation_executions(start_time DESC) WHERE deleted = FALSE;
CREATE INDEX idx_op_executions_status ON operation_executions(status) WHERE deleted = FALSE;

-- Machines indexes
CREATE INDEX idx_machines_station_id ON machines(station_id) WHERE deleted = FALSE;
CREATE INDEX idx_machines_department_id ON machines(department_id) WHERE deleted = FALSE;
CREATE INDEX idx_machines_status ON machines(status) WHERE deleted = FALSE;
CREATE INDEX idx_machines_available ON machines(is_available) WHERE is_available = TRUE AND deleted = FALSE;
CREATE INDEX idx_machines_type ON machines(machine_type) WHERE deleted = FALSE;

-- Downtimes indexes
CREATE INDEX idx_downtimes_machine_id ON downtimes(machine_id) WHERE deleted = FALSE;
CREATE INDEX idx_downtimes_start_time ON downtimes(start_time DESC) WHERE deleted = FALSE;
CREATE INDEX idx_downtimes_reason ON downtimes(reason) WHERE deleted = FALSE;
CREATE INDEX idx_downtimes_severity ON downtimes(severity) WHERE deleted = FALSE;
CREATE INDEX idx_downtimes_active ON downtimes(machine_id) WHERE end_time IS NULL AND deleted = FALSE;

-- Composite index for downtime reporting
CREATE INDEX idx_downtimes_report ON downtimes(machine_id, start_time, duration_minutes)
    INCLUDE (reason, severity)
    WHERE deleted = FALSE;

-- Workers indexes
CREATE INDEX idx_workers_department_id ON workers(department_id) WHERE deleted = FALSE;
CREATE INDEX idx_workers_shift_id ON workers(shift_id) WHERE deleted = FALSE;
CREATE INDEX idx_workers_role ON workers(role) WHERE deleted = FALSE;
CREATE INDEX idx_workers_active ON workers(is_active) WHERE is_active = TRUE AND deleted = FALSE;
CREATE INDEX idx_workers_employee_id ON workers(employee_id);

-- Materials indexes
CREATE INDEX idx_materials_code ON materials(code);
CREATE INDEX idx_materials_sap_number ON materials(sap_material_number) WHERE sap_material_number IS NOT NULL;
CREATE INDEX idx_materials_stock_level ON materials(current_stock) WHERE deleted = FALSE;

-- Inventory indexes
CREATE INDEX idx_inventory_material_id ON inventory(material_id) WHERE deleted = FALSE;
CREATE INDEX idx_inventory_warehouse ON inventory(warehouse_location) WHERE deleted = FALSE;

-- Production Plans indexes
CREATE INDEX idx_production_plans_work_order_id ON production_plans(work_order_id) WHERE deleted = FALSE;
CREATE INDEX idx_production_plans_date ON production_plans(planned_date) WHERE deleted = FALSE;
CREATE INDEX idx_production_plans_shift_id ON production_plans(shift_id) WHERE deleted = FALSE;
CREATE INDEX idx_production_plans_station_id ON production_plans(station_id) WHERE deleted = FALSE;

-- Composite index for plan vs actual reporting
CREATE INDEX idx_production_plans_report ON production_plans(planned_date, shift_id, station_id)
    INCLUDE (planned_quantity, actual_quantity)
    WHERE deleted = FALSE;

-- Actual Production indexes
CREATE INDEX idx_actual_production_work_order_id ON actual_production(work_order_id) WHERE deleted = FALSE;
CREATE INDEX idx_actual_production_date ON actual_production(produced_date DESC) WHERE deleted = FALSE;
CREATE INDEX idx_actual_production_shift_id ON actual_production(shift_id) WHERE deleted = FALSE;
CREATE INDEX idx_actual_production_worker_id ON actual_production(worker_id) WHERE deleted = FALSE;
CREATE INDEX idx_actual_production_machine_id ON actual_production(machine_id) WHERE deleted = FALSE;

-- Quality indexes
CREATE INDEX idx_quality_inspections_work_order_id ON quality_inspections(work_order_id) WHERE deleted = FALSE;
CREATE INDEX idx_quality_inspections_result ON quality_inspections(result) WHERE deleted = FALSE;
CREATE INDEX idx_quality_inspections_date ON quality_inspections(inspection_date DESC) WHERE deleted = FALSE;
CREATE INDEX idx_defects_inspection_id ON defects(quality_inspection_id) WHERE deleted = FALSE;
CREATE INDEX idx_defects_severity ON defects(severity) WHERE deleted = FALSE;
CREATE INDEX idx_defects_type ON defects(defect_type) WHERE deleted = FALSE;

-- Work Order History indexes
CREATE INDEX idx_wo_history_work_order_id ON work_order_history(work_order_id) WHERE deleted = FALSE;
CREATE INDEX idx_wo_history_changed_at ON work_order_history(work_order_id, changed_at DESC) WHERE deleted = FALSE;
CREATE INDEX idx_wo_history_action ON work_order_history(action) WHERE deleted = FALSE;

-- Audit Logs indexes
CREATE INDEX idx_audit_logs_entity ON audit_logs(entity_name, entity_id) WHERE deleted = FALSE;
CREATE INDEX idx_audit_logs_performed_at ON audit_logs(performed_at DESC) WHERE deleted = FALSE;
CREATE INDEX idx_audit_logs_performed_by ON audit_logs(performed_by) WHERE deleted = FALSE;
CREATE INDEX idx_audit_logs_action ON audit_logs(action) WHERE deleted = FALSE;

-- Comments and Attachments indexes
CREATE INDEX idx_comments_work_order_id ON comments(work_order_id) WHERE deleted = FALSE;
CREATE INDEX idx_comments_author_id ON comments(author_id) WHERE deleted = FALSE;
CREATE INDEX idx_attachments_work_order_id ON attachments(work_order_id) WHERE deleted = FALSE;
CREATE INDEX idx_attachments_file_type ON attachments(file_type) WHERE deleted = FALSE;

-- Stations indexes
CREATE INDEX idx_stations_department_id ON stations(department_id) WHERE deleted = FALSE;
CREATE INDEX idx_stations_status ON stations(status) WHERE deleted = FALSE;

-- Departments indexes
CREATE INDEX idx_departments_code ON departments(code);
CREATE INDEX idx_departments_active ON departments(is_active) WHERE deleted = FALSE;

-- Shifts indexes
CREATE INDEX idx_shifts_active ON shifts(is_active) WHERE deleted = FALSE;
