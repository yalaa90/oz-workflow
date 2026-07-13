-- V6: Comprehensive seed data for work orders, operations, executions, quality, production, worker portal, and more
-- NOTE: Run V3 first to seed departments, stations, shifts, machines, workers, materials

-- ============================================================
-- 1. Work Orders (WO-2026-0142 through WO-2026-0150)
-- ============================================================

INSERT INTO work_orders (id, order_number, product_name, description, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, actual_start_date, department_id, station_id, supervisor_id, material_id, sap_order_reference, version, created_at, updated_at, deleted)
SELECT
    '10000001-0000-4000-a000-000000000001',
    'WO-2026-0142',
    'Bus Body Metal Bracket',
    'Metal bracket for bus body framework assembly',
    320,
    'pcs',
    'IN_PROGRESS',
    'HIGH',
    NOW() - INTERVAL '10 days',
    NOW() + INTERVAL '5 days',
    NOW() - INTERVAL '5 days',
    (SELECT id FROM departments WHERE code = 'ASSY'),
    (SELECT id FROM stations WHERE code = 'ASSY-L1'),
    (SELECT id FROM workers WHERE employee_id = 'EMP003'),
    (SELECT id FROM materials WHERE code = 'STL-PL-10'),
    'SAP-4000142',
    0,
    NOW(),
    NOW(),
    false
WHERE NOT EXISTS (SELECT 1 FROM work_orders WHERE order_number = 'WO-2026-0142');

INSERT INTO work_orders (id, order_number, product_name, description, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, department_id, station_id, supervisor_id, material_id, sap_order_reference, version, created_at, updated_at, deleted)
SELECT
    '10000001-0000-4000-a000-000000000002',
    'WO-2026-0143',
    'Seat Frame Support',
    'Welded support bracket for vehicle seat frame',
    180,
    'pcs',
    'IN_PROGRESS',
    'MEDIUM',
    NOW() - INTERVAL '12 days',
    NOW() + INTERVAL '3 days',
    NOW() - INTERVAL '4 days',
    (SELECT id FROM departments WHERE code = 'WELD'),
    (SELECT id FROM stations WHERE code = 'WELD-B1'),
    (SELECT id FROM workers WHERE employee_id = 'EMP008'),
    (SELECT id FROM materials WHERE code = 'STN-RD-20'),
    'SAP-4000143',
    0,
    NOW(),
    NOW(),
    false
WHERE NOT EXISTS (SELECT 1 FROM work_orders WHERE order_number = 'WO-2026-0143');

INSERT INTO work_orders (id, order_number, product_name, description, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, department_id, station_id, supervisor_id, material_id, sap_order_reference, version, created_at, updated_at, deleted)
SELECT
    '10000001-0000-4000-a000-000000000003',
    'WO-2026-0144',
    'Door Mounting Plate',
    'Precision-cut mounting plate for vehicle doors',
    240,
    'pcs',
    'PLANNED',
    'HIGH',
    NOW() + INTERVAL '2 days',
    NOW() + INTERVAL '12 days',
    NULL,
    (SELECT id FROM departments WHERE code = 'MACH'),
    (SELECT id FROM stations WHERE code = 'MACH-CNC'),
    (SELECT id FROM workers WHERE employee_id = 'EMP002'),
    (SELECT id FROM materials WHERE code = 'ALM-SH-03'),
    'SAP-4000144',
    0,
    NOW(),
    NOW(),
    false
WHERE NOT EXISTS (SELECT 1 FROM work_orders WHERE order_number = 'WO-2026-0144');

INSERT INTO work_orders (id, order_number, product_name, description, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, department_id, station_id, supervisor_id, material_id, sap_order_reference, version, created_at, updated_at, deleted)
SELECT
    '10000001-0000-4000-a000-000000000004',
    'WO-2026-0145',
    'Chassis Reinforcement Plate',
    'Heavy-duty reinforcement plate for chassis',
    80,
    'pcs',
    'ON_HOLD',
    'MEDIUM',
    NOW() - INTERVAL '15 days',
    NOW() - INTERVAL '1 day',
    NULL,
    (SELECT id FROM departments WHERE code = 'MACH'),
    (SELECT id FROM stations WHERE code = 'MACH-CNC'),
    (SELECT id FROM workers WHERE employee_id = 'EMP002'),
    (SELECT id FROM materials WHERE code = 'STL-PL-10'),
    'SAP-4000145',
    0,
    NOW(),
    NOW(),
    false
WHERE NOT EXISTS (SELECT 1 FROM work_orders WHERE order_number = 'WO-2026-0145');

INSERT INTO work_orders (id, order_number, product_name, description, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, actual_start_date, department_id, station_id, supervisor_id, material_id, sap_order_reference, version, created_at, updated_at, deleted)
SELECT
    '10000001-0000-4000-a000-000000000005',
    'WO-2026-0146',
    'Side Panel Connector',
    'Connector bracket for side panel assembly',
    400,
    'pcs',
    'IN_PROGRESS',
    'LOW',
    NOW() - INTERVAL '8 days',
    NOW() + INTERVAL '7 days',
    NOW() - INTERVAL '4 days',
    (SELECT id FROM departments WHERE code = 'WELD'),
    (SELECT id FROM stations WHERE code = 'WELD-B1'),
    (SELECT id FROM workers WHERE employee_id = 'EMP008'),
    (SELECT id FROM materials WHERE code = 'WLD-RD-32'),
    'SAP-4000146',
    0,
    NOW(),
    NOW(),
    false
WHERE NOT EXISTS (SELECT 1 FROM work_orders WHERE order_number = 'WO-2026-0146');

INSERT INTO work_orders (id, order_number, product_name, description, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, actual_start_date, actual_end_date, department_id, station_id, supervisor_id, material_id, sap_order_reference, version, created_at, updated_at, deleted)
SELECT
    '10000001-0000-4000-a000-000000000006',
    'WO-2026-0147',
    'Engine Bay Support Frame',
    'Support frame for engine bay compartment',
    60,
    'pcs',
    'COMPLETED',
    'MEDIUM',
    NOW() - INTERVAL '20 days',
    NOW() - INTERVAL '8 days',
    NOW() - INTERVAL '14 days',
    NOW() - INTERVAL '7 days',
    (SELECT id FROM departments WHERE code = 'ASSY'),
    (SELECT id FROM stations WHERE code = 'ASSY-L1'),
    (SELECT id FROM workers WHERE employee_id = 'EMP003'),
    (SELECT id FROM materials WHERE code = 'STL-PL-10'),
    'SAP-4000147',
    0,
    NOW(),
    NOW(),
    false
WHERE NOT EXISTS (SELECT 1 FROM work_orders WHERE order_number = 'WO-2026-0147');

