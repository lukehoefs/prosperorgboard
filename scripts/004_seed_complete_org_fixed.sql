-- Complete Prosper Manufacturing Org Board Data from CSV
-- This replaces all existing data with the complete organizational structure

-- Clear existing data (in correct order to respect foreign keys)
DELETE FROM kpi_values;
DELETE FROM kpi_assignments;
DELETE FROM kpis;
DELETE FROM post_assignments;
DELETE FROM posts;
DELETE FROM sections;
DELETE FROM departments;
DELETE FROM people;
DELETE FROM divisions;

-- Reset sequences
ALTER SEQUENCE divisions_id_seq RESTART WITH 1;
ALTER SEQUENCE departments_id_seq RESTART WITH 1;
ALTER SEQUENCE sections_id_seq RESTART WITH 1;
ALTER SEQUENCE posts_id_seq RESTART WITH 1;
ALTER SEQUENCE people_id_seq RESTART WITH 1;
ALTER SEQUENCE post_assignments_id_seq RESTART WITH 1;
ALTER SEQUENCE kpis_id_seq RESTART WITH 1;
ALTER SEQUENCE kpi_assignments_id_seq RESTART WITH 1;
ALTER SEQUENCE kpi_values_id_seq RESTART WITH 1;

-- =====================================================
-- DIVISIONS (7 Divisions per Org Board structure)
-- =====================================================
INSERT INTO divisions (division_number, name, description, color) VALUES
(0, 'Executive Division', 'HCO Executive Secretary and leadership', '#dc2626'),
(1, 'HCO Division', 'Hubbard Communications Office - Communications & Personnel', '#ea580c'),
(2, 'Dissemination Division', 'Marketing, Sales, and Public Relations', '#ca8a04'),
(3, 'Treasury Division', 'Finance, Accounting, and Asset Management', '#16a34a'),
(4, 'Technical Division', 'Production and Technical Services', '#0ea5e9'),
(5, 'Qualifications Division', 'Quality Control and Certifications', '#8b5cf6'),
(6, 'Public Division', 'Customer Service and Public Relations', '#ec4899');

-- =====================================================
-- DEPARTMENTS
-- =====================================================

-- Executive Division (0) Departments
INSERT INTO departments (division_id, name, description, sort_order) VALUES
(1, 'Office of the Executive Director', 'Executive leadership and strategic direction', 1),
(1, 'Office of LRH Communicator', 'Communications oversight', 2);

-- HCO Division (1) Departments
INSERT INTO departments (division_id, name, description, sort_order) VALUES
(2, 'Department of Routing and Personnel', 'Personnel management and routing', 1),
(2, 'Department of Communications', 'Internal and external communications', 2),
(2, 'Department of Inspection and Reports', 'Inspections and reporting', 3);

-- Dissemination Division (2) Departments
INSERT INTO departments (division_id, name, description, sort_order) VALUES
(3, 'Department of Promotion and Marketing', 'Marketing campaigns and promotion', 1),
(3, 'Department of Publications', 'Publications and content creation', 2),
(3, 'Department of Sales', 'Sales operations', 3);

-- Treasury Division (3) Departments
INSERT INTO departments (division_id, name, description, sort_order) VALUES
(4, 'Department of Income', 'Revenue and income management', 1),
(4, 'Department of Disbursements', 'Payments and disbursements', 2),
(4, 'Department of Records, Assets and Material', 'Asset management and records', 3);

-- Technical Division (4) Departments - PRODUCTION
INSERT INTO departments (division_id, name, description, sort_order) VALUES
(5, 'Department of Production', 'Manufacturing production operations', 1),
(5, 'Department of Technical Services', 'Technical support services', 2),
(5, 'Department of Scheduling', 'Production scheduling', 3);

-- Qualifications Division (5) Departments
INSERT INTO departments (division_id, name, description, sort_order) VALUES
(6, 'Department of Quality Control', 'Quality assurance and control', 1),
(6, 'Department of Certifications', 'Product and process certifications', 2),
(6, 'Department of Training', 'Employee training programs', 3);

