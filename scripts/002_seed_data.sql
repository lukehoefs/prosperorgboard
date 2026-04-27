-- Seed data from Prosper Manufacturing Org Board Excel

-- Insert Divisions (7 divisions per Scientology org structure)
INSERT INTO divisions (division_number, name, description, color) VALUES
(1, 'COMUNICACIONES', 'Division 1 - Communications', '#3b82f6'),
(2, 'COMERCIALIZACION', 'Division 2 - Marketing/Sales', '#10b981'),
(3, 'FINANZAS', 'Division 3 - Finance', '#f59e0b'),
(4, 'PRODUCCION', 'Division 4 - Production', '#ef4444'),
(5, 'CALIDAD', 'Division 5 - Quality', '#8b5cf6'),
(6, 'DISTRIBUCION (LOGISTICA)', 'Division 6 - Distribution/Logistics', '#06b6d4'),
(7, 'EJECUTIVA', 'Division 7 - Executive', '#ec4899');

-- Insert Departments
-- Division 1 - Communications
INSERT INTO departments (division_id, name, description, sort_order) VALUES
((SELECT id FROM divisions WHERE division_number = 1), 'HCO', 'Hubbard Communications Office', 1),
((SELECT id FROM divisions WHERE division_number = 1), 'Personnel', 'Personnel Management', 2);

-- Division 2 - Marketing
INSERT INTO departments (division_id, name, description, sort_order) VALUES
((SELECT id FROM divisions WHERE division_number = 2), 'Ventas', 'Sales Department', 1),
((SELECT id FROM divisions WHERE division_number = 2), 'Marketing', 'Marketing Department', 2);

-- Division 3 - Finance
INSERT INTO departments (division_id, name, description, sort_order) VALUES
((SELECT id FROM divisions WHERE division_number = 3), 'Tesoreria', 'Treasury', 1),
((SELECT id FROM divisions WHERE division_number = 3), 'Contabilidad', 'Accounting', 2);

-- Division 4 - Production
INSERT INTO departments (division_id, name, description, sort_order) VALUES
((SELECT id FROM divisions WHERE division_number = 4), 'Neck Label', 'Neck Label Production', 1),
((SELECT id FROM divisions WHERE division_number = 4), 'Impresion', 'Printing Department', 2),
((SELECT id FROM divisions WHERE division_number = 4), 'Empaque', 'Packaging Department', 3);

-- Division 5 - Quality
INSERT INTO departments (division_id, name, description, sort_order) VALUES
((SELECT id FROM divisions WHERE division_number = 5), 'Control de Calidad', 'Quality Control', 1),
((SELECT id FROM divisions WHERE division_number = 5), 'Mejora Continua', 'Continuous Improvement', 2);

-- Division 6 - Logistics
INSERT INTO departments (division_id, name, description, sort_order) VALUES
((SELECT id FROM divisions WHERE division_number = 6), 'Almacen', 'Warehouse', 1),
((SELECT id FROM divisions WHERE division_number = 6), 'Envios', 'Shipping', 2);

-- Division 7 - Executive
INSERT INTO departments (division_id, name, description, sort_order) VALUES
((SELECT id FROM divisions WHERE division_number = 7), 'Direccion General', 'General Management', 1),
((SELECT id FROM divisions WHERE division_number = 7), 'Administracion', 'Administration', 2);

-- Insert Sections for Production
INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Celula 1', 'Cell 1 - Neck Label Production', 'neck_label', 1
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Neck Label';

INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Celula 2', 'Cell 2 - Neck Label Production', 'neck_label', 2
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Neck Label';

INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Celula 3', 'Cell 3 - Neck Label Production', 'neck_label', 3
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Neck Label';

INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Celula 4', 'Cell 4 - Neck Label Production', 'neck_label', 4
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Neck Label';

INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Celula 5', 'Cell 5 - Neck Label Production', 'neck_label', 5
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Neck Label';

INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Celula 6', 'Cell 6 - Neck Label Production', 'neck_label', 6
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Neck Label';

INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Celula 7', 'Cell 7 - Neck Label Production', 'neck_label', 7
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Neck Label';

-- Impresion sections (14 Celulas)
INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Pulpo 1', 'Printing Station 1', 'impresion', 1
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Impresion';

INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Pulpo 2', 'Printing Station 2', 'impresion', 2
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Impresion';

INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Pulpo 3', 'Printing Station 3', 'impresion', 3
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Impresion';

INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Pulpo 4', 'Printing Station 4', 'impresion', 4
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Impresion';

-- Empaque sections
INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Linea Empaque 1', 'Packaging Line 1', 'empaque', 1
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Empaque';

INSERT INTO sections (department_id, name, description, section_type, sort_order)
SELECT d.id, 'Linea Empaque 2', 'Packaging Line 2', 'empaque', 2
FROM departments d JOIN divisions div ON d.division_id = div.id
WHERE div.division_number = 4 AND d.name = 'Empaque';