INSERT INTO work_orders (id, order_number, product_name, description, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, actual_start_date, department_id, station_id, supervisor_id, material_id, sap_order_reference, version, created_at, updated_at, deleted)
SELECT
    '10000001-0000-4000-a000-000000000007',
    'WO-2026-0148',
    'Handrail Base Plate',
    'Powder-coated base plate for passenger handrails',
    500,
    'pcs',
    'IN_PROGRESS',
    'HIGH',
    NOW() - INTERVAL '6 days',
    NOW() + INTERVAL '4 days',
    NOW() - INTERVAL '3 days',
    (SELECT id FROM departments WHERE code = 'PAINT'),
    (SELECT id FROM stations WHERE code = 'PAINT-B1'),
    (SELECT id FROM workers WHERE employee_id = 'EMP002'),
    (SELECT id FROM materials WHERE code = 'STL-PL-10'),
    'SAP-4000148',
    0,
    NOW(),
    NOW(),
    false
WHERE NOT EXISTS (SELECT 1 FROM work_orders WHERE order_number = 'WO-2026-0148');

INSERT INTO work_orders (id, order_number, product_name, description, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, department_id, station_id, supervisor_id, material_id, sap_order_reference, version, created_at, updated_at, deleted)
SELECT
    '10000001-0000-4000-a000-000000000008',
    'WO-2026-0149',
    'Battery Box Mount',
    'Precision-machined mount for battery enclosure',
    120,
    'pcs',
    'SCHEDULED',
    'CRITICAL',
    NOW() + INTERVAL '1 day',
    NOW() + INTERVAL '5 days',
    NULL,
    (SELECT id FROM departments WHERE code = 'MACH'),
    (SELECT id FROM stations WHERE code = 'MACH-CNC'),
    (SELECT id FROM workers WHERE employee_id = 'EMP002'),
    (SELECT id FROM materials WHERE code = 'ALM-SH-03'),
    'SAP-4000149',
    0,
    NOW(),
    NOW(),
    false
WHERE NOT EXISTS (SELECT 1 FROM work_orders WHERE order_number = 'WO-2026-0149');

INSERT INTO work_orders (id, order_number, product_name, description, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, department_id, station_id, supervisor_id, material_id, sap_order_reference, version, created_at, updated_at, deleted)
SELECT
    '10000001-0000-4000-a000-000000000009',
    'WO-2026-0150',
    'Front Frame Bracket',
    'Assembly bracket for front frame structure',
    200,
    'pcs',
    'PLANNED',
    'LOW',
    NOW() + INTERVAL '5 days',
    NOW() + INTERVAL '15 days',
    NULL,
    (SELECT id FROM departments WHERE code = 'ASSY'),
    (SELECT id FROM stations WHERE code = 'ASSY-L1'),
    (SELECT id FROM workers WHERE employee_id = 'EMP003'),
    (SELECT id FROM materials WHERE code = 'STL-PL-10'),
    'SAP-4000150',
    0,
    NOW(),
    NOW(),
    false
WHERE NOT EXISTS (SELECT 1 FROM work_orders WHERE order_number = 'WO-2026-0150');

-- ============================================================
-- 2. Operations for all work orders
-- ============================================================

-- WO-0142: Bus Body Metal Bracket (IN_PROGRESS)
INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, actual_duration_minutes, status, machine_id, worker_id, quantity, defect_quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000001-0000-4000-a000-000000000001', wo.id, 'CNC Milling', 1, 'MACHINING', 120, 115, 'COMPLETED',
    (SELECT id FROM machines WHERE code = 'MCH-CM1'), (SELECT id FROM workers WHERE employee_id = 'EMP001'), 320, 3, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, actual_duration_minutes, status, machine_id, worker_id, quantity, defect_quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000001-0000-4000-a000-000000000002', wo.id, 'Robotic Welding', 2, 'WELDING', 90, 85, 'COMPLETED',
    (SELECT id FROM machines WHERE code = 'WLD-RW1'), (SELECT id FROM workers WHERE employee_id = 'EMP002'), 320, 2, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, machine_id, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000001-0000-4000-a000-000000000003', wo.id, 'Surface Painting', 3, 'PAINTING', 60, 'IN_PROGRESS',
    (SELECT id FROM machines WHERE code = 'PNT-SG1'), (SELECT id FROM workers WHERE employee_id = 'EMP003'), 320, true, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000001-0000-4000-a000-000000000004', wo.id, 'Quality Inspection', 4, 'QUALITY_CHECK', 45, 'PENDING',
    (SELECT id FROM workers WHERE employee_id = 'EMP004'), 320, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';

-- WO-0143: Seat Frame Support (IN_PROGRESS)
INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, actual_duration_minutes, status, machine_id, worker_id, quantity, defect_quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000002-0000-4000-a000-000000000001', wo.id, 'Tack Welding', 1, 'WELDING', 60, 55, 'COMPLETED',
    (SELECT id FROM machines WHERE code = 'WLD-RW1'), (SELECT id FROM workers WHERE employee_id = 'EMP005'), 180, 1, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0143';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, machine_id, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000002-0000-4000-a000-000000000002', wo.id, 'Full Weld', 2, 'WELDING', 120, 'IN_PROGRESS',
    (SELECT id FROM machines WHERE code = 'WLD-RW2'), (SELECT id FROM workers WHERE employee_id = 'EMP006'), 180, true, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0143';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000002-0000-4000-a000-000000000003', wo.id, 'Grinding', 3, 'MACHINING', 45, 'PENDING',
    (SELECT id FROM workers WHERE employee_id = 'EMP005'), 180, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0143';

-- WO-0144: Door Mounting Plate (PLANNED)
INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, machine_id, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000003-0000-4000-a000-000000000001', wo.id, 'CNC Laser Cutting', 1, 'MACHINING', 90, 'PENDING',
    (SELECT id FROM machines WHERE code = 'MCH-CM1'), (SELECT id FROM workers WHERE employee_id = 'EMP009'), 240, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0144';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, machine_id, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000003-0000-4000-a000-000000000002', wo.id, 'Deburring & Finishing', 2, 'MACHINING', 60, 'PENDING',
    (SELECT id FROM machines WHERE code = 'MCH-CL1'), (SELECT id FROM workers WHERE employee_id = 'EMP009'), 240, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0144';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000003-0000-4000-a000-000000000003', wo.id, 'Dimensional Inspection', 3, 'QUALITY_CHECK', 45, 'PENDING',
    (SELECT id FROM workers WHERE employee_id = 'EMP004'), 240, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0144';