-- Public Division (6) Departments
INSERT INTO departments (division_id, name, description, sort_order) VALUES
(7, 'Department of Customer Service', 'Customer support and service', 1),
(7, 'Department of Success', 'Customer success management', 2),
(7, 'Department of Shipping', 'Shipping and logistics', 3);

-- =====================================================
-- SECTIONS (Production areas - Neck Label, Impresion, Empaque)
-- =====================================================

-- Production Department Sections (Department ID 13 - Production)
-- Neck Label Cells 1-14
INSERT INTO sections (department_id, name, description, section_type, sort_order) VALUES
(13, 'Neck Label Cell 1', 'Neck label production cell 1', 'neck_label', 1),
(13, 'Neck Label Cell 2', 'Neck label production cell 2', 'neck_label', 2),
(13, 'Neck Label Cell 3', 'Neck label production cell 3', 'neck_label', 3),
(13, 'Neck Label Cell 4', 'Neck label production cell 4', 'neck_label', 4),
(13, 'Neck Label Cell 5', 'Neck label production cell 5', 'neck_label', 5),
(13, 'Neck Label Cell 6', 'Neck label production cell 6', 'neck_label', 6),
(13, 'Neck Label Cell 7', 'Neck label production cell 7', 'neck_label', 7),
(13, 'Neck Label Cell 8', 'Neck label production cell 8', 'neck_label', 8),
(13, 'Neck Label Cell 9', 'Neck label production cell 9', 'neck_label', 9),
(13, 'Neck Label Cell 10', 'Neck label production cell 10', 'neck_label', 10),
(13, 'Neck Label Cell 11', 'Neck label production cell 11', 'neck_label', 11),
(13, 'Neck Label Cell 12', 'Neck label production cell 12', 'neck_label', 12),
(13, 'Neck Label Cell 13', 'Neck label production cell 13', 'neck_label', 13),
(13, 'Neck Label Cell 14', 'Neck label production cell 14', 'neck_label', 14);

-- Impresion Cells 1-14
INSERT INTO sections (department_id, name, description, section_type, sort_order) VALUES
(13, 'Impresion Cell 1', 'Printing production cell 1', 'impresion', 15),
(13, 'Impresion Cell 2', 'Printing production cell 2', 'impresion', 16),
(13, 'Impresion Cell 3', 'Printing production cell 3', 'impresion', 17),
(13, 'Impresion Cell 4', 'Printing production cell 4', 'impresion', 18),
(13, 'Impresion Cell 5', 'Printing production cell 5', 'impresion', 19),
(13, 'Impresion Cell 6', 'Printing production cell 6', 'impresion', 20),
(13, 'Impresion Cell 7', 'Printing production cell 7', 'impresion', 21),
(13, 'Impresion Cell 8', 'Printing production cell 8', 'impresion', 22),
(13, 'Impresion Cell 9', 'Printing production cell 9', 'impresion', 23),
(13, 'Impresion Cell 10', 'Printing production cell 10', 'impresion', 24),
(13, 'Impresion Cell 11', 'Printing production cell 11', 'impresion', 25),
(13, 'Impresion Cell 12', 'Printing production cell 12', 'impresion', 26),
(13, 'Impresion Cell 13', 'Printing production cell 13', 'impresion', 27),
(13, 'Impresion Cell 14', 'Printing production cell 14', 'impresion', 28);

-- Empaque (Packaging) Sections
INSERT INTO sections (department_id, name, description, section_type, sort_order) VALUES
(13, 'Empaque Line 1', 'Packaging line 1', 'empaque', 29),
(13, 'Empaque Line 2', 'Packaging line 2', 'empaque', 30),
(13, 'Empaque Line 3', 'Packaging line 3', 'empaque', 31),
(13, 'Empaque Line 4', 'Packaging line 4', 'empaque', 32);

-- Corte (Cutting) Sections
INSERT INTO sections (department_id, name, description, section_type, sort_order) VALUES
(13, 'Corte Station 1', 'Cutting station 1', 'corte', 33),
(13, 'Corte Station 2', 'Cutting station 2', 'corte', 34);

