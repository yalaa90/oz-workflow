-- Departments
INSERT INTO departments (id, name, code, description, is_active) VALUES
    (gen_random_uuid(), 'Assembly', 'ASSY', 'Final assembly and integration', TRUE),
    (gen_random_uuid(), 'Machining', 'MACH', 'CNC and conventional machining', TRUE),
    (gen_random_uuid(), 'Welding', 'WELD', 'Welding and fabrication', TRUE),
    (gen_random_uuid(), 'Painting', 'PAINT', 'Surface preparation and painting', TRUE),
    (gen_random_uuid(), 'Quality', 'QUAL', 'Quality control and inspection', TRUE);

-- Stations
WITH dept AS (SELECT id, code FROM departments)
INSERT INTO stations (id, name, code, description, department_id, capacity, status)
SELECT
    gen_random_uuid(), s.name, s.code, s.description,
    d.id, s.capacity, 'ACTIVE'
FROM (VALUES
    ('Assembly Line 1', 'ASSY-L1', 'Main assembly line', 50, (SELECT id FROM dept WHERE code = 'ASSY')),
    ('Assembly Line 2', 'ASSY-L2', 'Secondary assembly line', 30, (SELECT id FROM dept WHERE code = 'ASSY')),
    ('CNC Zone', 'MACH-CNC', 'CNC machining area', 15, (SELECT id FROM dept WHERE code = 'MACH')),
    ('Welding Booth', 'WELD-B1', 'Welding booth 1', 10, (SELECT id FROM dept WHERE code = 'WELD')),
    ('Paint Booth', 'PAINT-B1', 'Spray painting booth', 8, (SELECT id FROM dept WHERE code = 'PAINT'))
) AS s(name, code, description, capacity, dept_id)
JOIN dept d ON d.id = s.dept_id;

-- Shifts
INSERT INTO shifts (id, name, start_time, end_time, is_active) VALUES
    (gen_random_uuid(), 'Morning', '06:00', '14:00', TRUE),
    (gen_random_uuid(), 'Afternoon', '14:00', '22:00', TRUE),
    (gen_random_uuid(), 'Night', '22:00', '06:00', TRUE);

-- Machines
WITH dept AS (SELECT id, code FROM departments),
     stn AS (SELECT id, code FROM stations)
INSERT INTO machines (id, name, code, description, machine_type, station_id, department_id, status, is_available, total_operating_hours, oee)
SELECT
    gen_random_uuid(), m.name, m.code, m.description, m.machine_type,
    s.id, d.id, 'AVAILABLE', TRUE, 0, 0.8500
FROM (VALUES
    ('CNC Mill 1', 'MCH-CM1', 'CNC milling machine', 'Milling', 'CNC Zone', 'MACH'),
    ('CNC Mill 2', 'MCH-CM2', 'CNC milling machine', 'Milling', 'CNC Zone', 'MACH'),
    ('CNC Lathe 1', 'MCH-CL1', 'CNC lathe machine', 'Lathe', 'CNC Zone', 'MACH'),
    ('Robotic Welder 1', 'WLD-RW1', 'Robotic welding arm', 'Welding', 'Welding Booth', 'WELD'),
    ('Robotic Welder 2', 'WLD-RW2', 'Robotic welding arm', 'Welding', 'Welding Booth', 'WELD'),
    ('Spray Gun 1', 'PNT-SG1', 'Automated spray gun', 'Painting', 'Paint Booth', 'PAINT'),
    ('Assembly Robot 1', 'ASSY-AR1', 'Assembly robot arm', 'Assembly', 'Assembly Line 1', 'ASSY'),
    ('Assembly Robot 2', 'ASSY-AR2', 'Assembly robot arm', 'Assembly', 'Assembly Line 1', 'ASSY'),
    ('Conveyor Belt 1', 'ASSY-CB1', 'Main conveyor belt', 'Conveyor', 'Assembly Line 2', 'ASSY'),
    ('Press Machine 1', 'MCH-PR1', 'Hydraulic press', 'Press', 'CNC Zone', 'MACH')
) AS m(name, code, description, machine_type, station_code, dept_code)
JOIN stn s ON s.code = m.station_code
JOIN dept d ON d.code = m.dept_code;

-- Workers
WITH dept AS (SELECT id, code FROM departments),
     shft AS (SELECT id, name FROM shifts)
INSERT INTO workers (id, employee_id, first_name, last_name, email, department_id, role, shift_id, is_active)
SELECT
    gen_random_uuid(), w.employee_id, w.first_name, w.last_name, w.email,
    d.id, w.role, s.id, TRUE
