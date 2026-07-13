-- Seed Work Orders with Operations
-- References existing departments, stations, machines, workers, materials from V1-V3

-- WO-1: IN_PROGRESS, HIGH priority
WITH dept AS (SELECT id, code FROM departments),
     stn AS (SELECT id, code FROM stations),
     wrk AS (SELECT id, employee_id FROM workers),
     mat AS (SELECT id, code FROM materials),
     mach AS (SELECT id, code FROM machines)
INSERT INTO work_orders (order_number, description, product_name, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, actual_start_date, department_id, station_id, supervisor_id, material_id, required_material_quantity, allocated_material_quantity, sap_order_reference, created_by, updated_by)
SELECT
    'WO-2026-0142', 'Bus body metal bracket assembly', 'Bus Body Metal Bracket', 320, 'pcs', 'IN_PROGRESS', 'HIGH',
    NOW() - INTERVAL '3 days', NOW() + INTERVAL '2 days', NOW() - INTERVAL '2 days',
    d.id, s.id, w.id, m.id, 480.0, 480.0, 'SAP-WO-88421', 'system', 'system'
FROM dept d
JOIN stn s ON s.code = 'ASSY-L1'
JOIN wrk w ON w.employee_id = 'EMP003'
JOIN mat m ON m.code = 'STL-PL-10'
WHERE d.code = 'ASSY';

-- WO-2: IN_PROGRESS, MEDIUM priority
WITH dept AS (SELECT id, code FROM departments),
     stn AS (SELECT id, code FROM stations),
     wrk AS (SELECT id, employee_id FROM workers),
     mat AS (SELECT id, code FROM materials)
INSERT INTO work_orders (order_number, description, product_name, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, actual_start_date, department_id, station_id, supervisor_id, material_id, required_material_quantity, allocated_material_quantity, sap_order_reference, created_by, updated_by)
SELECT
    'WO-2026-0143', 'Seat frame support fabrication', 'Seat Frame Support', 180, 'pcs', 'IN_PROGRESS', 'MEDIUM',
    NOW() - INTERVAL '2 days', NOW() + INTERVAL '3 days', NOW() - INTERVAL '1 day',
    d.id, s.id, w.id, m.id, 270.0, 270.0, 'SAP-WO-88422', 'system', 'system'
FROM dept d
JOIN stn s ON s.code = 'WELD-B1'
JOIN wrk w ON w.employee_id = 'EMP003'
JOIN mat m ON m.code = 'STL-PL-10'
WHERE d.code = 'WELD';

-- WO-3: PLANNED, HIGH priority
WITH dept AS (SELECT id, code FROM departments),
     stn AS (SELECT id, code FROM stations),
     wrk AS (SELECT id, employee_id FROM workers),
     mat AS (SELECT id, code FROM materials)
INSERT INTO work_orders (order_number, description, product_name, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, department_id, station_id, supervisor_id, material_id, required_material_quantity, allocated_material_quantity, sap_order_reference, created_by, updated_by)
SELECT
    'WO-2026-0144', 'Door mounting plate precision cut', 'Door Mounting Plate', 240, 'pcs', 'PLANNED', 'HIGH',
    NOW() + INTERVAL '1 day', NOW() + INTERVAL '4 days',
    d.id, s.id, w.id, m.id, 360.0, 200.0, 'SAP-WO-88423', 'system', 'system'
FROM dept d
JOIN stn s ON s.code = 'MACH-CNC'
JOIN wrk w ON w.employee_id = 'EMP001'
JOIN mat m ON m.code = 'ALM-SH-03'
WHERE d.code = 'MACH';

-- WO-4: ON_HOLD, MEDIUM priority
WITH dept AS (SELECT id, code FROM departments),
     stn AS (SELECT id, code FROM stations),
     wrk AS (SELECT id, employee_id FROM workers),
     mat AS (SELECT id, code FROM materials)
INSERT INTO work_orders (order_number, description, product_name, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, actual_start_date, department_id, station_id, supervisor_id, material_id, required_material_quantity, allocated_material_quantity, sap_order_reference, created_by, updated_by)
SELECT
    'WO-2026-0145', 'Chassis reinforcement plate bending', 'Chassis Reinforcement Plate', 80, 'pcs', 'ON_HOLD', 'MEDIUM',
    NOW() - INTERVAL '4 days', NOW() + INTERVAL '1 day', NOW() - INTERVAL '3 days',
    d.id, s.id, w.id, m.id, 120.0, 120.0, 'SAP-WO-88424', 'system', 'system'
FROM dept d
JOIN stn s ON s.code = 'MACH-CNC'
JOIN wrk w ON w.employee_id = 'EMP001'
JOIN mat m ON m.code = 'STL-PL-10'
WHERE d.code = 'MACH';

-- WO-5: IN_PROGRESS, LOW priority
WITH dept AS (SELECT id, code FROM departments),
     stn AS (SELECT id, code FROM stations),
     wrk AS (SELECT id, employee_id FROM workers),
     mat AS (SELECT id, code FROM materials)