-- WO-0145: Chassis Reinforcement Plate (ON_HOLD)
INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, machine_id, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000004-0000-4000-a000-000000000001', wo.id, 'Water Jet Cutting', 1, 'MACHINING', 120, 'ON_HOLD',
    (SELECT id FROM machines WHERE code = 'MCH-CM1'), (SELECT id FROM workers WHERE employee_id = 'EMP009'), 80, true, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0145';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000004-0000-4000-a000-000000000002', wo.id, 'Heat Treatment', 2, 'OTHER', 180, 'PENDING',
    (SELECT id FROM workers WHERE employee_id = 'EMP015'), 80, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0145';

-- WO-0146: Side Panel Connector (IN_PROGRESS)
INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, actual_duration_minutes, status, machine_id, worker_id, quantity, defect_quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000005-0000-4000-a000-000000000001', wo.id, 'Spot Welding', 1, 'WELDING', 75, 70, 'COMPLETED',
    (SELECT id FROM machines WHERE code = 'WLD-RW1'), (SELECT id FROM workers WHERE employee_id = 'EMP012'), 400, 5, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0146';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, machine_id, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000005-0000-4000-a000-000000000002', wo.id, 'Full Arc Welding', 2, 'WELDING', 120, 'IN_PROGRESS',
    (SELECT id FROM machines WHERE code = 'WLD-RW2'), (SELECT id FROM workers WHERE employee_id = 'EMP018'), 400, true, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0146';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000005-0000-4000-a000-000000000003', wo.id, 'Weld Quality Inspection', 3, 'QUALITY_CHECK', 60, 'PENDING',
    (SELECT id FROM workers WHERE employee_id = 'EMP004'), 400, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0146';

-- WO-0147: Engine Bay Support Frame (COMPLETED)
INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, actual_duration_minutes, status, machine_id, worker_id, quantity, defect_quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000006-0000-4000-a000-000000000001', wo.id, 'Component Assembly', 1, 'ASSEMBLING', 90, 85, 'COMPLETED',
    (SELECT id FROM machines WHERE code = 'ASSY-AR1'), (SELECT id FROM workers WHERE employee_id = 'EMP013'), 60, 0, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0147';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, actual_duration_minutes, status, machine_id, worker_id, quantity, defect_quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000006-0000-4000-a000-000000000002', wo.id, 'Final Assembly', 2, 'ASSEMBLING', 120, 118, 'COMPLETED',
    (SELECT id FROM machines WHERE code = 'ASSY-AR2'), (SELECT id FROM workers WHERE employee_id = 'EMP013'), 60, 0, true, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0147';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, actual_duration_minutes, status, worker_id, quantity, defect_quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000006-0000-4000-a000-000000000003', wo.id, 'Quality Check', 3, 'QUALITY_CHECK', 60, 55, 'COMPLETED',
    (SELECT id FROM workers WHERE employee_id = 'EMP004'), 60, 0, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0147';

-- WO-0148: Handrail Base Plate (IN_PROGRESS)
INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, actual_duration_minutes, status, machine_id, worker_id, quantity, defect_quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000007-0000-4000-a000-000000000001', wo.id, 'Surface Preparation', 1, 'OTHER', 45, 42, 'COMPLETED',
    NULL, (SELECT id FROM workers WHERE employee_id = 'EMP016'), 500, 0, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0148';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, machine_id, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000007-0000-4000-a000-000000000002', wo.id, 'Powder Coating', 2, 'PAINTING', 150, 'IN_PROGRESS',
    (SELECT id FROM machines WHERE code = 'PNT-SG1'), (SELECT id FROM workers WHERE employee_id = 'EMP011'), 500, true, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0148';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000007-0000-4000-a000-000000000003', wo.id, 'Oven Curing', 3, 'OTHER', 120, 'PENDING',
    (SELECT id FROM workers WHERE employee_id = 'EMP016'), 500, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0148';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000007-0000-4000-a000-000000000004', wo.id, 'Paint Inspection', 4, 'QUALITY_CHECK', 40, 'PENDING',
    (SELECT id FROM workers WHERE employee_id = 'EMP004'), 500, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0148';

-- WO-0149: Battery Box Mount (SCHEDULED)
INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, machine_id, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000008-0000-4000-a000-000000000001', wo.id, 'CNC Precision Milling', 1, 'MACHINING', 100, 'PENDING',
    (SELECT id FROM machines WHERE code = 'MCH-CM2'), (SELECT id FROM workers WHERE employee_id = 'EMP015'), 120, true, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0149';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, machine_id, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000008-0000-4000-a000-000000000002', wo.id, 'Thread Tapping', 2, 'MACHINING', 50, 'PENDING',
    (SELECT id FROM machines WHERE code = 'MCH-CL1'), (SELECT id FROM workers WHERE employee_id = 'EMP015'), 120, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0149';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000008-0000-4000-a000-000000000003', wo.id, 'Continuity Test', 3, 'QUALITY_CHECK', 30, 'PENDING',
    (SELECT id FROM workers WHERE employee_id = 'EMP004'), 120, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0149';

-- WO-0150: Front Frame Bracket (PLANNED)
INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, machine_id, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000009-0000-4000-a000-000000000001', wo.id, 'Sub-Assembly', 1, 'ASSEMBLING', 80, 'PENDING',
    (SELECT id FROM machines WHERE code = 'ASSY-AR1'), (SELECT id FROM workers WHERE employee_id = 'EMP014'), 200, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0150';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, machine_id, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000009-0000-4000-a000-000000000002', wo.id, 'Final Assembly & Torque', 2, 'ASSEMBLING', 60, 'PENDING',
    (SELECT id FROM machines WHERE code = 'ASSY-AR2'), (SELECT id FROM workers WHERE employee_id = 'EMP014'), 200, true, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0150';

INSERT INTO operations (id, work_order_id, name, sequence_number, operation_type, planned_duration_minutes, status, worker_id, quantity, is_bottleneck, created_at, updated_at, deleted)
SELECT '20000009-0000-4000-a000-000000000003', wo.id, 'Functional Testing', 3, 'QUALITY_CHECK', 40, 'PENDING',
    (SELECT id FROM workers WHERE employee_id = 'EMP004'), 200, false, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0150';

-- Link operations to work_orders junction table
INSERT INTO work_order_operations (work_order_id, operation_id)
SELECT wo.id, op.id
FROM operations op
JOIN work_orders wo ON op.work_order_id = wo.id
WHERE NOT EXISTS (
    SELECT 1 FROM work_order_operations wwo WHERE wwo.work_order_id = wo.id AND wwo.operation_id = op.id
);

-- ============================================================
-- 3. Work Order History (status change audit trail)
-- ============================================================