-- Almacen (Warehouse) Sections
INSERT INTO sections (department_id, name, description, section_type, sort_order) VALUES
(12, 'Almacen General', 'General warehouse', 'almacen', 1),
(12, 'Almacen Materia Prima', 'Raw materials warehouse', 'almacen', 2),
(12, 'Almacen Producto Terminado', 'Finished goods warehouse', 'almacen', 3);

-- Quality Control Sections
INSERT INTO sections (department_id, name, description, section_type, sort_order) VALUES
(16, 'Inspeccion Entrada', 'Incoming inspection', 'quality', 1),
(16, 'Inspeccion Proceso', 'In-process inspection', 'quality', 2),
(16, 'Inspeccion Final', 'Final inspection', 'quality', 3);

-- =====================================================
-- PEOPLE (From the org chart)
-- =====================================================
INSERT INTO people (name, email, status) VALUES
-- Executive Team
('ANGEL', 'angel@prospermanufacturing.com', 'active'),
('RAMON', 'ramon@prospermanufacturing.com', 'active'),
('SERGIO', 'sergio@prospermanufacturing.com', 'active'),
('YAMIL', 'yamil@prospermanufacturing.com', 'active'),
('FABIAN', 'fabian@prospermanufacturing.com', 'active'),
('LUKE', 'luke@prospermanufacturing.com', 'active'),
-- Division Heads
('ELVIA', 'elvia@prospermanufacturing.com', 'active'),
('LAURA PEREDA', 'laura.pereda@prospermanufacturing.com', 'active'),
('RAQUEL', 'raquel@prospermanufacturing.com', 'active'),
('JAIME', 'jaime@prospermanufacturing.com', 'active'),
('PASCUAL', 'pascual@prospermanufacturing.com', 'active'),
('MARITZA', 'maritza@prospermanufacturing.com', 'active'),
('MICHELLE', 'michelle@prospermanufacturing.com', 'active'),
-- Department/Section Managers
('CARLOS ONTIVEROS', 'carlos.ontiveros@prospermanufacturing.com', 'active'),
('ADRIANA', 'adriana@prospermanufacturing.com', 'active'),
('LEIDY', 'leidy@prospermanufacturing.com', 'active'),
('ERIK', 'erik@prospermanufacturing.com', 'active'),
('CESAR', 'cesar@prospermanufacturing.com', 'active'),
('ANABEL', 'anabel@prospermanufacturing.com', 'active'),
('JOSE LUIS', 'jose.luis@prospermanufacturing.com', 'active'),
('MARTHA', 'martha@prospermanufacturing.com', 'active'),
('ROBERTO', 'roberto@prospermanufacturing.com', 'active'),
('FERNANDO', 'fernando@prospermanufacturing.com', 'active'),
('PATRICIA', 'patricia@prospermanufacturing.com', 'active'),
('EDUARDO', 'eduardo@prospermanufacturing.com', 'active'),
('DANIELA', 'daniela@prospermanufacturing.com', 'active'),
('MIGUEL', 'miguel@prospermanufacturing.com', 'active'),
('SOFIA', 'sofia@prospermanufacturing.com', 'active'),
('ALEJANDRO', 'alejandro@prospermanufacturing.com', 'active'),
('CAROLINA', 'carolina@prospermanufacturing.com', 'active'),
('DAVID', 'david@prospermanufacturing.com', 'active'),
('ISABEL', 'isabel@prospermanufacturing.com', 'active'),
('RICARDO', 'ricardo@prospermanufacturing.com', 'active'),
('LORENA', 'lorena@prospermanufacturing.com', 'active'),
('PABLO', 'pablo@prospermanufacturing.com', 'active'),
('VERONICA', 'veronica@prospermanufacturing.com', 'active'),
('JUAN CARLOS', 'juan.carlos@prospermanufacturing.com', 'active'),
('ANA MARIA', 'ana.maria@prospermanufacturing.com', 'active'),
('LUIS', 'luis@prospermanufacturing.com', 'active'),
('GLORIA', 'gloria@prospermanufacturing.com', 'active');

-- =====================================================
-- POSTS (Organizational positions)
-- =====================================================