-- Insert People from the Excel data
INSERT INTO people (name, email, status) VALUES
('ANGEL', 'angel@prosper.com', 'active'),
('RAMON', 'ramon@prosper.com', 'active'),
('SERGIO', 'sergio@prosper.com', 'active'),
('CARLOS ONTIVEROS', 'carlos.ontiveros@prosper.com', 'active'),
('LAURA PEREDA', 'laura.pereda@prosper.com', 'active'),
('JAIME', 'jaime@prosper.com', 'active'),
('PASCUAL', 'pascual@prosper.com', 'active'),
('MARITZA', 'maritza@prosper.com', 'active'),
('MICHELLE', 'michelle@prosper.com', 'active'),
('ADRIANA', 'adriana@prosper.com', 'active'),
('LEIDY', 'leidy@prosper.com', 'active');

-- Insert Executive Posts
INSERT INTO posts (division_id, title, description, is_executive, sort_order)
SELECT id, 'Director Ejecutivo', 'Executive Director - Overall leadership', true, 1
FROM divisions WHERE division_number = 7;

INSERT INTO posts (division_id, title, description, is_executive, sort_order)
SELECT id, 'Delegado', 'Delegate', true, 2
FROM divisions WHERE division_number = 7;

INSERT INTO posts (division_id, title, description, is_executive, sort_order)
SELECT id, 'Director Administrativo', 'Administrative Director', true, 3
FROM divisions WHERE division_number = 7;

INSERT INTO posts (division_id, title, description, is_executive, sort_order)
SELECT id, 'Exec Esto', 'Executive Esto', true, 4
FROM divisions WHERE division_number = 7;

INSERT INTO posts (division_id, title, description, is_executive, sort_order)
SELECT id, 'Org Officer', 'Organization Officer', true, 5
FROM divisions WHERE division_number = 7;

INSERT INTO posts (division_id, title, description, is_executive, sort_order)
SELECT id, 'Director Operativo', 'Operations Director', true, 6
FROM divisions WHERE division_number = 7;

-- Insert Division Manager Posts
INSERT INTO posts (division_id, title, description, is_executive, sort_order)
SELECT id, 'Gerente de Division', 'Division Manager', false, 1
FROM divisions WHERE division_number IN (1, 2, 3, 4, 5, 6);

-- Insert Department Head Posts
INSERT INTO posts (department_id, division_id, title, description, is_executive, sort_order)
SELECT d.id, d.division_id, 'Jefe de Departamento', 'Department Head', false, 1
FROM departments d;

-- Insert Production Posts
INSERT INTO posts (section_id, department_id, division_id, title, description, is_executive, sort_order)
SELECT s.id, s.department_id, d.division_id, 'Operador', 'Operator', false, 1
FROM sections s
JOIN departments d ON s.department_id = d.id
WHERE s.section_type IN ('neck_label', 'impresion');

INSERT INTO posts (section_id, department_id, division_id, title, description, is_executive, sort_order)
SELECT s.id, s.department_id, d.division_id, 'Metedor', 'Feeder', false, 2
FROM sections s
JOIN departments d ON s.department_id = d.id
WHERE s.section_type IN ('neck_label', 'impresion');

INSERT INTO posts (section_id, department_id, division_id, title, description, is_executive, sort_order)
SELECT s.id, s.department_id, d.division_id, 'Sacador', 'Extractor', false, 3
FROM sections s
JOIN departments d ON s.department_id = d.id
WHERE s.section_type IN ('neck_label', 'impresion');

-- Assign people to executive posts
INSERT INTO post_assignments (post_id, person_id, is_primary)
SELECT p.id, pe.id, true
FROM posts p, people pe
WHERE p.title = 'Director Ejecutivo' AND pe.name = 'ANGEL';

INSERT INTO post_assignments (post_id, person_id, is_primary)
SELECT p.id, pe.id, true
FROM posts p, people pe
WHERE p.title = 'Delegado' AND pe.name = 'ANGEL';

INSERT INTO post_assignments (post_id, person_id, is_primary)
SELECT p.id, pe.id, true
FROM posts p, people pe
WHERE p.title = 'Director Administrativo' AND pe.name = 'RAMON';

INSERT INTO post_assignments (post_id, person_id, is_primary)
SELECT p.id, pe.id, true
FROM posts p, people pe
WHERE p.title = 'Exec Esto' AND pe.name = 'RAMON';

INSERT INTO post_assignments (post_id, person_id, is_primary)
SELECT p.id, pe.id, true
FROM posts p, people pe
WHERE p.title = 'Org Officer' AND pe.name = 'SERGIO';

INSERT INTO post_assignments (post_id, person_id, is_primary)
SELECT p.id, pe.id, true
FROM posts p, people pe
WHERE p.title = 'Director Operativo' AND pe.name = 'ANGEL';