INSERT INTO work_order_history (id, work_order_id, action, previous_status, new_status, changed_by, created_at, updated_at, deleted)
SELECT '30000001-0000-4000-a000-000000000001', wo.id, 'STATUS_CHANGE', 'DRAFT', 'PLANNED', 'EMP002', NOW() - INTERVAL '10 days', NOW(), false FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';
INSERT INTO work_order_history (id, work_order_id, action, previous_status, new_status, changed_by, created_at, updated_at, deleted)
SELECT '30000001-0000-4000-a000-000000000002', wo.id, 'STATUS_CHANGE', 'PLANNED', 'SCHEDULED', 'EMP002', NOW() - INTERVAL '8 days', NOW(), false FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';
INSERT INTO work_order_history (id, work_order_id, action, previous_status, new_status, changed_by, created_at, updated_at, deleted)
SELECT '30000001-0000-4000-a000-000000000003', wo.id, 'STATUS_CHANGE', 'SCHEDULED', 'IN_PROGRESS', 'EMP003', NOW() - INTERVAL '5 days', NOW(), false FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';

INSERT INTO work_order_history (id, work_order_id, action, previous_status, new_status, changed_by, created_at, updated_at, deleted)
SELECT '30000002-0000-4000-a000-000000000001', wo.id, 'STATUS_CHANGE', 'DRAFT', 'PLANNED', 'EMP002', NOW() - INTERVAL '12 days', NOW(), false FROM work_orders wo WHERE wo.order_number = 'WO-2026-0143';
INSERT INTO work_order_history (id, work_order_id, action, previous_status, new_status, changed_by, created_at, updated_at, deleted)
SELECT '30000002-0000-4000-a000-000000000002', wo.id, 'STATUS_CHANGE', 'PLANNED', 'IN_PROGRESS', 'EMP008', NOW() - INTERVAL '4 days', NOW(), false FROM work_orders wo WHERE wo.order_number = 'WO-2026-0143';

INSERT INTO work_order_history (id, work_order_id, action, previous_status, new_status, changed_by, created_at, updated_at, deleted)
SELECT '30000004-0000-4000-a000-000000000001', wo.id, 'STATUS_CHANGE', 'DRAFT', 'PLANNED', 'EMP002', NOW() - INTERVAL '15 days', NOW(), false FROM work_orders wo WHERE wo.order_number = 'WO-2026-0145';
INSERT INTO work_order_history (id, work_order_id, action, previous_status, new_status, changed_by, created_at, updated_at, deleted)
SELECT '30000004-0000-4000-a000-000000000002', wo.id, 'STATUS_CHANGE', 'PLANNED', 'SCHEDULED', 'EMP002', NOW() - INTERVAL '9 days', NOW(), false FROM work_orders wo WHERE wo.order_number = 'WO-2026-0145';
INSERT INTO work_order_history (id, work_order_id, action, previous_status, new_status, changed_by, created_at, updated_at, deleted)
SELECT '30000004-0000-4000-a000-000000000003', wo.id, 'STATUS_CHANGE', 'SCHEDULED', 'ON_HOLD', 'EMP002', NOW() - INTERVAL '3 days', NOW(), false FROM work_orders wo WHERE wo.order_number = 'WO-2026-0145';

INSERT INTO work_order_history (id, work_order_id, action, previous_status, new_status, changed_by, created_at, updated_at, deleted)
SELECT '30000006-0000-4000-a000-000000000001', wo.id, 'STATUS_CHANGE', 'DRAFT', 'PLANNED', 'EMP002', NOW() - INTERVAL '20 days', NOW(), false FROM work_orders wo WHERE wo.order_number = 'WO-2026-0147';
INSERT INTO work_order_history (id, work_order_id, action, previous_status, new_status, changed_by, created_at, updated_at, deleted)
SELECT '30000006-0000-4000-a000-000000000002', wo.id, 'STATUS_CHANGE', 'PLANNED', 'IN_PROGRESS', 'EMP003', NOW() - INTERVAL '14 days', NOW(), false FROM work_orders wo WHERE wo.order_number = 'WO-2026-0147';
INSERT INTO work_order_history (id, work_order_id, action, previous_status, new_status, changed_by, created_at, updated_at, deleted)
SELECT '30000006-0000-4000-a000-000000000003', wo.id, 'STATUS_CHANGE', 'IN_PROGRESS', 'COMPLETED', 'EMP004', NOW() - INTERVAL '7 days', NOW(), false FROM work_orders wo WHERE wo.order_number = 'WO-2026-0147';

-- ============================================================
-- 4. Operation Executions (for completed/active operations)
-- ============================================================

-- WO-0142 op 1 (CNC Milling - COMPLETED)
INSERT INTO operation_executions (id, operation_id, worker_id, machine_id, start_time, end_time, quantity_produced, quantity_scrapped, status, created_at, updated_at, deleted)
SELECT '40000001-0000-4000-a000-000000000001', op.id,
    (SELECT id FROM workers WHERE employee_id = 'EMP001'), op.machine_id,
    NOW() - INTERVAL '4 days', NOW() - INTERVAL '3 days', 200, 3, 'COMPLETED', NOW(), NOW(), false
FROM operations op WHERE op.id = '20000001-0000-4000-a000-000000000001';

-- WO-0142 op 2 (Robotic Welding - COMPLETED)
INSERT INTO operation_executions (id, operation_id, worker_id, machine_id, start_time, end_time, quantity_produced, quantity_scrapped, status, created_at, updated_at, deleted)
SELECT '40000001-0000-4000-a000-000000000002', op.id,
    (SELECT id FROM workers WHERE employee_id = 'EMP002'), op.machine_id,
    NOW() - INTERVAL '3 days', NOW() - INTERVAL '1 days', 150, 2, 'COMPLETED', NOW(), NOW(), false
FROM operations op WHERE op.id = '20000001-0000-4000-a000-000000000002';

-- WO-0142 op 3 (Surface Painting - STARTED)
INSERT INTO operation_executions (id, operation_id, worker_id, machine_id, start_time, quantity_produced, quantity_scrapped, status, created_at, updated_at, deleted)
SELECT '40000001-0000-4000-a000-000000000003', op.id,
    (SELECT id FROM workers WHERE employee_id = 'EMP003'), op.machine_id,
    NOW() - INTERVAL '1 days', 80, 1, 'STARTED', NOW(), NOW(), false
FROM operations op WHERE op.id = '20000001-0000-4000-a000-000000000003';

-- WO-0143 op 1 (Tack Welding - COMPLETED)
INSERT INTO operation_executions (id, operation_id, worker_id, machine_id, start_time, end_time, quantity_produced, quantity_scrapped, status, created_at, updated_at, deleted)
SELECT '40000002-0000-4000-a000-000000000001', op.id,
    (SELECT id FROM workers WHERE employee_id = 'EMP005'), op.machine_id,
    NOW() - INTERVAL '3 days', NOW() - INTERVAL '2 days', 120, 1, 'COMPLETED', NOW(), NOW(), false
FROM operations op WHERE op.id = '20000002-0000-4000-a000-000000000001';