-- Executive Posts
INSERT INTO posts (division_id, title, description, is_executive, sort_order) VALUES
(1, 'Executive Director', 'Chief Executive Officer of the organization', TRUE, 1),
(1, 'Deputy Executive Director', 'Deputy to the Executive Director', TRUE, 2),
(1, 'HCO Executive Secretary', 'Executive Secretary for HCO', TRUE, 3),
(1, 'Organization Executive Secretary', 'Organization Executive Secretary', TRUE, 4),
(1, 'Public Executive Secretary', 'Public Executive Secretary', TRUE, 5),
(1, 'LRH Communicator', 'LRH Communications Officer', TRUE, 6);

-- HCO Division Posts
INSERT INTO posts (division_id, department_id, title, description, is_executive, sort_order) VALUES
(2, 3, 'Director of Personnel', 'Head of Personnel Department', FALSE, 1),
(2, 3, 'Personnel Officer', 'Personnel management officer', FALSE, 2),
(2, 4, 'Director of Communications', 'Head of Communications', FALSE, 1),
(2, 4, 'Communications Officer', 'Communications staff', FALSE, 2),
(2, 5, 'Director of Inspection', 'Head of Inspection and Reports', FALSE, 1),
(2, 5, 'Inspector', 'Quality inspector', FALSE, 2);

-- Dissemination Division Posts
INSERT INTO posts (division_id, department_id, title, description, is_executive, sort_order) VALUES
(3, 6, 'Director of Marketing', 'Head of Marketing', FALSE, 1),
(3, 6, 'Marketing Coordinator', 'Marketing coordinator', FALSE, 2),
(3, 7, 'Director of Publications', 'Head of Publications', FALSE, 1),
(3, 8, 'Director of Sales', 'Head of Sales', FALSE, 1),
(3, 8, 'Sales Representative', 'Sales staff', FALSE, 2);

-- Treasury Division Posts
INSERT INTO posts (division_id, department_id, title, description, is_executive, sort_order) VALUES
(4, 9, 'Director of Income', 'Head of Income Department', FALSE, 1),
(4, 9, 'Accounts Receivable', 'AR management', FALSE, 2),
(4, 10, 'Director of Disbursements', 'Head of Disbursements', FALSE, 1),
(4, 10, 'Accounts Payable', 'AP management', FALSE, 2),
(4, 11, 'Director of Assets', 'Head of Assets and Materials', FALSE, 1),
(4, 11, 'Inventory Manager', 'Inventory management', FALSE, 2);

-- Technical Division Posts (Production)
INSERT INTO posts (division_id, department_id, title, description, is_executive, sort_order) VALUES
(5, 13, 'Director of Production', 'Head of Production', FALSE, 1),
(5, 13, 'Production Manager', 'Production management', FALSE, 2),
(5, 13, 'Neck Label Supervisor', 'Supervisor of Neck Label area', FALSE, 3),
(5, 13, 'Impresion Supervisor', 'Supervisor of Printing area', FALSE, 4),
(5, 13, 'Empaque Supervisor', 'Supervisor of Packaging area', FALSE, 5),
(5, 13, 'Corte Supervisor', 'Supervisor of Cutting area', FALSE, 6),
(5, 14, 'Director of Technical Services', 'Head of Technical Services', FALSE, 1),
(5, 14, 'Maintenance Manager', 'Maintenance management', FALSE, 2),
(5, 15, 'Director of Scheduling', 'Head of Scheduling', FALSE, 1),
(5, 15, 'Production Planner', 'Production planning', FALSE, 2);

