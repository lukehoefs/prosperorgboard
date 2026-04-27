-- Clear existing data in correct order (respecting foreign keys)
DELETE FROM kpi_values;
DELETE FROM kpi_assignments;
DELETE FROM kpis;
DELETE FROM post_assignments;
DELETE FROM posts;
DELETE FROM sections;
DELETE FROM departments;
DELETE FROM divisions;
DELETE FROM people;

-- Insert Divisions (7 divisions from the org chart)
INSERT INTO divisions (id, name, division_number, color, description) VALUES
  ('d1000000-0000-0000-0000-000000000001', 'Division 1 - Executive', 1, '#1E5BFF', 'Executive Division'),
  ('d1000000-0000-0000-0000-000000000002', 'Division 2 - Dissemination (Comunicación)', 2, '#10B981', 'Communication & Dissemination'),
  ('d1000000-0000-0000-0000-000000000003', 'Division 3 - Treasury (Tesorería)', 3, '#F59E0B', 'Treasury & Finance'),
  ('d1000000-0000-0000-0000-000000000004', 'Division 4 - Production (Producción)', 4, '#EF4444', 'Production Division'),
  ('d1000000-0000-0000-0000-000000000005', 'Division 5 - Qualifications (Cualificaciones)', 5, '#8B5CF6', 'Qualifications & Training'),
  ('d1000000-0000-0000-0000-000000000006', 'Division 6 - Public (Público)', 6, '#EC4899', 'Public Relations'),
  ('d1000000-0000-0000-0000-000000000007', 'Division 7 - Establishment (Officer)', 7, '#06B6D4', 'Establishment Officer');

-- Insert Departments
INSERT INTO departments (id, name, division_id, description) VALUES
  -- Division 1 - Executive
  ('dp100000-0000-0000-0000-000000000001', 'Office of LRH (CEO)', 'd1000000-0000-0000-0000-000000000001', 'Chief Executive Office'),
  ('dp100000-0000-0000-0000-000000000002', 'Office of the ED', 'd1000000-0000-0000-0000-000000000001', 'Executive Director Office'),
  
  -- Division 2 - Dissemination
  ('dp200000-0000-0000-0000-000000000001', 'Dept 2A - Dissemination Aids', 'd1000000-0000-0000-0000-000000000002', 'Dissemination Aids Department'),
  ('dp200000-0000-0000-0000-000000000002', 'Dept 2B - Publications', 'd1000000-0000-0000-0000-000000000002', 'Publications Department'),
  ('dp200000-0000-0000-0000-000000000003', 'Dept 2C - Registration', 'd1000000-0000-0000-0000-000000000002', 'Registration Department'),
  
  -- Division 3 - Treasury
  ('dp300000-0000-0000-0000-000000000001', 'Dept 3A - Income', 'd1000000-0000-0000-0000-000000000003', 'Income Department'),
  ('dp300000-0000-0000-0000-000000000002', 'Dept 3B - Disbursement', 'd1000000-0000-0000-0000-000000000003', 'Disbursement Department'),
  ('dp300000-0000-0000-0000-000000000003', 'Dept 3C - Records, Assets & Materiales', 'd1000000-0000-0000-0000-000000000003', 'Records, Assets & Materials'),
  
  -- Division 4 - Production
  ('dp400000-0000-0000-0000-000000000001', 'Dept 4A - Technical Services', 'd1000000-0000-0000-0000-000000000004', 'Technical Services'),
  ('dp400000-0000-0000-0000-000000000002', 'Dept 4B - Production (Cuello)', 'd1000000-0000-0000-0000-000000000004', 'Neck Label Production'),
  ('dp400000-0000-0000-0000-000000000003', 'Dept 4C - Producción Impresión', 'd1000000-0000-0000-0000-000000000004', 'Printing Production'),
  ('dp400000-0000-0000-0000-000000000004', 'Dept 4D - Producción Corte', 'd1000000-0000-0000-0000-000000000004', 'Cutting Production'),
  ('dp400000-0000-0000-0000-000000000005', 'Dept 4E - Producción Empaque', 'd1000000-0000-0000-0000-000000000004', 'Packaging Production'),
  ('dp400000-0000-0000-0000-000000000006', 'Dept 4F - Calidad', 'd1000000-0000-0000-0000-000000000004', 'Quality Control'),
  
  -- Division 5 - Qualifications
  ('dp500000-0000-0000-0000-000000000001', 'Dept 5A - Inspections & Reports', 'd1000000-0000-0000-0000-000000000005', 'Inspections & Reports'),
  ('dp500000-0000-0000-0000-000000000002', 'Dept 5B - Qualifications', 'd1000000-0000-0000-0000-000000000005', 'Qualifications'),
  ('dp500000-0000-0000-0000-000000000003', 'Dept 5C - Certificates & Awards', 'd1000000-0000-0000-0000-000000000005', 'Certificates & Awards'),
  
  -- Division 6 - Public
  ('dp600000-0000-0000-0000-000000000001', 'Dept 6A - Routing & Personnel', 'd1000000-0000-0000-0000-000000000006', 'Routing & Personnel'),
  ('dp600000-0000-0000-0000-000000000002', 'Dept 6B - Success & Comunicaciones', 'd1000000-0000-0000-0000-000000000006', 'Success & Communications'),
  ('dp600000-0000-0000-0000-000000000003', 'Dept 6C - Field Staff Members', 'd1000000-0000-0000-0000-000000000006', 'Field Staff Members'),
  
  -- Division 7 - Establishment
  ('dp700000-0000-0000-0000-000000000001', 'Dept 7A - Esto & HCO Area Sec', 'd1000000-0000-0000-0000-000000000007', 'Establishment & HCO Area'),
  ('dp700000-0000-0000-0000-000000000002', 'Dept 7B - HCO (Communicaciones)', 'd1000000-0000-0000-0000-000000000007', 'HCO Communications'),
  ('dp700000-0000-0000-0000-000000000003', 'Dept 7C - Ethics & Justice', 'd1000000-0000-0000-0000-000000000007', 'Ethics & Justice');