-- WO-0143 op 2 (Full Weld - STARTED)
INSERT INTO operation_executions (id, operation_id, worker_id, machine_id, start_time, quantity_produced, quantity_scrapped, status, created_at, updated_at, deleted)
SELECT '40000002-0000-4000-a000-000000000002', op.id,
    (SELECT id FROM workers WHERE employee_id = 'EMP006'), op.machine_id,
    NOW() - INTERVAL '2 days', 60, 0, 'STARTED', NOW(), NOW(), false
FROM operations op WHERE op.id = '20000002-0000-4000-a000-000000000002';

-- WO-0146 op 1 (Spot Welding - COMPLETED)
INSERT INTO operation_executions (id, operation_id, worker_id, machine_id, start_time, end_time, quantity_produced, quantity_scrapped, status, created_at, updated_at, deleted)
SELECT '40000005-0000-4000-a000-000000000001', op.id,
    (SELECT id FROM workers WHERE employee_id = 'EMP012'), op.machine_id,
    NOW() - INTERVAL '4 days', NOW() - INTERVAL '2 days', 200, 5, 'COMPLETED', NOW(), NOW(), false
FROM operations op WHERE op.id = '20000005-0000-4000-a000-000000000001';

-- WO-0146 op 2 (Full Arc Welding - STARTED)
INSERT INTO operation_executions (id, operation_id, worker_id, machine_id, start_time, quantity_produced, quantity_scrapped, status, created_at, updated_at, deleted)
SELECT '40000005-0000-4000-a000-000000000002', op.id,
    (SELECT id FROM workers WHERE employee_id = 'EMP018'), op.machine_id,
    NOW() - INTERVAL '2 days', 100, 0, 'STARTED', NOW(), NOW(), false
FROM operations op WHERE op.id = '20000005-0000-4000-a000-000000000002';

-- ============================================================
-- 5. Quality Inspections & Defects
-- ============================================================

-- WO-0147 inspection (COMPLETED)
INSERT INTO quality_inspections (id, work_order_id, operation_id, inspector_id, inspection_date, result, total_inspected, total_accepted, total_rejected, notes, created_at, updated_at, deleted)
SELECT '50000001-0000-4000-a000-000000000001', wo.id, '20000006-0000-4000-a000-000000000003',
    (SELECT id FROM workers WHERE employee_id = 'EMP004'), NOW() - INTERVAL '7 days', 'PASS', 60, 58, 2,
    'All units meet quality standards. 2 minor cosmetic rejects.', NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0147';

INSERT INTO defects (id, quality_inspection_id, defect_type, severity, quantity, description, corrective_action, created_at, updated_at, deleted)
VALUES ('60000001-0000-4000-a000-000000000001', '50000001-0000-4000-a000-000000000001', 'Cosmetic', 'LOW', 2, 'Minor surface scratches on connector flange', 'Re-polish and re-inspect', NOW(), NOW(), false);

-- WO-0142 op 1 inspection
INSERT INTO quality_inspections (id, work_order_id, operation_id, inspector_id, inspection_date, result, total_inspected, total_accepted, total_rejected, notes, created_at, updated_at, deleted)
SELECT '50000001-0000-4000-a000-000000000002', wo.id, '20000001-0000-4000-a000-000000000001',
    (SELECT id FROM workers WHERE employee_id = 'EMP004'), NOW() - INTERVAL '2 days', 'PASS', 200, 197, 3,
    'First operation quality check passed. Minor dimensional variance.', NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';

INSERT INTO defects (id, quality_inspection_id, defect_type, severity, quantity, description, corrective_action, created_at, updated_at, deleted)
VALUES ('60000001-0000-4000-a000-000000000002', '50000001-0000-4000-a000-000000000002', 'Dimensional', 'MEDIUM', 3, 'Bracket width variance of 0.3mm outside tolerance', 'Adjust CNC tool offset', NOW(), NOW(), false);

-- ============================================================
-- 6. Production Plans
-- ============================================================

INSERT INTO production_plans (id, work_order_id, planned_date, planned_quantity, shift_id, station_id, created_at, updated_at, deleted)
SELECT '70000001-0000-4000-a000-000000000001', wo.id, CURRENT_DATE - 3, 100, (SELECT id FROM shifts WHERE name = 'Morning'), (SELECT id FROM stations WHERE code = 'ASSY-L1'), NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';
INSERT INTO production_plans (id, work_order_id, planned_date, planned_quantity, shift_id, station_id, created_at, updated_at, deleted)
SELECT '70000001-0000-4000-a000-000000000002', wo.id, CURRENT_DATE - 2, 100, (SELECT id FROM shifts WHERE name = 'Morning'), (SELECT id FROM stations WHERE code = 'ASSY-L1'), NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';
INSERT INTO production_plans (id, work_order_id, planned_date, planned_quantity, shift_id, station_id, created_at, updated_at, deleted)
SELECT '70000001-0000-4000-a000-000000000003', wo.id, CURRENT_DATE - 1, 120, (SELECT id FROM shifts WHERE name = 'Morning'), (SELECT id FROM stations WHERE code = 'ASSY-L1'), NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';

INSERT INTO production_plans (id, work_order_id, planned_date, planned_quantity, shift_id, station_id, created_at, updated_at, deleted)
SELECT '70000002-0000-4000-a000-000000000001', wo.id, CURRENT_DATE - 3, 60, (SELECT id FROM shifts WHERE name = 'Morning'), (SELECT id FROM stations WHERE code = 'WELD-B1'), NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0143';
INSERT INTO production_plans (id, work_order_id, planned_date, planned_quantity, shift_id, station_id, created_at, updated_at, deleted)
SELECT '70000002-0000-4000-a000-000000000002', wo.id, CURRENT_DATE - 2, 60, (SELECT id FROM shifts WHERE name = 'Morning'), (SELECT id FROM stations WHERE code = 'WELD-B1'), NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0143';

-- ============================================================
-- 7. Actual Production Records
-- ============================================================

INSERT INTO actual_production (id, work_order_id, operation_id, produced_date, shift_id, quantity_produced, quantity_scrapped, quantity_good, worker_id, machine_id, cycle_time_minutes, created_at, updated_at, deleted)
SELECT '80000001-0000-4000-a000-000000000001', wo.id, '20000001-0000-4000-a000-000000000001',
    CURRENT_DATE - 3, (SELECT id FROM shifts WHERE name = 'Morning'), 100, 1, 99,
    (SELECT id FROM workers WHERE employee_id = 'EMP001'), (SELECT id FROM machines WHERE code = 'MCH-CM1'), 2.5, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';