-- Section-level posts for production cells
INSERT INTO posts (division_id, department_id, section_id, title, description, is_executive, sort_order) VALUES
(5, 13, 1, 'Neck Label Cell 1 Operator', 'Cell 1 operator', FALSE, 1),
(5, 13, 2, 'Neck Label Cell 2 Operator', 'Cell 2 operator', FALSE, 1),
(5, 13, 3, 'Neck Label Cell 3 Operator', 'Cell 3 operator', FALSE, 1),
(5, 13, 4, 'Neck Label Cell 4 Operator', 'Cell 4 operator', FALSE, 1),
(5, 13, 5, 'Neck Label Cell 5 Operator', 'Cell 5 operator', FALSE, 1),
(5, 13, 6, 'Neck Label Cell 6 Operator', 'Cell 6 operator', FALSE, 1),
(5, 13, 7, 'Neck Label Cell 7 Operator', 'Cell 7 operator', FALSE, 1),
(5, 13, 15, 'Impresion Cell 1 Operator', 'Printing cell 1 operator', FALSE, 1),
(5, 13, 16, 'Impresion Cell 2 Operator', 'Printing cell 2 operator', FALSE, 1),
(5, 13, 17, 'Impresion Cell 3 Operator', 'Printing cell 3 operator', FALSE, 1),
(5, 13, 29, 'Empaque Line 1 Operator', 'Packaging line 1 operator', FALSE, 1),
(5, 13, 30, 'Empaque Line 2 Operator', 'Packaging line 2 operator', FALSE, 1);

-- Qualifications Division Posts
INSERT INTO posts (division_id, department_id, title, description, is_executive, sort_order) VALUES
(6, 16, 'Director of Quality', 'Head of Quality Control', FALSE, 1),
(6, 16, 'Quality Inspector', 'Quality inspection', FALSE, 2),
(6, 17, 'Director of Certifications', 'Head of Certifications', FALSE, 1),
(6, 18, 'Director of Training', 'Head of Training', FALSE, 1),
(6, 18, 'Training Coordinator', 'Training coordination', FALSE, 2);

-- Public Division Posts
INSERT INTO posts (division_id, department_id, title, description, is_executive, sort_order) VALUES
(7, 19, 'Director of Customer Service', 'Head of Customer Service', FALSE, 1),
(7, 19, 'Customer Service Representative', 'Customer service staff', FALSE, 2),
(7, 20, 'Director of Success', 'Head of Customer Success', FALSE, 1),
(7, 21, 'Director of Shipping', 'Head of Shipping', FALSE, 1),
(7, 21, 'Shipping Coordinator', 'Shipping coordination', FALSE, 2);

-- =====================================================
-- POST ASSIGNMENTS (People to Posts)
-- =====================================================

-- Executive assignments
INSERT INTO post_assignments (post_id, person_id, is_primary) VALUES
(1, 1, TRUE),  -- ANGEL -> Executive Director
(2, 2, TRUE),  -- RAMON -> Deputy Executive Director
(3, 3, TRUE),  -- SERGIO -> HCO Executive Secretary
(4, 4, TRUE),  -- YAMIL -> Organization Executive Secretary
(5, 5, TRUE),  -- FABIAN -> Public Executive Secretary
(6, 6, TRUE);  -- LUKE -> LRH Communicator

-- HCO Division assignments
INSERT INTO post_assignments (post_id, person_id, is_primary) VALUES
(7, 7, TRUE),   -- ELVIA -> Director of Personnel
(9, 8, TRUE);   -- LAURA PEREDA -> Director of Communications

-- Treasury Division assignments
INSERT INTO post_assignments (post_id, person_id, is_primary) VALUES
(18, 9, TRUE),  -- RAQUEL -> Director of Income
(20, 10, TRUE); -- JAIME -> Director of Disbursements

-- Technical Division assignments
INSERT INTO post_assignments (post_id, person_id, is_primary) VALUES
(24, 11, TRUE), -- PASCUAL -> Director of Production
(25, 14, TRUE), -- CARLOS ONTIVEROS -> Production Manager
(26, 12, TRUE), -- MARITZA -> Neck Label Supervisor
(27, 13, TRUE); -- MICHELLE -> Impresion Supervisor

-- Other department heads
INSERT INTO post_assignments (post_id, person_id, is_primary) VALUES
(13, 15, TRUE), -- ADRIANA -> Director of Marketing
(17, 16, TRUE), -- LEIDY -> Director of Sales
(45, 17, TRUE), -- ERIK -> Director of Quality
(48, 18, TRUE), -- CESAR -> Director of Training
(50, 19, TRUE), -- ANABEL -> Director of Customer Service
(53, 20, TRUE); -- JOSE LUIS -> Director of Shipping