INSERT INTO work_orders (order_number, description, product_name, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, actual_start_date, department_id, station_id, supervisor_id, material_id, required_material_quantity, allocated_material_quantity, sap_order_reference, created_by, updated_by)
SELECT
    'WO-2026-0146', 'Side panel connector welding', 'Side Panel Connector', 400, 'pcs', 'IN_PROGRESS', 'LOW',
    NOW() - INTERVAL '5 days', NOW(), NOW() - INTERVAL '4 days',
    d.id, s.id, w.id, m.id, 600.0, 400.0, 'SAP-WO-88425', 'system', 'system'
FROM dept d
JOIN stn s ON s.code = 'WELD-B1'
JOIN wrk w ON w.employee_id = 'EMP003'
JOIN mat m ON m.code = 'WLD-RD-32'
WHERE d.code = 'WELD';

-- WO-6: COMPLETED, MEDIUM priority
WITH dept AS (SELECT id, code FROM departments),
     stn AS (SELECT id, code FROM stations),
     wrk AS (SELECT id, employee_id FROM workers),
     mat AS (SELECT id, code FROM materials)
INSERT INTO work_orders (order_number, description, product_name, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, actual_start_date, actual_end_date, department_id, station_id, supervisor_id, material_id, required_material_quantity, allocated_material_quantity, sap_order_reference, created_by, updated_by)
SELECT
    'WO-2026-0147', 'Engine bay support frame assembly', 'Engine Bay Support Frame', 60, 'pcs', 'COMPLETED', 'MEDIUM',
    NOW() - INTERVAL '7 days', NOW() - INTERVAL '2 days', NOW() - INTERVAL '6 days', NOW() - INTERVAL '2 days',
    d.id, s.id, w.id, m.id, 90.0, 90.0, 'SAP-WO-88426', 'system', 'system'
FROM dept d
JOIN stn s ON s.code = 'ASSY-L1'
JOIN wrk w ON w.employee_id = 'EMP002'
JOIN mat m ON m.code = 'STN-RD-20'
WHERE d.code = 'ASSY';

-- WO-7: IN_PROGRESS, HIGH priority
WITH dept AS (SELECT id, code FROM departments),
     stn AS (SELECT id, code FROM stations),
     wrk AS (SELECT id, employee_id FROM workers),
     mat AS (SELECT id, code FROM materials)
INSERT INTO work_orders (order_number, description, product_name, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, actual_start_date, department_id, station_id, supervisor_id, material_id, required_material_quantity, allocated_material_quantity, sap_order_reference, created_by, updated_by)
SELECT
    'WO-2026-0148', 'Handrail base plate painting', 'Handrail Base Plate', 500, 'pcs', 'IN_PROGRESS', 'HIGH',
    NOW() - INTERVAL '1 day', NOW() + INTERVAL '2 days', NOW() - INTERVAL '12 hours',
    d.id, s.id, w.id, m.id, 250.0, 250.0, 'SAP-WO-88427', 'system', 'system'
FROM dept d
JOIN stn s ON s.code = 'PAINT-B1'
JOIN wrk w ON w.employee_id = 'EMP007'
JOIN mat m ON m.code = 'PNT-RED'
WHERE d.code = 'PAINT';

-- WO-8: SCHEDULED, CRITICAL priority
WITH dept AS (SELECT id, code FROM departments),
     stn AS (SELECT id, code FROM stations),
     wrk AS (SELECT id, employee_id FROM workers),
     mat AS (SELECT id, code FROM materials)
INSERT INTO work_orders (order_number, description, product_name, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, department_id, station_id, supervisor_id, material_id, required_material_quantity, allocated_material_quantity, sap_order_reference, created_by, updated_by)
SELECT
    'WO-2026-0149', 'Battery box mount precision machining', 'Battery Box Mount', 120, 'pcs', 'SCHEDULED', 'CRITICAL',
    NOW() + INTERVAL '2 days', NOW() + INTERVAL '5 days',
    d.id, s.id, w.id, m.id, 180.0, 0.0, 'SAP-WO-88428', 'system', 'system'
FROM dept d
JOIN stn s ON s.code = 'MACH-CNC'
JOIN wrk w ON w.employee_id = 'EMP001'
JOIN mat m ON m.code = 'ALM-SH-03'
WHERE d.code = 'MACH';

-- WO-9: PLANNED, LOW priority
WITH dept AS (SELECT id, code FROM departments),
     stn AS (SELECT id, code FROM stations),
     wrk AS (SELECT id, employee_id FROM workers),
     mat AS (SELECT id, code FROM materials)
INSERT INTO work_orders (order_number, description, product_name, quantity, unit_of_measure, status, priority, planned_start_date, planned_end_date, department_id, station_id, supervisor_id, material_id, required_material_quantity, allocated_material_quantity, sap_order_reference, created_by, updated_by)
SELECT
    'WO-2026-0150', 'Front frame bracket assembly', 'Front Frame Bracket', 200, 'pcs', 'PLANNED', 'LOW',
    NOW() + INTERVAL '3 days', NOW() + INTERVAL '7 days',
    d.id, s.id, w.id, m.id, 300.0, 0.0, 'SAP-WO-88429', 'system', 'system'