INSERT INTO actual_production (id, work_order_id, operation_id, produced_date, shift_id, quantity_produced, quantity_scrapped, quantity_good, worker_id, machine_id, cycle_time_minutes, created_at, updated_at, deleted)
SELECT '80000001-0000-4000-a000-000000000002', wo.id, '20000001-0000-4000-a000-000000000001',
    CURRENT_DATE - 2, (SELECT id FROM shifts WHERE name = 'Morning'), 100, 2, 98,
    (SELECT id FROM workers WHERE employee_id = 'EMP001'), (SELECT id FROM machines WHERE code = 'MCH-CM1'), 2.5, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';
INSERT INTO actual_production (id, work_order_id, operation_id, produced_date, shift_id, quantity_produced, quantity_scrapped, quantity_good, worker_id, machine_id, cycle_time_minutes, created_at, updated_at, deleted)
SELECT '80000001-0000-4000-a000-000000000003', wo.id, '20000001-0000-4000-a000-000000000002',
    CURRENT_DATE - 1, (SELECT id FROM shifts WHERE name = 'Morning'), 80, 1, 79,
    (SELECT id FROM workers WHERE employee_id = 'EMP002'), (SELECT id FROM machines WHERE code = 'ASSY-AR1'), 3.0, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';

INSERT INTO actual_production (id, work_order_id, operation_id, produced_date, shift_id, quantity_produced, quantity_scrapped, quantity_good, worker_id, machine_id, cycle_time_minutes, created_at, updated_at, deleted)
SELECT '80000002-0000-4000-a000-000000000001', wo.id, '20000002-0000-4000-a000-000000000001',
    CURRENT_DATE - 3, (SELECT id FROM shifts WHERE name = 'Morning'), 60, 0, 60,
    (SELECT id FROM workers WHERE employee_id = 'EMP005'), (SELECT id FROM machines WHERE code = 'WLD-RW1'), 4.0, NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0143';

-- ============================================================
-- 8. Worker Assignments
-- ============================================================

INSERT INTO worker_assignments (id, worker_id, work_order_id, operation_id, status, assigned_at, started_at, completed_at, created_at, updated_at, deleted)
SELECT '90000001-0000-4000-a000-000000000001', (SELECT id FROM workers WHERE employee_id = 'EMP001'), wo.id, '20000001-0000-4000-a000-000000000001',
    'COMPLETED', NOW() - INTERVAL '5 days', NOW() - INTERVAL '4 days', NOW() - INTERVAL '3 days', NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';
INSERT INTO worker_assignments (id, worker_id, work_order_id, operation_id, status, assigned_at, started_at, completed_at, created_at, updated_at, deleted)
SELECT '90000001-0000-4000-a000-000000000002', (SELECT id FROM workers WHERE employee_id = 'EMP002'), wo.id, '20000001-0000-4000-a000-000000000002',
    'COMPLETED', NOW() - INTERVAL '4 days', NOW() - INTERVAL '3 days', NOW() - INTERVAL '1 days', NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';
INSERT INTO worker_assignments (id, worker_id, work_order_id, operation_id, status, assigned_at, started_at, created_at, updated_at, deleted)
SELECT '90000001-0000-4000-a000-000000000003', (SELECT id FROM workers WHERE employee_id = 'EMP003'), wo.id, '20000001-0000-4000-a000-000000000003',
    'IN_PROGRESS', NOW() - INTERVAL '2 days', NOW() - INTERVAL '1 days', NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0142';

INSERT INTO worker_assignments (id, worker_id, work_order_id, operation_id, status, assigned_at, started_at, completed_at, created_at, updated_at, deleted)
SELECT '90000002-0000-4000-a000-000000000001', (SELECT id FROM workers WHERE employee_id = 'EMP005'), wo.id, '20000002-0000-4000-a000-000000000001',
    'COMPLETED', NOW() - INTERVAL '4 days', NOW() - INTERVAL '3 days', NOW() - INTERVAL '2 days', NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0143';
INSERT INTO worker_assignments (id, worker_id, work_order_id, operation_id, status, assigned_at, started_at, created_at, updated_at, deleted)
SELECT '90000002-0000-4000-a000-000000000002', (SELECT id FROM workers WHERE employee_id = 'EMP006'), wo.id, '20000002-0000-4000-a000-000000000002',
    'IN_PROGRESS', NOW() - INTERVAL '3 days', NOW() - INTERVAL '2 days', NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0143';

INSERT INTO worker_assignments (id, worker_id, work_order_id, operation_id, status, assigned_at, started_at, created_at, updated_at, deleted)
SELECT '90000004-0000-4000-a000-000000000001', (SELECT id FROM workers WHERE employee_id = 'EMP012'), wo.id, '20000005-0000-4000-a000-000000000001',
    'COMPLETED', NOW() - INTERVAL '5 days', NOW() - INTERVAL '4 days', NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0146';
INSERT INTO worker_assignments (id, worker_id, work_order_id, operation_id, status, assigned_at, started_at, created_at, updated_at, deleted)
SELECT '90000004-0000-4000-a000-000000000002', (SELECT id FROM workers WHERE employee_id = 'EMP018'), wo.id, '20000005-0000-4000-a000-000000000002',
    'IN_PROGRESS', NOW() - INTERVAL '2 days', NOW() - INTERVAL '1 days', NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0146';

INSERT INTO worker_assignments (id, worker_id, work_order_id, operation_id, status, assigned_at, started_at, created_at, updated_at, deleted)
SELECT '90000007-0000-4000-a000-000000000001', (SELECT id FROM workers WHERE employee_id = 'EMP011'), wo.id, '20000007-0000-4000-a000-000000000002',
    'IN_PROGRESS', NOW() - INTERVAL '2 days', NOW() - INTERVAL '1 days', NOW(), NOW(), false
FROM work_orders wo WHERE wo.order_number = 'WO-2026-0148';

-- ============================================================
-- 9. Issues
-- ============================================================