-- Insert Sections (Production areas from the CSV)
INSERT INTO sections (id, name, department_id, description) VALUES
  -- Neck Label Cells (Celdas Cuello 1-14)
  ('sc400001-0000-0000-0000-000000000001', 'Celda Cuello 1', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 1'),
  ('sc400001-0000-0000-0000-000000000002', 'Celda Cuello 2', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 2'),
  ('sc400001-0000-0000-0000-000000000003', 'Celda Cuello 3', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 3'),
  ('sc400001-0000-0000-0000-000000000004', 'Celda Cuello 4', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 4'),
  ('sc400001-0000-0000-0000-000000000005', 'Celda Cuello 5', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 5'),
  ('sc400001-0000-0000-0000-000000000006', 'Celda Cuello 6', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 6'),
  ('sc400001-0000-0000-0000-000000000007', 'Celda Cuello 7', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 7'),
  ('sc400001-0000-0000-0000-000000000008', 'Celda Cuello 8', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 8'),
  ('sc400001-0000-0000-0000-000000000009', 'Celda Cuello 9', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 9'),
  ('sc400001-0000-0000-0000-000000000010', 'Celda Cuello 10', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 10'),
  ('sc400001-0000-0000-0000-000000000011', 'Celda Cuello 11', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 11'),
  ('sc400001-0000-0000-0000-000000000012', 'Celda Cuello 12', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 12'),
  ('sc400001-0000-0000-0000-000000000013', 'Celda Cuello 13', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 13'),
  ('sc400001-0000-0000-0000-000000000014', 'Celda Cuello 14', 'dp400000-0000-0000-0000-000000000002', 'Neck Label Cell 14'),
  
  -- Impresion Cells (Celdas Impresión 1-14)
  ('sc400002-0000-0000-0000-000000000001', 'Celda Impresión 1', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 1'),
  ('sc400002-0000-0000-0000-000000000002', 'Celda Impresión 2', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 2'),
  ('sc400002-0000-0000-0000-000000000003', 'Celda Impresión 3', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 3'),
  ('sc400002-0000-0000-0000-000000000004', 'Celda Impresión 4', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 4'),
  ('sc400002-0000-0000-0000-000000000005', 'Celda Impresión 5', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 5'),
  ('sc400002-0000-0000-0000-000000000006', 'Celda Impresión 6', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 6'),
  ('sc400002-0000-0000-0000-000000000007', 'Celda Impresión 7', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 7'),
  ('sc400002-0000-0000-0000-000000000008', 'Celda Impresión 8', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 8'),
  ('sc400002-0000-0000-0000-000000000009', 'Celda Impresión 9', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 9'),
  ('sc400002-0000-0000-0000-000000000010', 'Celda Impresión 10', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 10'),
  ('sc400002-0000-0000-0000-000000000011', 'Celda Impresión 11', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 11'),
  ('sc400002-0000-0000-0000-000000000012', 'Celda Impresión 12', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 12'),
  ('sc400002-0000-0000-0000-000000000013', 'Celda Impresión 13', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 13'),
  ('sc400002-0000-0000-0000-000000000014', 'Celda Impresión 14', 'dp400000-0000-0000-0000-000000000003', 'Printing Cell 14'),
  
  -- Corte Stations
  ('sc400003-0000-0000-0000-000000000001', 'Corte Station 1', 'dp400000-0000-0000-0000-000000000004', 'Cutting Station 1'),
  ('sc400003-0000-0000-0000-000000000002', 'Corte Station 2', 'dp400000-0000-0000-0000-000000000004', 'Cutting Station 2'),
  ('sc400003-0000-0000-0000-000000000003', 'Corte Station 3', 'dp400000-0000-0000-0000-000000000004', 'Cutting Station 3'),
  ('sc400003-0000-0000-0000-000000000004', 'Corte Station 4', 'dp400000-0000-0000-0000-000000000004', 'Cutting Station 4'),
  
  -- Empaque Lines
  ('sc400004-0000-0000-0000-000000000001', 'Empaque Line 1', 'dp400000-0000-0000-0000-000000000005', 'Packaging Line 1'),
  ('sc400004-0000-0000-0000-000000000002', 'Empaque Line 2', 'dp400000-0000-0000-0000-000000000005', 'Packaging Line 2'),
  ('sc400004-0000-0000-0000-000000000003', 'Empaque Line 3', 'dp400000-0000-0000-0000-000000000005', 'Packaging Line 3'),
  ('sc400004-0000-0000-0000-000000000004', 'Empaque Line 4', 'dp400000-0000-0000-0000-000000000005', 'Packaging Line 4'),
  
  -- Almacen Areas
  ('sc300001-0000-0000-0000-000000000001', 'Almacén Materia Prima', 'dp300000-0000-0000-0000-000000000003', 'Raw Materials Warehouse'),
  ('sc300001-0000-0000-0000-000000000002', 'Almacén Producto Terminado', 'dp300000-0000-0000-0000-000000000003', 'Finished Goods Warehouse'),
  
  -- Quality Control
  ('sc400005-0000-0000-0000-000000000001', 'Calidad Entrada', 'dp400000-0000-0000-0000-000000000006', 'Incoming Quality'),
  ('sc400005-0000-0000-0000-000000000002', 'Calidad Proceso', 'dp400000-0000-0000-0000-000000000006', 'Process Quality'),
  ('sc400005-0000-0000-0000-000000000003', 'Calidad Final', 'dp400000-0000-0000-0000-000000000006', 'Final Quality');

-- Insert People (from the CSV data)
INSERT INTO people (id, name, email, phone, status) VALUES
  -- Executive
  ('pe000000-0000-0000-0000-000000000001', 'YAMIL', 'yamil@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000002', 'ANGEL', 'angel@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000003', 'FABIAN', 'fabian@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000004', 'LUKE', 'luke@prosper.com', NULL, 'active'),
  
  -- Division 2 - Dissemination
  ('pe000000-0000-0000-0000-000000000005', 'ELVIA', 'elvia@prosper.com', NULL, 'active'),
  
  -- Division 3 - Treasury
  ('pe000000-0000-0000-0000-000000000006', 'LAURA PEREDA', 'laura.pereda@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000007', 'RAQUEL', 'raquel@prosper.com', NULL, 'active'),
  
  -- Division 4 - Production Management
  ('pe000000-0000-0000-0000-000000000008', 'RAMON', 'ramon@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000009', 'SERGIO', 'sergio@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000010', 'CARLOS ONTIVEROS', 'carlos.ontiveros@prosper.com', NULL, 'active'),
  
  -- Division 4 - Production Supervisors
  ('pe000000-0000-0000-0000-000000000011', 'JAIME', 'jaime@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000012', 'PASCUAL', 'pascual@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000013', 'MARITZA', 'maritza@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000014', 'MICHELLE', 'michelle@prosper.com', NULL, 'active'),
  
  -- Production Workers - Cuello
  ('pe000000-0000-0000-0000-000000000015', 'ADRIANA', 'adriana@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000016', 'LEIDY', 'leidy@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000017', 'GUADALUPE', 'guadalupe@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000018', 'MARIA', 'maria@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000019', 'ROSA', 'rosa@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000020', 'ELENA', 'elena@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000021', 'CARMEN', 'carmen@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000022', 'JOSEFINA', 'josefina@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000023', 'PATRICIA', 'patricia@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000024', 'ANA', 'ana@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000025', 'LUCIA', 'lucia@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000026', 'TERESA', 'teresa@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000027', 'ISABEL', 'isabel@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000028', 'SOFIA', 'sofia@prosper.com', NULL, 'active'),
  
  -- Production Workers - Impresion
  ('pe000000-0000-0000-0000-000000000029', 'PEDRO', 'pedro@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000030', 'JUAN', 'juan@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000031', 'MIGUEL', 'miguel@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000032', 'JOSE', 'jose@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000033', 'DAVID', 'david@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000034', 'LUIS', 'luis@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000035', 'JORGE', 'jorge@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000036', 'RICARDO', 'ricardo@prosper.com', NULL, 'active'),
  
  -- Production Workers - Corte & Empaque
  ('pe000000-0000-0000-0000-000000000037', 'FERNANDO', 'fernando@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000038', 'ARTURO', 'arturo@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000039', 'MANUEL', 'manuel@prosper.com', NULL, 'active'),
  ('pe000000-0000-0000-0000-000000000040', 'ROBERTO', 'roberto@prosper.com', NULL, 'active');

-- Insert Posts
INSERT INTO posts (id, title, department_id, section_id, description, is_executive) VALUES
  -- Executive Posts
  ('po000000-0000-0000-0000-000000000001', 'CEO / LRH Representative', 'dp100000-0000-0000-0000-000000000001', NULL, 'Chief Executive Officer', true),
  ('po000000-0000-0000-0000-000000000002', 'Executive Director', 'dp100000-0000-0000-0000-000000000002', NULL, 'Executive Director', true),
  ('po000000-0000-0000-0000-000000000003', 'HCO Executive Secretary', 'dp100000-0000-0000-0000-000000000002', NULL, 'HCO Executive Secretary', true),
  ('po000000-0000-0000-0000-000000000004', 'Organization Executive Secretary', 'dp100000-0000-0000-0000-000000000002', NULL, 'Org Executive Secretary', true),
  
  -- Division 2 Posts
  ('po000000-0000-0000-0000-000000000005', 'Dir Dissemination Aids', 'dp200000-0000-0000-0000-000000000001', NULL, 'Director of Dissemination Aids', false),
  ('po000000-0000-0000-0000-000000000006', 'Dir Publications', 'dp200000-0000-0000-0000-000000000002', NULL, 'Director of Publications', false),
  ('po000000-0000-0000-0000-000000000007', 'Dir Registration', 'dp200000-0000-0000-0000-000000000003', NULL, 'Director of Registration', false),
  
  -- Division 3 Posts
  ('po000000-0000-0000-0000-000000000008', 'Dir Income', 'dp300000-0000-0000-0000-000000000001', NULL, 'Director of Income', false),
  ('po000000-0000-0000-0000-000000000009', 'Dir Disbursement', 'dp300000-0000-0000-0000-000000000002', NULL, 'Director of Disbursement', false),
  ('po000000-0000-0000-0000-000000000010', 'Dir Records & Assets', 'dp300000-0000-0000-0000-000000000003', NULL, 'Director of Records & Assets', false),
  ('po000000-0000-0000-0000-000000000011', 'Almacén Manager', 'dp300000-0000-0000-0000-000000000003', 'sc300001-0000-0000-0000-000000000001', 'Warehouse Manager', false),
  
  -- Division 4 Posts - Management
  ('po000000-0000-0000-0000-000000000012', 'Dir Technical Services', 'dp400000-0000-0000-0000-000000000001', NULL, 'Director of Technical Services', false),
  ('po000000-0000-0000-0000-000000000013', 'Dir Production Cuello', 'dp400000-0000-0000-0000-000000000002', NULL, 'Director of Neck Label Production', false),
  ('po000000-0000-0000-0000-000000000014', 'Dir Production Impresión', 'dp400000-0000-0000-0000-000000000003', NULL, 'Director of Printing Production', false),
  ('po000000-0000-0000-0000-000000000015', 'Dir Production Corte', 'dp400000-0000-0000-0000-000000000004', NULL, 'Director of Cutting Production', false),
  ('po000000-0000-0000-0000-000000000016', 'Dir Production Empaque', 'dp400000-0000-0000-0000-000000000005', NULL, 'Director of Packaging Production', false),
  ('po000000-0000-0000-0000-000000000017', 'Dir Calidad', 'dp400000-0000-0000-0000-000000000006', NULL, 'Director of Quality', false),
  
  -- Division 4 Posts - Supervisors
  ('po000000-0000-0000-0000-000000000018', 'Supervisor Cuello', 'dp400000-0000-0000-0000-000000000002', NULL, 'Neck Label Supervisor', false),
  ('po000000-0000-0000-0000-000000000019', 'Supervisor Impresión', 'dp400000-0000-0000-0000-000000000003', NULL, 'Printing Supervisor', false),
  ('po000000-0000-0000-0000-000000000020', 'Supervisor Corte', 'dp400000-0000-0000-0000-000000000004', NULL, 'Cutting Supervisor', false),
  ('po000000-0000-0000-0000-000000000021', 'Supervisor Empaque', 'dp400000-0000-0000-0000-000000000005', NULL, 'Packaging Supervisor', false),
  
  -- Division 4 Posts - Cell Operators (Cuello)
  ('po000000-0000-0000-0000-000000000022', 'Operador Celda Cuello 1', 'dp400000-0000-0000-0000-000000000002', 'sc400001-0000-0000-0000-000000000001', 'Cell 1 Operator', false),
  ('po000000-0000-0000-0000-000000000023', 'Operador Celda Cuello 2', 'dp400000-0000-0000-0000-000000000002', 'sc400001-0000-0000-0000-000000000002', 'Cell 2 Operator', false),
  ('po000000-0000-0000-0000-000000000024', 'Operador Celda Cuello 3', 'dp400000-0000-0000-0000-000000000002', 'sc400001-0000-0000-0000-000000000003', 'Cell 3 Operator', false),
  ('po000000-0000-0000-0000-000000000025', 'Operador Celda Cuello 4', 'dp400000-0000-0000-0000-000000000002', 'sc400001-0000-0000-0000-000000000004', 'Cell 4 Operator', false),
  ('po000000-0000-0000-0000-000000000026', 'Operador Celda Cuello 5', 'dp400000-0000-0000-0000-000000000002', 'sc400001-0000-0000-0000-000000000005', 'Cell 5 Operator', false),
  ('po000000-0000-0000-0000-000000000027', 'Operador Celda Cuello 6', 'dp400000-0000-0000-0000-000000000002', 'sc400001-0000-0000-0000-000000000006', 'Cell 6 Operator', false),
  ('po000000-0000-0000-0000-000000000028', 'Operador Celda Cuello 7', 'dp400000-0000-0000-0000-000000000002', 'sc400001-0000-0000-0000-000000000007', 'Cell 7 Operator', false),
  
  -- Division 4 Posts - Cell Operators (Impresion)
  ('po000000-0000-0000-0000-000000000029', 'Operador Celda Impresión 1', 'dp400000-0000-0000-0000-000000000003', 'sc400002-0000-0000-0000-000000000001', 'Print Cell 1 Operator', false),
  ('po000000-0000-0000-0000-000000000030', 'Operador Celda Impresión 2', 'dp400000-0000-0000-0000-000000000003', 'sc400002-0000-0000-0000-000000000002', 'Print Cell 2 Operator', false),
  ('po000000-0000-0000-0000-000000000031', 'Operador Celda Impresión 3', 'dp400000-0000-0000-0000-000000000003', 'sc400002-0000-0000-0000-000000000003', 'Print Cell 3 Operator', false),
  ('po000000-0000-0000-0000-000000000032', 'Operador Celda Impresión 4', 'dp400000-0000-0000-0000-000000000003', 'sc400002-0000-0000-0000-000000000004', 'Print Cell 4 Operator', false),
  
  -- Division 4 Posts - Corte Operators
  ('po000000-0000-0000-0000-000000000033', 'Operador Corte 1', 'dp400000-0000-0000-0000-000000000004', 'sc400003-0000-0000-0000-000000000001', 'Cutting Operator 1', false),
  ('po000000-0000-0000-0000-000000000034', 'Operador Corte 2', 'dp400000-0000-0000-0000-000000000004', 'sc400003-0000-0000-0000-000000000002', 'Cutting Operator 2', false),
  
  -- Division 4 Posts - Empaque Operators
  ('po000000-0000-0000-0000-000000000035', 'Operador Empaque 1', 'dp400000-0000-0000-0000-000000000005', 'sc400004-0000-0000-0000-000000000001', 'Packaging Operator 1', false),
  ('po000000-0000-0000-0000-000000000036', 'Operador Empaque 2', 'dp400000-0000-0000-0000-000000000005', 'sc400004-0000-0000-0000-000000000002', 'Packaging Operator 2', false),
  
  -- Division 4 Posts - Quality
  ('po000000-0000-0000-0000-000000000037', 'Inspector Calidad Entrada', 'dp400000-0000-0000-0000-000000000006', 'sc400005-0000-0000-0000-000000000001', 'Incoming Quality Inspector', false),
  ('po000000-0000-0000-0000-000000000038', 'Inspector Calidad Proceso', 'dp400000-0000-0000-0000-000000000006', 'sc400005-0000-0000-0000-000000000002', 'Process Quality Inspector', false),
  
  -- Division 5 Posts
  ('po000000-0000-0000-0000-000000000039', 'Dir Inspections', 'dp500000-0000-0000-0000-000000000001', NULL, 'Director of Inspections', false),
  ('po000000-0000-0000-0000-000000000040', 'Dir Qualifications', 'dp500000-0000-0000-0000-000000000002', NULL, 'Director of Qualifications', false),
  
  -- Division 6 Posts
  ('po000000-0000-0000-0000-000000000041', 'Dir Routing & Personnel', 'dp600000-0000-0000-0000-000000000001', NULL, 'Director of Routing & Personnel', false),
  ('po000000-0000-0000-0000-000000000042', 'Dir Success', 'dp600000-0000-0000-0000-000000000002', NULL, 'Director of Success', false),
  
  -- Division 7 Posts
  ('po000000-0000-0000-0000-000000000043', 'Dir Establishment', 'dp700000-0000-0000-0000-000000000001', NULL, 'Director of Establishment', false),
  ('po000000-0000-0000-0000-000000000044', 'Dir HCO Communications', 'dp700000-0000-0000-0000-000000000002', NULL, 'Director of HCO Communications', false),
  ('po000000-0000-0000-0000-000000000045', 'Dir Ethics', 'dp700000-0000-0000-0000-000000000003', NULL, 'Director of Ethics', false);

-- Insert Post Assignments
INSERT INTO post_assignments (post_id, person_id, is_primary, start_date) VALUES
  -- Executive
  ('po000000-0000-0000-0000-000000000001', 'pe000000-0000-0000-0000-000000000001', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000002', 'pe000000-0000-0000-0000-000000000002', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000003', 'pe000000-0000-0000-0000-000000000003', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000004', 'pe000000-0000-0000-0000-000000000004', true, '2024-01-01'),
  
  -- Division 2
  ('po000000-0000-0000-0000-000000000005', 'pe000000-0000-0000-0000-000000000005', true, '2024-01-01'),
  
  -- Division 3
  ('po000000-0000-0000-0000-000000000008', 'pe000000-0000-0000-0000-000000000006', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000010', 'pe000000-0000-0000-0000-000000000007', true, '2024-01-01'),
  
  -- Division 4 - Management
  ('po000000-0000-0000-0000-000000000012', 'pe000000-0000-0000-0000-000000000008', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000013', 'pe000000-0000-0000-0000-000000000009', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000014', 'pe000000-0000-0000-0000-000000000010', true, '2024-01-01'),
  
  -- Division 4 - Supervisors
  ('po000000-0000-0000-0000-000000000018', 'pe000000-0000-0000-0000-000000000011', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000019', 'pe000000-0000-0000-0000-000000000012', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000020', 'pe000000-0000-0000-0000-000000000013', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000021', 'pe000000-0000-0000-0000-000000000014', true, '2024-01-01'),
  
  -- Division 4 - Cuello Operators
  ('po000000-0000-0000-0000-000000000022', 'pe000000-0000-0000-0000-000000000015', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000023', 'pe000000-0000-0000-0000-000000000016', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000024', 'pe000000-0000-0000-0000-000000000017', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000025', 'pe000000-0000-0000-0000-000000000018', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000026', 'pe000000-0000-0000-0000-000000000019', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000027', 'pe000000-0000-0000-0000-000000000020', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000028', 'pe000000-0000-0000-0000-000000000021', true, '2024-01-01'),
  
  -- Division 4 - Impresion Operators
  ('po000000-0000-0000-0000-000000000029', 'pe000000-0000-0000-0000-000000000029', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000030', 'pe000000-0000-0000-0000-000000000030', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000031', 'pe000000-0000-0000-0000-000000000031', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000032', 'pe000000-0000-0000-0000-000000000032', true, '2024-01-01'),
  
  -- Division 4 - Corte Operators
  ('po000000-0000-0000-0000-000000000033', 'pe000000-0000-0000-0000-000000000037', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000034', 'pe000000-0000-0000-0000-000000000038', true, '2024-01-01'),
  
  -- Division 4 - Empaque Operators
  ('po000000-0000-0000-0000-000000000035', 'pe000000-0000-0000-0000-000000000039', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000036', 'pe000000-0000-0000-0000-000000000040', true, '2024-01-01'),
  
  -- Division 4 - Quality
  ('po000000-0000-0000-0000-000000000037', 'pe000000-0000-0000-0000-000000000022', true, '2024-01-01'),
  ('po000000-0000-0000-0000-000000000038', 'pe000000-0000-0000-0000-000000000023', true, '2024-01-01');

-- Insert KPIs
INSERT INTO kpis (id, name, description, unit, target_value, warning_threshold, critical_threshold, frequency) VALUES
  ('kp000000-0000-0000-0000-000000000001', 'Production Output', 'Total units produced per day', 'units', 1000, 800, 600, 'daily'),
  ('kp000000-0000-0000-0000-000000000002', 'Quality Rate', 'Percentage of products passing QC', 'percent', 98, 95, 90, 'daily'),
  ('kp000000-0000-0000-0000-000000000003', 'On-Time Delivery', 'Orders delivered on schedule', 'percent', 95, 90, 85, 'weekly'),
  ('kp000000-0000-0000-0000-000000000004', 'Machine Uptime', 'Equipment operational percentage', 'percent', 95, 90, 80, 'daily'),
  ('kp000000-0000-0000-0000-000000000005', 'Waste Reduction', 'Material waste percentage', 'percent', 5, 8, 12, 'weekly'),
  ('kp000000-0000-0000-0000-000000000006', 'Cuello Cell Efficiency', 'Neck label cell efficiency', 'percent', 90, 85, 75, 'daily'),
  ('kp000000-0000-0000-0000-000000000007', 'Impresion Cell Efficiency', 'Printing cell efficiency', 'percent', 90, 85, 75, 'daily'),
  ('kp000000-0000-0000-0000-000000000008', 'Corte Output', 'Cutting station output', 'units', 500, 400, 300, 'daily'),
  ('kp000000-0000-0000-0000-000000000009', 'Empaque Output', 'Packaging line output', 'units', 800, 650, 500, 'daily'),
  ('kp000000-0000-0000-0000-000000000010', 'Employee Attendance', 'Staff attendance rate', 'percent', 98, 95, 90, 'weekly');

-- Assign KPIs to divisions/departments
INSERT INTO kpi_assignments (kpi_id, division_id, department_id, post_id) VALUES
  ('kp000000-0000-0000-0000-000000000001', 'd1000000-0000-0000-0000-000000000004', NULL, NULL),
  ('kp000000-0000-0000-0000-000000000002', 'd1000000-0000-0000-0000-000000000004', NULL, NULL),
  ('kp000000-0000-0000-0000-000000000003', 'd1000000-0000-0000-0000-000000000003', NULL, NULL),
  ('kp000000-0000-0000-0000-000000000004', 'd1000000-0000-0000-0000-000000000004', NULL, NULL),
  ('kp000000-0000-0000-0000-000000000005', 'd1000000-0000-0000-0000-000000000004', NULL, NULL),
  ('kp000000-0000-0000-0000-000000000006', NULL, 'dp400000-0000-0000-0000-000000000002', NULL),
  ('kp000000-0000-0000-0000-000000000007', NULL, 'dp400000-0000-0000-0000-000000000003', NULL),
  ('kp000000-0000-0000-0000-000000000008', NULL, 'dp400000-0000-0000-0000-000000000004', NULL),
  ('kp000000-0000-0000-0000-000000000009', NULL, 'dp400000-0000-0000-0000-000000000005', NULL),
  ('kp000000-0000-0000-0000-000000000010', 'd1000000-0000-0000-0000-000000000007', NULL, NULL);

-- Insert sample KPI values
INSERT INTO kpi_values (kpi_id, value, period_start, period_end, notes) VALUES
  ('kp000000-0000-0000-0000-000000000001', 950, '2024-01-01', '2024-01-01', 'Good production day'),
  ('kp000000-0000-0000-0000-000000000001', 1020, '2024-01-02', '2024-01-02', 'Above target'),
  ('kp000000-0000-0000-0000-000000000001', 880, '2024-01-03', '2024-01-03', 'Machine downtime'),
  ('kp000000-0000-0000-0000-000000000002', 97.5, '2024-01-01', '2024-01-01', NULL),
  ('kp000000-0000-0000-0000-000000000002', 98.2, '2024-01-02', '2024-01-02', NULL),
  ('kp000000-0000-0000-0000-000000000006', 88, '2024-01-01', '2024-01-01', NULL),
  ('kp000000-0000-0000-0000-000000000007', 91, '2024-01-01', '2024-01-01', NULL),
  ('kp000000-0000-0000-0000-000000000008', 520, '2024-01-01', '2024-01-01', NULL),
  ('kp000000-0000-0000-0000-000000000009', 780, '2024-01-01', '2024-01-01', NULL);