FROM dept d
JOIN stn s ON s.code = 'ASSY-L2'
JOIN wrk w ON w.employee_id = 'EMP013'
JOIN mat m ON m.code = 'BLT-M12'
WHERE d.code = 'ASSY';

-- Seed Operations for WO-1 (IN_PROGRESS, most complete)
WITH wo AS (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0142'),
     mach1 AS (SELECT id FROM machines WHERE code = 'MCH-CM1'),
     mach2 AS (SELECT id FROM machines WHERE code = 'WLD-RW1'),
     mach3 AS (SELECT id FROM machines WHERE code = 'PNT-SG1'),
     wrk1 AS (SELECT id FROM workers WHERE employee_id = 'EMP001'),
     wrk2 AS (SELECT id FROM workers WHERE employee_id = 'EMP006')
INSERT INTO operations (work_order_id, name, description, sequence_number, operation_type, planned_duration_minutes, actual_duration_minutes, status, machine_id, worker_id, quantity, defect_quantity, is_bottleneck)
SELECT wo.id, 'CNC Milling', 'Precision milling of bracket profile', 1, 'MACHINING', 120, 115, 'COMPLETED', m1.id, w1.id, 320, 2, FALSE
FROM wo, mach1 m1, wrk1 w1
UNION ALL
SELECT wo.id, 'Robotic Welding', 'Automated welding of joint seams', 2, 'WELDING', 90, 105, 'COMPLETED', m2.id, w2.id, 320, 0, FALSE
FROM wo, mach2 m2, wrk2 w2
UNION ALL
SELECT wo.id, 'Surface Painting', 'Protective coating application', 3, 'PAINTING', 60, NULL, 'IN_PROGRESS', m3.id, w2.id, 320, 0, FALSE
FROM wo, mach3 m3, wrk2 w2
UNION ALL
SELECT wo.id, 'Quality Inspection', 'Dimensional and visual inspection', 4, 'QUALITY_CHECK', 30, NULL, 'PENDING', NULL, NULL, 320, 0, FALSE
FROM wo;

-- Seed Operations for WO-2
WITH wo AS (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0143'),
     mach1 AS (SELECT id FROM machines WHERE code = 'WLD-RW1'),
     wrk1 AS (SELECT id FROM workers WHERE employee_id = 'EMP006'),
     wrk2 AS (SELECT id FROM workers WHERE employee_id = 'EMP012')
INSERT INTO operations (work_order_id, name, description, sequence_number, operation_type, planned_duration_minutes, actual_duration_minutes, status, machine_id, worker_id, quantity, defect_quantity, is_bottleneck)
SELECT wo.id, 'Tack Welding', 'Initial fit-up and tack weld', 1, 'WELDING', 45, 50, 'COMPLETED', m1.id, w1.id, 180, 0, FALSE
FROM wo, mach1 m1, wrk1 w1
UNION ALL
SELECT wo.id, 'Full Weld', 'Complete structural weld passes', 2, 'WELDING', 120, NULL, 'IN_PROGRESS', m1.id, w2.id, 180, 0, FALSE
FROM wo, mach1 m1, wrk2 w2
UNION ALL
SELECT wo.id, 'Grinding', 'Weld seam grinding and finishing', 3, 'OTHER', 60, NULL, 'PENDING', NULL, NULL, 180, 0, FALSE
FROM wo;

-- Seed Operations for WO-6 (COMPLETED)
WITH wo AS (SELECT id FROM work_orders WHERE order_number = 'WO-2026-0147'),
     mach1 AS (SELECT id FROM machines WHERE code = 'ASSY-AR1'),
     wrk1 AS (SELECT id FROM workers WHERE employee_id = 'EMP002'),
     wrk2 AS (SELECT id FROM workers WHERE employee_id = 'EMP019')
INSERT INTO operations (work_order_id, name, description, sequence_number, operation_type, planned_duration_minutes, actual_duration_minutes, status, machine_id, worker_id, quantity, defect_quantity, is_bottleneck)
SELECT wo.id, 'Component Assembly', 'Sub-component assembly and fitting', 1, 'ASSEMBLING', 180, 175, 'COMPLETED', m1.id, w1.id, 60, 0, FALSE
FROM wo, mach1 m1, wrk1 w1
UNION ALL
SELECT wo.id, 'Final Assembly', 'Main frame integration', 2, 'ASSEMBLING', 240, 230, 'COMPLETED', m1.id, w2.id, 60, 0, FALSE
FROM wo, mach1 m1, wrk2 w2
UNION ALL
SELECT wo.id, 'Quality Check', 'Final inspection and sign-off', 3, 'QUALITY_CHECK', 30, 25, 'COMPLETED', NULL, NULL, 60, 0, FALSE
FROM wo;