INSERT INTO issues (id, work_order_id, worker_id, type, priority, status, title, description, resolution, resolved_by, created_at, updated_at, deleted)
VALUES
('A0000001-0000-4000-a000-000000000001', (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0142'), (SELECT id FROM workers WHERE employee_id = 'EMP001'), 'EQUIPMENT', 'HIGH', 'RESOLVED', 'CNC Mill 1 - Spindle Vibration', 'Increased vibration on spindle during high-speed operation', 'Bearings replaced during scheduled maintenance', (SELECT id FROM workers WHERE employee_id = 'EMP011'), NOW() - INTERVAL '6 days', NOW() - INTERVAL '5 days', false),
('A0000001-0000-4000-a000-000000000002', (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0143'), (SELECT id FROM workers WHERE employee_id = 'EMP005'), 'MATERIAL', 'MEDIUM', 'RESOLVED', 'Welding Rod Supply Low', 'Current stock at 20% capacity', 'Restocked from secondary supplier', (SELECT id FROM workers WHERE employee_id = 'EMP002'), NOW() - INTERVAL '5 days', NOW() - INTERVAL '4 days', false),
('A0000001-0000-4000-a000-000000000003', NULL, (SELECT id FROM workers WHERE employee_id = 'EMP015'), 'SAFETY', 'CRITICAL', 'OPEN', 'Missing Safety Guard on Press Machine', 'Press Machine 1 operating without lower safety guard. Machine halted.', NULL, NULL, NOW() - INTERVAL '1 days', NOW(), false),
('A0000001-0000-4000-a000-000000000004', NULL, (SELECT id FROM workers WHERE employee_id = 'EMP012'), 'PROCESS', 'LOW', 'IN_PROGRESS', 'Inefficient Part Transfer Between Stations', 'Manual transfer adds 15min per batch', NULL, NULL, NOW() - INTERVAL '3 days', NOW(), false);

-- ============================================================
-- 10. Quality Issues
-- ============================================================

INSERT INTO quality_issues (id, work_order_id, operation_id, reporter_id, defect_type, severity, quantity_affected, status, description, corrective_action, created_at, updated_at, deleted)
VALUES
('B0000001-0000-4000-a000-000000000001', (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0142'), '20000001-0000-4000-a000-000000000001', (SELECT id FROM workers WHERE employee_id = 'EMP004'), 'Dimensional', 'MEDIUM', 3, 'RESOLVED', 'Bracket width out of tolerance on 3 units', 'CNC tool offset recalibrated', NOW() - INTERVAL '2 days', NOW() - INTERVAL '1 days', false),
('B0000001-0000-4000-a000-000000000002', (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0148'), NULL, (SELECT id FROM workers WHERE employee_id = 'EMP004'), 'Surface Finish', 'LOW', 5, 'OPEN', 'Minor paint adhesion issues on handrail base plates', NULL, NOW(), NOW(), false);

-- ============================================================
-- 11. Attendance (past 5 days for key workers)
-- ============================================================

-- EMP001
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000001-0000-4000-a000-000000000001', (SELECT id FROM workers WHERE employee_id = 'EMP001'), (SELECT id FROM shifts WHERE name = 'Morning'), CURRENT_DATE - 4, 'PRESENT', '06:02', '14:05', NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP001') AND date = CURRENT_DATE - 4);
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000001-0000-4000-a000-000000000002', (SELECT id FROM workers WHERE employee_id = 'EMP001'), (SELECT id FROM shifts WHERE name = 'Morning'), CURRENT_DATE - 3, 'LATE', '06:25', '14:10', 'Traffic jam', NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP001') AND date = CURRENT_DATE - 3);
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000001-0000-4000-a000-000000000003', (SELECT id FROM workers WHERE employee_id = 'EMP001'), (SELECT id FROM shifts WHERE name = 'Morning'), CURRENT_DATE - 2, 'PRESENT', '05:58', '14:02', NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP001') AND date = CURRENT_DATE - 2);
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000001-0000-4000-a000-000000000004', (SELECT id FROM workers WHERE employee_id = 'EMP001'), (SELECT id FROM shifts WHERE name = 'Morning'), CURRENT_DATE - 1, 'PRESENT', '06:00', '14:08', NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP001') AND date = CURRENT_DATE - 1);
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000001-0000-4000-a000-000000000005', (SELECT id FROM workers WHERE employee_id = 'EMP001'), (SELECT id FROM shifts WHERE name = 'Morning'), CURRENT_DATE, 'PRESENT', '06:03', NULL, NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP001') AND date = CURRENT_DATE);

-- EMP002
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000002-0000-4000-a000-000000000001', (SELECT id FROM workers WHERE employee_id = 'EMP002'), (SELECT id FROM shifts WHERE name = 'Morning'), CURRENT_DATE - 4, 'PRESENT', '05:55', '14:15', NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP002') AND date = CURRENT_DATE - 4);
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000002-0000-4000-a000-000000000002', (SELECT id FROM workers WHERE employee_id = 'EMP002'), (SELECT id FROM shifts WHERE name = 'Morning'), CURRENT_DATE - 3, 'PRESENT', '05:50', '14:20', NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP002') AND date = CURRENT_DATE - 3);
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000002-0000-4000-a000-000000000003', (SELECT id FROM workers WHERE employee_id = 'EMP002'), (SELECT id FROM shifts WHERE name = 'Morning'), CURRENT_DATE - 2, 'PRESENT', '05:58', '14:05', NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP002') AND date = CURRENT_DATE - 2);
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000002-0000-4000-a000-000000000004', (SELECT id FROM workers WHERE employee_id = 'EMP002'), (SELECT id FROM shifts WHERE name = 'Morning'), CURRENT_DATE - 1, 'ABSENT', NULL, NULL, 'Sick leave', NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP002') AND date = CURRENT_DATE - 1);
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000002-0000-4000-a000-000000000005', (SELECT id FROM workers WHERE employee_id = 'EMP002'), (SELECT id FROM shifts WHERE name = 'Morning'), CURRENT_DATE, 'PRESENT', '05:52', NULL, NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP002') AND date = CURRENT_DATE);

-- EMP005
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000005-0000-4000-a000-000000000001', (SELECT id FROM workers WHERE employee_id = 'EMP005'), (SELECT id FROM shifts WHERE name = 'Afternoon'), CURRENT_DATE - 4, 'PRESENT', '14:05', '22:12', NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP005') AND date = CURRENT_DATE - 4);
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000005-0000-4000-a000-000000000002', (SELECT id FROM workers WHERE employee_id = 'EMP005'), (SELECT id FROM shifts WHERE name = 'Afternoon'), CURRENT_DATE - 3, 'PRESENT', '14:00', '22:08', NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP005') AND date = CURRENT_DATE - 3);
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000005-0000-4000-a000-000000000003', (SELECT id FROM workers WHERE employee_id = 'EMP005'), (SELECT id FROM shifts WHERE name = 'Afternoon'), CURRENT_DATE - 2, 'PRESENT', '14:02', '22:05', NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP005') AND date = CURRENT_DATE - 2);
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000005-0000-4000-a000-000000000004', (SELECT id FROM workers WHERE employee_id = 'EMP005'), (SELECT id FROM shifts WHERE name = 'Afternoon'), CURRENT_DATE - 1, 'PRESENT', '14:00', '22:10', NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP005') AND date = CURRENT_DATE - 1);
INSERT INTO attendance (id, worker_id, shift_id, date, status, clock_in, clock_out, notes, created_at, updated_at, deleted)
SELECT 'C0000005-0000-4000-a000-000000000005', (SELECT id FROM workers WHERE employee_id = 'EMP005'), (SELECT id FROM shifts WHERE name = 'Afternoon'), CURRENT_DATE, 'PRESENT', '13:58', NULL, NULL, NOW(), NOW(), false
WHERE NOT EXISTS (SELECT 1 FROM attendance WHERE worker_id = (SELECT id FROM workers WHERE employee_id = 'EMP005') AND date = CURRENT_DATE);