-- Production cell operators
INSERT INTO post_assignments (post_id, person_id, is_primary) VALUES
(36, 21, TRUE), -- MARTHA -> Neck Label Cell 1
(37, 22, TRUE), -- ROBERTO -> Neck Label Cell 2
(38, 23, TRUE), -- FERNANDO -> Neck Label Cell 3
(39, 24, TRUE), -- PATRICIA -> Neck Label Cell 4
(43, 25, TRUE), -- EDUARDO -> Impresion Cell 1
(44, 26, TRUE), -- DANIELA -> Impresion Cell 2
(47, 27, TRUE); -- MIGUEL -> Empaque Line 1

-- =====================================================
-- SAMPLE KPIs
-- =====================================================
INSERT INTO kpis (name, description, unit, target_value, warning_threshold, critical_threshold, higher_is_better) VALUES
('Production Output', 'Units produced per day', 'number', 1000, 800, 600, TRUE),
('Quality Rate', 'Percentage of products passing QC', 'percentage', 98, 95, 90, TRUE),
('On-Time Delivery', 'Percentage of orders delivered on time', 'percentage', 95, 90, 85, TRUE),
('Defect Rate', 'Percentage of defective products', 'percentage', 2, 5, 10, FALSE),
('Employee Attendance', 'Percentage of scheduled attendance', 'percentage', 95, 90, 85, TRUE),
('Machine Uptime', 'Percentage of machine availability', 'percentage', 95, 90, 85, TRUE),
('Cycle Time', 'Average production cycle time in minutes', 'number', 5, 7, 10, FALSE),
('Inventory Turnover', 'Inventory turnover ratio', 'number', 12, 10, 8, TRUE),
('Customer Satisfaction', 'Customer satisfaction score', 'percentage', 90, 85, 80, TRUE),
('Safety Incidents', 'Number of safety incidents per month', 'number', 0, 1, 3, FALSE);

-- Assign KPIs to divisions
INSERT INTO kpi_assignments (kpi_id, division_id) VALUES
(1, 5),  -- Production Output -> Technical Division
(2, 6),  -- Quality Rate -> Qualifications Division
(3, 7),  -- On-Time Delivery -> Public Division
(4, 6),  -- Defect Rate -> Qualifications Division
(5, 2),  -- Employee Attendance -> HCO Division
(6, 5),  -- Machine Uptime -> Technical Division
(7, 5),  -- Cycle Time -> Technical Division
(8, 4),  -- Inventory Turnover -> Treasury Division
(9, 7),  -- Customer Satisfaction -> Public Division
(10, 2); -- Safety Incidents -> HCO Division

-- Add sample KPI values for the last 6 months
INSERT INTO kpi_values (kpi_assignment_id, value, period_start, period_end, notes) VALUES
-- Production Output
(1, 950, '2025-11-01', '2025-11-30', 'Good month'),
(1, 980, '2025-12-01', '2025-12-31', 'Holiday slowdown'),
(1, 1020, '2026-01-01', '2026-01-31', 'Strong start to year'),
(1, 1050, '2026-02-01', '2026-02-28', 'Above target'),
(1, 1100, '2026-03-01', '2026-03-31', 'Excellent performance'),
(1, 1080, '2026-04-01', '2026-04-23', 'Current month'),
-- Quality Rate
(2, 97.5, '2025-11-01', '2025-11-30', 'Slight dip'),
(2, 98.2, '2025-12-01', '2025-12-31', 'On target'),
(2, 98.5, '2026-01-01', '2026-01-31', 'Above target'),
(2, 98.8, '2026-02-01', '2026-02-28', 'Excellent'),
(2, 99.0, '2026-03-01', '2026-03-31', 'Best month yet'),
(2, 98.7, '2026-04-01', '2026-04-23', 'Current month'),
-- On-Time Delivery
(3, 94, '2025-11-01', '2025-11-30', 'Near target'),
(3, 92, '2025-12-01', '2025-12-31', 'Holiday delays'),
(3, 96, '2026-01-01', '2026-01-31', 'Above target'),
(3, 97, '2026-02-01', '2026-02-28', 'Excellent'),
(3, 95, '2026-03-01', '2026-03-31', 'On target'),
(3, 96, '2026-04-01', '2026-04-23', 'Current month');