FROM (VALUES
    ('EMP001', 'Ahmed', 'Hassan', 'ahmed.hassan@factory.com', 'OPERATOR', 'Morning', 'MACH'),
    ('EMP002', 'Sara', 'Khaled', 'sara.khaled@factory.com', 'OPERATOR', 'Morning', 'ASSY'),
    ('EMP003', 'Mohamed', 'Ali', 'mohamed.ali@factory.com', 'SUPERVISOR', 'Morning', 'ASSY'),
    ('EMP004', 'Fatima', 'Omar', 'fatima.omar@factory.com', 'QUALITY_INSPECTOR', 'Morning', 'QUAL'),
    ('EMP005', 'Khaled', 'Youssef', 'khaled.youssef@factory.com', 'TECHNICIAN', 'Afternoon', 'MACH'),
    ('EMP006', 'Nadia', 'Salah', 'nadia.salah@factory.com', 'OPERATOR', 'Afternoon', 'WELD'),
    ('EMP007', 'Hassan', 'Ibrahim', 'hassan.ibrahim@factory.com', 'OPERATOR', 'Afternoon', 'PAINT'),
    ('EMP008', 'Mona', 'Abdelrahman', 'mona.abdelrahman@factory.com', 'SUPERVISOR', 'Afternoon', 'MACH'),
    ('EMP009', 'Omar', 'Hussein', 'omar.hussein@factory.com', 'OPERATOR', 'Night', 'MACH'),
    ('EMP010', 'Layla', 'Mustafa', 'layla.mustafa@factory.com', 'QUALITY_INSPECTOR', 'Afternoon', 'QUAL'),
    ('EMP011', 'Youssef', 'Ramadan', 'youssef.ramadan@factory.com', 'MAINTENANCE_ENGINEER', 'Morning', 'MACH'),
    ('EMP012', 'Dalia', 'Sami', 'dalia.sami@factory.com', 'OPERATOR', 'Morning', 'WELD'),
    ('EMP013', 'Tamer', 'Gamal', 'tamer.gamal@factory.com', 'OPERATOR', 'Afternoon', 'ASSY'),
    ('EMP014', 'Heba', 'Nasser', 'heba.nasser@factory.com', 'OPERATOR', 'Night', 'ASSY'),
    ('EMP015', 'Amr', 'Fathy', 'amr.fathy@factory.com', 'TECHNICIAN', 'Night', 'MACH'),
    ('EMP016', 'Reem', 'Adel', 'reem.adel@factory.com', 'OPERATOR', 'Morning', 'PAINT'),
    ('EMP017', 'Sherif', 'Tawfik', 'sherif.tawfik@factory.com', 'SUPERVISOR', 'Night', 'WELD'),
    ('EMP018', 'Nour', 'Essam', 'nour.essam@factory.com', 'OPERATOR', 'Afternoon', 'WELD'),
    ('EMP019', 'Hany', 'Shaker', 'hany.shaker@factory.com', 'TECHNICIAN', 'Morning', 'ASSY'),
    ('EMP020', 'Yara', 'Maher', 'yara.maher@factory.com', 'OPERATOR', 'Night', 'PAINT')
) AS w(employee_id, first_name, last_name, email, role, shift_name, dept_code)
JOIN dept d ON d.code = w.dept_code
JOIN shft s ON s.name = w.shift_name;

-- Materials
INSERT INTO materials (id, name, code, description, unit_of_measure, unit_cost, min_stock_level, current_stock, supplier_name, sap_material_number) VALUES
    (gen_random_uuid(), 'Steel Plate 10mm', 'STL-PL-10', 'Carbon steel plate 10mm thickness', 'kg', 2.50, 1000, 5000, 'SteelCo Ltd', 'SAP-MAT-001'),
    (gen_random_uuid(), 'Aluminum Sheet 3mm', 'ALM-SH-03', 'Aluminum sheet 3mm thickness', 'kg', 5.00, 500, 2000, 'AluTech Inc', 'SAP-MAT-002'),
    (gen_random_uuid(), 'Copper Wire 2.5mm', 'CPR-WR-25', 'Copper wire 2.5mm diameter', 'm', 1.20, 2000, 10000, 'WirePro Ltd', 'SAP-MAT-003'),
    (gen_random_uuid(), 'Stainless Steel Rod 20mm', 'STN-RD-20', 'Stainless steel rod 20mm', 'kg', 4.00, 300, 1500, 'MetalCorp', 'SAP-MAT-004'),
    (gen_random_uuid(), 'Paint - Red', 'PNT-RED', 'Industrial red paint 20L', 'L', 15.00, 50, 200, 'PaintMaster', 'SAP-MAT-005'),
    (gen_random_uuid(), 'Paint - Blue', 'PNT-BLU', 'Industrial blue paint 20L', 'L', 15.00, 50, 180, 'PaintMaster', 'SAP-MAT-006'),
    (gen_random_uuid(), 'Bolts M12', 'BLT-M12', 'Hex bolt M12 x 50mm', 'pcs', 0.15, 5000, 50000, 'FastenerCo', 'SAP-MAT-007'),
    (gen_random_uuid(), 'Nuts M12', 'NUT-M12', 'Hex nut M12', 'pcs', 0.10, 5000, 60000, 'FastenerCo', 'SAP-MAT-008'),
    (gen_random_uuid(), 'Welding Rod 3.2mm', 'WLD-RD-32', 'Welding electrode 3.2mm', 'kg', 3.00, 100, 500, 'WeldTech', 'SAP-MAT-009'),
    (gen_random_uuid(), 'Rubber Gasket', 'RBR-GSK', 'Rubber sealing gasket', 'pcs', 0.80, 1000, 3000, 'SealPro', 'SAP-MAT-010'),
    (gen_random_uuid(), 'Hydraulic Oil 20L', 'HYD-OIL', 'Hydraulic oil 20L drum', 'L', 8.00, 20, 80, 'LubriCorp', 'SAP-MAT-011'),
    (gen_random_uuid(), 'Electronic Sensor', 'ELC-SNR', 'Proximity sensor', 'pcs', 25.00, 50, 200, 'SensorTech', 'SAP-MAT-012'),
    (gen_random_uuid(), 'PVC Pipe 50mm', 'PVC-PP-50', 'PVC pipe 50mm diameter', 'm', 3.50, 200, 1000, 'PipeWorld', 'SAP-MAT-013'),
    (gen_random_uuid(), 'Brass Fitting', 'BRS-FIT', 'Brass connector fitting', 'pcs', 2.00, 500, 2000, 'FitCorp', 'SAP-MAT-014'),
    (gen_random_uuid(), 'Safety Label Set', 'SFT-LBL', 'Safety warning labels', 'set', 10.00, 100, 400, 'LabelPrint', 'SAP-MAT-015');