-- ============================================================
-- 12. Downtimes
-- ============================================================

INSERT INTO downtimes (id, machine_id, start_time, end_time, reason, severity, duration_minutes, description, created_at, updated_at, deleted)
VALUES
('D0000001-0000-4000-a000-000000000001', (SELECT id FROM machines WHERE code = 'MCH-CM1'), NOW() - INTERVAL '6 days' - INTERVAL '2 hours', NOW() - INTERVAL '6 days' - INTERVAL '30 minutes', 'MECHANICAL', 'MEDIUM', 90, 'Spindle bearing replacement', NOW(), NOW(), false),
('D0000001-0000-4000-a000-000000000002', (SELECT id FROM machines WHERE code = 'MCH-PR1'), NOW() - INTERVAL '1 days', NULL, 'SAFETY', 'CRITICAL', NULL, 'Safety guard missing - machine locked out', NOW(), NOW(), false),
('D0000001-0000-4000-a000-000000000003', (SELECT id FROM machines WHERE code = 'WLD-RW2'), NOW() - INTERVAL '3 days' - INTERVAL '90 minutes', NOW() - INTERVAL '3 days' - INTERVAL '30 minutes', 'ELECTRICAL', 'LOW', 60, 'Wire feed motor overheating', NOW(), NOW(), false);

-- ============================================================
-- 13. Comments on Work Orders
-- ============================================================

INSERT INTO comments (id, work_order_id, author_id, author_name, content, created_at, updated_at, deleted)
VALUES
('E0000001-0000-4000-a000-000000000001', (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0142'), (SELECT id FROM workers WHERE employee_id = 'EMP003'), 'Mohamed Ali', 'WO started on schedule. Team briefed on quality requirements.', NOW() - INTERVAL '5 days', NOW(), false),
('E0000001-0000-4000-a000-000000000002', (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0142'), (SELECT id FROM workers WHERE employee_id = 'EMP004'), 'Fatima Omar', 'Passed quality check on op 1. Minor variance on 3 units - adjusted CNC offset.', NOW() - INTERVAL '2 days', NOW(), false),
('E0000001-0000-4000-a000-000000000003', (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0148'), (SELECT id FROM workers WHERE employee_id = 'EMP011'), 'Youssef Ramadan', 'Painting running smoothly. Estimated completion on schedule.', NOW() - INTERVAL '1 days', NOW(), false),
('E0000001-0000-4000-a000-000000000004', (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0145'), (SELECT id FROM workers WHERE employee_id = 'EMP002'), 'Sara Khaled', 'Waiting on raw material delivery. ETA 2 days. Customer notified.', NOW() - INTERVAL '3 days', NOW(), false);

-- ============================================================
-- 14. Audit Logs
-- ============================================================

INSERT INTO audit_logs (id, entity_name, entity_id, action, new_values, performed_by, performed_at, created_at, updated_at, deleted)
VALUES
('F0000001-0000-4000-a000-000000000001', 'WorkOrder', (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0142'), 'CREATE', jsonb_build_object('order_number', 'WO-2026-0142', 'status', 'DRAFT'), 'EMP002', NOW() - INTERVAL '10 days', NOW(), NOW(), false),
('F0000001-0000-4000-a000-000000000002', 'WorkOrder', (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0142'), 'UPDATE', jsonb_build_object('status', 'IN_PROGRESS'), 'EMP003', NOW() - INTERVAL '5 days', NOW(), NOW(), false),
('F0000001-0000-4000-a000-000000000003', 'WorkOrder', (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0145'), 'UPDATE', jsonb_build_object('status', 'ON_HOLD'), 'EMP002', NOW() - INTERVAL '3 days', NOW(), NOW(), false),
('F0000001-0000-4000-a000-000000000004', 'WorkOrder', (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0147'), 'UPDATE', jsonb_build_object('status', 'COMPLETED'), 'EMP004', NOW() - INTERVAL '7 days', NOW(), NOW(), false);

-- ============================================================
-- 15. Inventory Records
-- ============================================================

INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000001', id, 'Warehouse A - Bay 1', 150, 40, 110, NOW(), NOW(), false FROM materials WHERE code = 'STL-PL-10';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000002', id, 'Warehouse A - Bay 2', 200, 30, 170, NOW(), NOW(), false FROM materials WHERE code = 'ALM-SH-03';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000003', id, 'Warehouse B - Bay 1', 500, 100, 400, NOW(), NOW(), false FROM materials WHERE code = 'CPR-WR-25';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000004', id, 'Warehouse B - Bay 2', 80, 20, 60, NOW(), NOW(), false FROM materials WHERE code = 'STN-RD-20';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000005', id, 'Warehouse C - Paint Storage', 30, 10, 20, NOW(), NOW(), false FROM materials WHERE code = 'PNT-RED';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000006', id, 'Warehouse C - Paint Storage', 28, 5, 23, NOW(), NOW(), false FROM materials WHERE code = 'PNT-BLU';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000007', id, 'Warehouse A - Small Parts', 5000, 800, 4200, NOW(), NOW(), false FROM materials WHERE code = 'BLT-M12';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000008', id, 'Warehouse A - Small Parts', 6000, 800, 5200, NOW(), NOW(), false FROM materials WHERE code = 'NUT-M12';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000009', id, 'Warehouse B - Welding', 200, 50, 150, NOW(), NOW(), false FROM materials WHERE code = 'WLD-RD-32';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000010', id, 'Warehouse C - Sealing', 100, 15, 85, NOW(), NOW(), false FROM materials WHERE code = 'RBR-GSK';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000011', id, 'Warehouse D - Fluids', 50, 5, 45, NOW(), NOW(), false FROM materials WHERE code = 'HYD-OIL';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000012', id, 'Warehouse E - Electronics', 300, 60, 240, NOW(), NOW(), false FROM materials WHERE code = 'ELC-SNR';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000013', id, 'Warehouse B - Piping', 150, 25, 125, NOW(), NOW(), false FROM materials WHERE code = 'PVC-PP-50';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000014', id, 'Warehouse A - Fittings', 400, 50, 350, NOW(), NOW(), false FROM materials WHERE code = 'BRS-FIT';
INSERT INTO inventory (id, material_id, warehouse_location, quantity, reserved_quantity, available_quantity, created_at, updated_at, deleted)
SELECT 'G0000001-0000-4000-a000-000000000015', id, 'Warehouse C - Labels', 2000, 200, 1800, NOW(), NOW(), false FROM materials WHERE code = 'SFT-LBL';