-- Assign division managers
INSERT INTO post_assignments (post_id, person_id, is_primary)
SELECT p.id, pe.id, true
FROM posts p
JOIN divisions d ON p.division_id = d.id
JOIN people pe ON pe.name = 'RAMON'
WHERE p.title = 'Gerente de Division' AND d.division_number = 1;

INSERT INTO post_assignments (post_id, person_id, is_primary)
SELECT p.id, pe.id, true
FROM posts p
JOIN divisions d ON p.division_id = d.id
JOIN people pe ON pe.name = 'CARLOS ONTIVEROS'
WHERE p.title = 'Gerente de Division' AND d.division_number = 2;

INSERT INTO post_assignments (post_id, person_id, is_primary)
SELECT p.id, pe.id, true
FROM posts p
JOIN divisions d ON p.division_id = d.id
JOIN people pe ON pe.name = 'LAURA PEREDA'
WHERE p.title = 'Gerente de Division' AND d.division_number = 3;

INSERT INTO post_assignments (post_id, person_id, is_primary)
SELECT p.id, pe.id, true
FROM posts p
JOIN divisions d ON p.division_id = d.id
JOIN people pe ON pe.name = 'JAIME'
WHERE p.title = 'Gerente de Division' AND d.division_number = 4;

INSERT INTO post_assignments (post_id, person_id, is_primary)
SELECT p.id, pe.id, true
FROM posts p
JOIN divisions d ON p.division_id = d.id
JOIN people pe ON pe.name = 'MARITZA'
WHERE p.title = 'Gerente de Division' AND d.division_number = 5;

INSERT INTO post_assignments (post_id, person_id, is_primary)
SELECT p.id, pe.id, true
FROM posts p
JOIN divisions d ON p.division_id = d.id
JOIN people pe ON pe.name = 'MICHELLE'
WHERE p.title = 'Gerente de Division' AND d.division_number = 6;

-- Insert sample KPIs
INSERT INTO kpis (name, description, unit, target_value, warning_threshold, critical_threshold, higher_is_better) VALUES
('Production Output', 'Daily production units', 'number', 1000, 800, 600, true),
('Quality Rate', 'Percentage of products passing quality control', 'percentage', 98, 95, 90, true),
('On-Time Delivery', 'Percentage of orders delivered on time', 'percentage', 95, 90, 85, true),
('Employee Attendance', 'Percentage of scheduled employees present', 'percentage', 98, 95, 90, true),
('Defect Rate', 'Percentage of defective products', 'percentage', 2, 5, 10, false),
('Order Fulfillment Time', 'Average hours to fulfill an order', 'hours', 24, 36, 48, false),
('Revenue', 'Monthly revenue in pesos', 'currency', 1000000, 800000, 600000, true),
('Inventory Turnover', 'Number of times inventory is sold per month', 'number', 4, 3, 2, true);

-- Assign KPIs to divisions
INSERT INTO kpi_assignments (kpi_id, division_id)
SELECT k.id, d.id
FROM kpis k, divisions d
WHERE k.name = 'Production Output' AND d.division_number = 4;

INSERT INTO kpi_assignments (kpi_id, division_id)
SELECT k.id, d.id
FROM kpis k, divisions d
WHERE k.name = 'Quality Rate' AND d.division_number = 5;

INSERT INTO kpi_assignments (kpi_id, division_id)
SELECT k.id, d.id
FROM kpis k, divisions d
WHERE k.name = 'On-Time Delivery' AND d.division_number = 6;

INSERT INTO kpi_assignments (kpi_id, division_id)
SELECT k.id, d.id
FROM kpis k, divisions d
WHERE k.name = 'Revenue' AND d.division_number = 3;

-- Insert some sample KPI values
INSERT INTO kpi_values (kpi_assignment_id, value, period_start, period_end, notes)
SELECT ka.id, 950, '2024-01-01', '2024-01-31', 'January production'
FROM kpi_assignments ka
JOIN kpis k ON ka.kpi_id = k.id
WHERE k.name = 'Production Output';

INSERT INTO kpi_values (kpi_assignment_id, value, period_start, period_end, notes)
SELECT ka.id, 1020, '2024-02-01', '2024-02-29', 'February production'
FROM kpi_assignments ka
JOIN kpis k ON ka.kpi_id = k.id
WHERE k.name = 'Production Output';

INSERT INTO kpi_values (kpi_assignment_id, value, period_start, period_end, notes)
SELECT ka.id, 97.5, '2024-01-01', '2024-01-31', 'January quality'
FROM kpi_assignments ka
JOIN kpis k ON ka.kpi_id = k.id
WHERE k.name = 'Quality Rate';

INSERT INTO kpi_values (kpi_assignment_id, value, period_start, period_end, notes)
SELECT ka.id, 98.2, '2024-02-01', '2024-02-29', 'February quality'
FROM kpi_assignments ka
JOIN kpis k ON ka.kpi_id = k.id
WHERE k.name = 'Quality Rate';
