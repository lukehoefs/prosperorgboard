-- Clear existing data and reseed with complete org chart data
DELETE FROM kpi_values;
DELETE FROM kpi_assignments;
DELETE FROM kpis;
DELETE FROM post_assignments;
DELETE FROM posts;
DELETE FROM sections;
DELETE FROM departments;
DELETE FROM divisions;
DELETE FROM people;

-- Insert Divisions (7 Divisions as per Scientology-style Org Board)
INSERT INTO divisions (id, number, name, color, description) VALUES
  (gen_random_uuid(), 7, 'Division 7 - Ejecutiva', '#0B1F3A', 'Executive Division - Overall management and direction'),
  (gen_random_uuid(), 1, 'Division 1 - Comunicaciones', '#1E5BFF', 'Communications Division - Personnel, communications, inspections'),
  (gen_random_uuid(), 2, 'Division 2 - Comercializacion', '#10B981', 'Dissemination Division - Marketing, publications, sales'),
  (gen_random_uuid(), 3, 'Division 3 - Finanzas', '#F59E0B', 'Treasury Division - Income, disbursements, records'),
  (gen_random_uuid(), 4, 'Division 4 - Produccion', '#EF4444', 'Technical Division - Production services and delivery'),
  (gen_random_uuid(), 5, 'Division 5 - Calidad', '#8B5CF6', 'Qualifications Division - Quality control and training'),
  (gen_random_uuid(), 6, 'Division 6 - Distribucion', '#EC4899', 'Public Division - Distribution and logistics');

-- Get division IDs for reference
DO $$
DECLARE
  div7_id UUID;
  div1_id UUID;
  div2_id UUID;
  div3_id UUID;
  div4_id UUID;
  div5_id UUID;
  div6_id UUID;
  
  -- Department IDs
  dept_owner_id UUID;
  dept_legal_id UUID;
  dept_exec_office_id UUID;
  dept_routing_id UUID;
  dept_comms_id UUID;
  dept_inspections_id UUID;
  dept_marketing_id UUID;
  dept_publications_id UUID;
  dept_sales_id UUID;
  dept_credit_id UUID;
  dept_disbursements_id UUID;
  dept_records_id UUID;
  dept_prod_services_id UUID;
  dept_pre_prod_id UUID;
  dept_production_id UUID;
  dept_validation_id UUID;
  dept_personnel_imp_id UUID;
  dept_correction_id UUID;
  dept_import_id UUID;
  dept_shipping_id UUID;
  dept_consolidation_id UUID;
  
  -- People IDs
  angel_id UUID;
  ramon_id UUID;
  sergio_id UUID;
  carlos_o_id UUID;
  yamil_id UUID;
  fabian_id UUID;
  luke_id UUID;
  elvia_id UUID;
  laura_id UUID;
  raquel_id UUID;
  jaime_id UUID;
  pascual_id UUID;
  maritza_id UUID;
  michelle_id UUID;
  bredi_id UUID;
  miguel_id UUID;
  gerardo_id UUID;
  carmen_id UUID;
  victor_id UUID;
  beatriz_id UUID;
  xochitl_id UUID;
  marco_id UUID;
  ruben_id UUID;
  hugo_id UUID;
  lily_id UUID;
  esteban_id UUID;
  raymundo_id UUID;
  carlos_f_id UUID;
  gema_id UUID;
  alejandro_id UUID;
  delfino_id UUID;
  oscar_id UUID;
  jose_luis_id UUID;
  adan_id UUID;
  ana_cristina_id UUID;
  juan_carlos_id UUID;
  david_id UUID;
  adriana_id UUID;
  leidy_id UUID;
  miguel_angel_id UUID;
  
BEGIN
  -- Get division IDs
  SELECT id INTO div7_id FROM divisions WHERE number = 7;
  SELECT id INTO div1_id FROM divisions WHERE number = 1;
  SELECT id INTO div2_id FROM divisions WHERE number = 2;
  SELECT id INTO div3_id FROM divisions WHERE number = 3;
  SELECT id INTO div4_id FROM divisions WHERE number = 4;
  SELECT id INTO div5_id FROM divisions WHERE number = 5;
  SELECT id INTO div6_id FROM divisions WHERE number = 6;

  -- Insert Departments
  -- Division 7 Departments (21, 20, 19)
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div7_id, 21, 'Oficina del Dueno') RETURNING id INTO dept_owner_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div7_id, 20, 'Asuntos Juridicos') RETURNING id INTO dept_legal_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div7_id, 19, 'Oficina del Director Ejecutivo') RETURNING id INTO dept_exec_office_id;

  -- Division 1 Departments (1, 2, 3)
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div1_id, 1, 'Enrutamiento y Personal') RETURNING id INTO dept_routing_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div1_id, 2, 'Comunicacion y Sistemas') RETURNING id INTO dept_comms_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div1_id, 3, 'Inspecciones e Informes') RETURNING id INTO dept_inspections_id;

  -- Division 2 Departments (4, 5, 6)
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div2_id, 4, 'Promocion y Marketing') RETURNING id INTO dept_marketing_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div2_id, 5, 'Publicaciones') RETURNING id INTO dept_publications_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div2_id, 6, 'Ventas') RETURNING id INTO dept_sales_id;

  -- Division 3 Departments (7, 8, 9)
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div3_id, 7, 'Credito y Cobranza') RETURNING id INTO dept_credit_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div3_id, 8, 'Egresos') RETURNING id INTO dept_disbursements_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div3_id, 9, 'Registros y Contabilidad') RETURNING id INTO dept_records_id;

  -- Division 4 Departments (10, 11, 12)
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div4_id, 10, 'Servicios de Produccion') RETURNING id INTO dept_prod_services_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div4_id, 11, 'Pre Produccion') RETURNING id INTO dept_pre_prod_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div4_id, 12, 'Produccion') RETURNING id INTO dept_production_id;

  -- Division 5 Departments (13, 14, 15)
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div5_id, 13, 'Validacion') RETURNING id INTO dept_validation_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div5_id, 14, 'Mejoramiento del Personal') RETURNING id INTO dept_personnel_imp_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div5_id, 15, 'Correccion y Seguimiento') RETURNING id INTO dept_correction_id;

  -- Division 6 Departments (16, 17, 18)
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div6_id, 16, 'Import/Export') RETURNING id INTO dept_import_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div6_id, 17, 'Envios') RETURNING id INTO dept_shipping_id;
  INSERT INTO departments (id, division_id, number, name) VALUES
    (gen_random_uuid(), div6_id, 18, 'Consolidacion y Entrega') RETURNING id INTO dept_consolidation_id;

  -- Insert People
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'ANGEL', 'angel@prosper.com', 'active') RETURNING id INTO angel_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'RAMON', 'ramon@prosper.com', 'active') RETURNING id INTO ramon_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'SERGIO', 'sergio@prosper.com', 'active') RETURNING id INTO sergio_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'CARLOS ONTIVEROS', 'carlos.ontiveros@prosper.com', 'active') RETURNING id INTO carlos_o_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'YAMIL', 'yamil@prosper.com', 'active') RETURNING id INTO yamil_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'FABIAN', 'fabian@prosper.com', 'active') RETURNING id INTO fabian_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'LUKE', 'luke@prosper.com', 'active') RETURNING id INTO luke_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'ELVIA', 'elvia@prosper.com', 'active') RETURNING id INTO elvia_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'LAURA PEREDA', 'laura.pereda@prosper.com', 'active') RETURNING id INTO laura_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'RAQUEL', 'raquel@prosper.com', 'active') RETURNING id INTO raquel_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'JAIME', 'jaime@prosper.com', 'active') RETURNING id INTO jaime_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'PASCUAL', 'pascual@prosper.com', 'active') RETURNING id INTO pascual_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'MARITZA', 'maritza@prosper.com', 'active') RETURNING id INTO maritza_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'MICHELLE', 'michelle@prosper.com', 'active') RETURNING id INTO michelle_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'BREDI', 'bredi@prosper.com', 'active') RETURNING id INTO bredi_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'MIGUEL', 'miguel@prosper.com', 'active') RETURNING id INTO miguel_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'GERARDO', 'gerardo@prosper.com', 'active') RETURNING id INTO gerardo_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'CARMEN', 'carmen@prosper.com', 'active') RETURNING id INTO carmen_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'VICTOR', 'victor@prosper.com', 'active') RETURNING id INTO victor_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'BEATRIZ', 'beatriz@prosper.com', 'active') RETURNING id INTO beatriz_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'XOCHITL', 'xochitl@prosper.com', 'active') RETURNING id INTO xochitl_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'MARCO ANTONIO', 'marco.antonio@prosper.com', 'active') RETURNING id INTO marco_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'RUBEN', 'ruben@prosper.com', 'active') RETURNING id INTO ruben_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'HUGO', 'hugo@prosper.com', 'active') RETURNING id INTO hugo_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'LILY', 'lily@prosper.com', 'active') RETURNING id INTO lily_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'ESTEBAN', 'esteban@prosper.com', 'active') RETURNING id INTO esteban_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'RAYMUNDO', 'raymundo@prosper.com', 'active') RETURNING id INTO raymundo_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'CARLOS (Facilities)', 'carlos.facilities@prosper.com', 'active') RETURNING id INTO carlos_f_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'GEMA', 'gema@prosper.com', 'active') RETURNING id INTO gema_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'ALEJANDRO', 'alejandro@prosper.com', 'active') RETURNING id INTO alejandro_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'DELFINO', 'delfino@prosper.com', 'active') RETURNING id INTO delfino_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'OSCAR', 'oscar@prosper.com', 'active') RETURNING id INTO oscar_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'JOSE LUIS', 'jose.luis@prosper.com', 'active') RETURNING id INTO jose_luis_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'ADAN', 'adan@prosper.com', 'active') RETURNING id INTO adan_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'ANA CRISTINA', 'ana.cristina@prosper.com', 'active') RETURNING id INTO ana_cristina_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'JUAN CARLOS', 'juan.carlos@prosper.com', 'active') RETURNING id INTO juan_carlos_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'DAVID', 'david@prosper.com', 'active') RETURNING id INTO david_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'ADRIANA', 'adriana@prosper.com', 'active') RETURNING id INTO adriana_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'LEIDY', 'leidy@prosper.com', 'active') RETURNING id INTO leidy_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'MIGUEL ANGEL', 'miguel.angel@prosper.com', 'active') RETURNING id INTO miguel_angel_id;
  INSERT INTO people (id, name, email, status) VALUES (gen_random_uuid(), 'ELVIA CASTRO', 'elvia.castro@prosper.com', 'active');

  -- Insert Executive Posts
  INSERT INTO posts (id, division_id, department_id, title, is_executive) VALUES
    (gen_random_uuid(), div7_id, NULL, 'Director Ejecutivo', true);
  INSERT INTO posts (id, division_id, department_id, title, is_executive) VALUES
    (gen_random_uuid(), div7_id, NULL, 'Delegado del Director Ejecutivo', true);
  INSERT INTO posts (id, division_id, department_id, title, is_executive) VALUES
    (gen_random_uuid(), div7_id, NULL, 'Director Administrativo', true);
  INSERT INTO posts (id, division_id, department_id, title, is_executive) VALUES
    (gen_random_uuid(), div7_id, NULL, 'Director Operativo', true);
  INSERT INTO posts (id, division_id, department_id, title, is_executive) VALUES
    (gen_random_uuid(), div7_id, NULL, 'Org Officer', true);
  INSERT INTO posts (id, division_id, department_id, title, is_executive) VALUES
    (gen_random_uuid(), div7_id, NULL, 'Exec Esto', true);

  -- Division Manager Posts
  INSERT INTO posts (id, division_id, department_id, title, is_executive) VALUES
    (gen_random_uuid(), div1_id, NULL, 'Gerente de Comunicaciones', true);
  INSERT INTO posts (id, division_id, department_id, title, is_executive) VALUES
    (gen_random_uuid(), div2_id, NULL, 'Gerente de Comercializacion', true);
  INSERT INTO posts (id, division_id, department_id, title, is_executive) VALUES
    (gen_random_uuid(), div3_id, NULL, 'Gerente de Finanzas', true);
  INSERT INTO posts (id, division_id, department_id, title, is_executive) VALUES
    (gen_random_uuid(), div4_id, NULL, 'Gerente de Produccion', true);
  INSERT INTO posts (id, division_id, department_id, title, is_executive) VALUES
    (gen_random_uuid(), div5_id, NULL, 'Gerente de Calidad', true);
  INSERT INTO posts (id, division_id, department_id, title, is_executive) VALUES
    (gen_random_uuid(), div6_id, NULL, 'Gerente de Distribucion', true);

  -- Department Supervisor Posts
  INSERT INTO posts (division_id, department_id, title, is_executive) VALUES
    (div7_id, dept_owner_id, 'Owner', false),
    (div7_id, dept_legal_id, 'Director de Asuntos Juridicos', false),
    (div7_id, dept_exec_office_id, 'Director Ejecutivo', false),
    (div1_id, dept_routing_id, 'Supervisor de Enrutamiento y Personal', false),
    (div1_id, dept_comms_id, 'Supervisor de Comunicaciones y Sistemas', false),
    (div1_id, dept_inspections_id, 'Supervisor de Inspecciones y Reportes', false),
    (div2_id, dept_marketing_id, 'Supervisor de Marketing', false),
    (div2_id, dept_publications_id, 'Supervisor de Publicaciones', false),
    (div2_id, dept_sales_id, 'Supervisor de Ventas', false),
    (div3_id, dept_credit_id, 'Supervisor de Credito y Cobranza', false),
    (div3_id, dept_disbursements_id, 'Supervisor de Egresos', false),
    (div3_id, dept_records_id, 'Supervisor de Registros y Contabilidad', false),
    (div4_id, dept_prod_services_id, 'Supervisor de Servicios de Produccion', false),
    (div4_id, dept_pre_prod_id, 'Supervisor de Pre Produccion', false),
    (div4_id, dept_production_id, 'Supervisor de Produccion', false),
    (div5_id, dept_validation_id, 'Supervisor de Validacion', false),
    (div5_id, dept_personnel_imp_id, 'Director de Mejoramiento del Personal', false),
    (div5_id, dept_correction_id, 'Supervisor de Correccion y Seguimiento', false),
    (div6_id, dept_import_id, 'Supervisor de Import/Export', false),
    (div6_id, dept_shipping_id, 'Supervisor de Envios', false),
    (div6_id, dept_consolidation_id, 'Supervisor de Consolidacion y Entrega', false);

  -- Insert Sections for each department
  -- Dept 21 - Oficina del Dueno
  INSERT INTO sections (department_id, name) VALUES
    (dept_owner_id, 'Oficina del comunicador personal del dueno'),
    (dept_owner_id, 'Seccion de creacion de las politicas'),
    (dept_owner_id, 'Unidad de Creacion y seguimiento de las Politicas'),
    (dept_owner_id, 'Unidad de Proteccion de los Procesos Tecnicos'),
    (dept_owner_id, 'Oficina de finanzas CFO'),
    (dept_owner_id, 'Unidad de Pricing and Margin'),
    (dept_owner_id, 'Autoridad de etica'),
    (dept_owner_id, 'Autoridad de diseno y planeacion de inmuebles');

  -- Dept 20 - Asuntos Juridicos
  INSERT INTO sections (department_id, name) VALUES
    (dept_legal_id, 'Seccion de asuntos juridicos y de gobiernos'),
    (dept_legal_id, 'Unidad de cumplimiento al IMMEX'),
    (dept_legal_id, 'Inventory control IMMEX'),
    (dept_legal_id, 'Unidad de cumplimiento a las normativas del gobierno'),
    (dept_legal_id, 'Cumplimiento de EHS');

  -- Dept 19 - Oficina del Director Ejecutivo
  INSERT INTO sections (department_id, name) VALUES
    (dept_exec_office_id, 'Delegado del Director Ejecutivo'),
    (dept_exec_office_id, 'Org Officer'),
    (dept_exec_office_id, 'Exec Esto'),
    (dept_exec_office_id, 'Oficina del Director Administrativo'),
    (dept_exec_office_id, 'Assistant Manager Administrativo'),
    (dept_exec_office_id, 'Oficina del Director Operativo'),
    (dept_exec_office_id, 'Assistant Manager Operativo'),
    (dept_exec_office_id, 'Consejo Ejecutivo'),
    (dept_exec_office_id, 'Consejo Asesor'),
    (dept_exec_office_id, 'Seccion de Facilities');

  -- Dept 1 - Enrutamiento y Personal
  INSERT INTO sections (department_id, name) VALUES
    (dept_routing_id, 'Seccion de personal'),
    (dept_routing_id, 'Coordinador de Recursos Humanos'),
    (dept_routing_id, 'Unidad del Organigrama'),
    (dept_routing_id, 'Unidad de entrevistas y seleccion'),
    (dept_routing_id, 'Unidad de calculo de nomina'),
    (dept_routing_id, 'Unidad de archivos del personal'),
    (dept_routing_id, 'Unidad de eventos'),
    (dept_routing_id, 'Unidad de enfermeria'),
    (dept_routing_id, 'Seccion de induccion y entrenamiento'),
    (dept_routing_id, 'Seccion de Enrutamiento');

  -- Dept 2 - Comunicacion y Sistemas
  INSERT INTO sections (department_id, name) VALUES
    (dept_comms_id, 'Seccion de comunicaciones'),
    (dept_comms_id, 'Coordinador de comunicaciones'),
    (dept_comms_id, 'Seccion de sistemas'),
    (dept_comms_id, 'Encargado de sistemas en la planta');

  -- Dept 3 - Inspecciones e Informes
  INSERT INTO sections (department_id, name) VALUES
    (dept_inspections_id, 'Seccion de inspecciones y reportes'),
    (dept_inspections_id, 'Unidad de estadisticas'),
    (dept_inspections_id, 'Tablero de estadisticas'),
    (dept_inspections_id, 'Seccion de etica'),
    (dept_inspections_id, 'Seccion de seguridad e higiene'),
    (dept_inspections_id, 'Unidad de seguridad interna'),
    (dept_inspections_id, 'Guardias de Seguridad');

  -- Dept 4 - Marketing
  INSERT INTO sections (department_id, name) VALUES
    (dept_marketing_id, 'Seccion de Marketing'),
    (dept_marketing_id, 'Seccion de promocion');

  -- Dept 5 - Publicaciones
  INSERT INTO sections (department_id, name) VALUES
    (dept_publications_id, 'Seccion de contenido digital'),
    (dept_publications_id, 'Seccion de la revista de la empresa');

  -- Dept 6 - Ventas
  INSERT INTO sections (department_id, name) VALUES
    (dept_sales_id, 'Seccion de Desarrollo de nuevos clientes'),
    (dept_sales_id, 'Unidad de ventas'),
    (dept_sales_id, 'Seccion de Servicio al cliente'),
    (dept_sales_id, 'Ejecutivo de Servicio al cliente en Jefe');

  -- Dept 7 - Credito y Cobranza
  INSERT INTO sections (department_id, name) VALUES
    (dept_credit_id, 'Seccion de facturacion'),
    (dept_credit_id, 'Coordinador de facturacion'),
    (dept_credit_id, 'Capturista de datos'),
    (dept_credit_id, 'Seccion de cuentas por cobrar'),
    (dept_credit_id, 'Seccion de archivos del departamento 7');

  -- Dept 8 - Egresos
  INSERT INTO sections (department_id, name) VALUES
    (dept_disbursements_id, 'Seccion de verificacion del Plan Financiero'),
    (dept_disbursements_id, 'Seccion de compras'),
    (dept_disbursements_id, 'Coordinador de compras de suministros'),
    (dept_disbursements_id, 'Seccion de cuentas por pagar'),
    (dept_disbursements_id, 'Seccion de nomina'),
    (dept_disbursements_id, 'Seccion de archivos del departamento 8');

  -- Dept 9 - Registros y Contabilidad
  INSERT INTO sections (department_id, name) VALUES
    (dept_records_id, 'Seccion bancaria'),
    (dept_records_id, 'Coordinador de conciliacion bancaria'),
    (dept_records_id, 'Seccion de Bienes de la empresa'),
    (dept_records_id, 'Seccion de contabilidad'),
    (dept_records_id, 'Seccion de auditorias y reportes financieros');

  -- Dept 10 - Servicios de Produccion
  INSERT INTO sections (department_id, name) VALUES
    (dept_prod_services_id, 'Seccion de Planeacion'),
    (dept_prod_services_id, 'Coordinador de planeacion'),
    (dept_prod_services_id, 'Seccion de materiales'),
    (dept_prod_services_id, 'Coordinador de materiales (Almacen)'),
    (dept_prod_services_id, 'Unidad de montacargas'),
    (dept_prod_services_id, 'Seccion de cuadros de impresion y neck'),
    (dept_prod_services_id, 'Seccion de trims'),
    (dept_prod_services_id, 'Seccion de Blanks'),
    (dept_prod_services_id, 'Pullers'),
    (dept_prod_services_id, 'Seccion de conteo y remocion de etiquetas'),
    (dept_prod_services_id, 'Auxiliar de Servicios de produccion');

  -- Dept 11 - Pre Produccion
  INSERT INTO sections (department_id, name) VALUES
    (dept_pre_prod_id, 'Seccion de samples'),
    (dept_pre_prod_id, 'Coordinador de samples'),
    (dept_pre_prod_id, 'Seccion de Arte'),
    (dept_pre_prod_id, 'Coordinador del area de Arte'),
    (dept_pre_prod_id, 'Separador de colores');

  -- Dept 12 - Produccion
  INSERT INTO sections (department_id, name) VALUES
    (dept_production_id, 'Seccion de neck label'),
    (dept_production_id, 'Coordinador de neck label'),
    (dept_production_id, 'Celula de neck label 1'),
    (dept_production_id, 'Celula de neck label 2'),
    (dept_production_id, 'Celula de neck label 3'),
    (dept_production_id, 'Celula de neck label 4'),
    (dept_production_id, 'Celula de neck label 5'),
    (dept_production_id, 'Celula de neck label 6'),
    (dept_production_id, 'Celula de neck label 7'),
    (dept_production_id, 'Celula de neck label 8'),
    (dept_production_id, 'Celula de neck label 9'),
    (dept_production_id, 'Celula de neck label 10'),
    (dept_production_id, 'Celula de neck label 11'),
    (dept_production_id, 'Celula de neck label 12'),
    (dept_production_id, 'Celula de neck label 13'),
    (dept_production_id, 'Celula de neck label 14'),
    (dept_production_id, 'Seccion de impresion'),
    (dept_production_id, 'Coordinador de impresion'),
    (dept_production_id, 'Unidad 1 - Impresion'),
    (dept_production_id, 'Celula de impresion 1'),
    (dept_production_id, 'Celula de impresion 2'),
    (dept_production_id, 'Celula de impresion 3'),
    (dept_production_id, 'Celula de impresion 4'),
    (dept_production_id, 'Celula de impresion 5'),
    (dept_production_id, 'Unidad 2 - Impresion'),
    (dept_production_id, 'Celula de impresion 6'),
    (dept_production_id, 'Celula de impresion 7'),
    (dept_production_id, 'Celula de impresion 8'),
    (dept_production_id, 'Celula de impresion 9'),
    (dept_production_id, 'Celula de impresion 10'),
    (dept_production_id, 'Unidad 3 - Impresion'),
    (dept_production_id, 'Celula de impresion 11'),
    (dept_production_id, 'Celula de impresion 12'),
    (dept_production_id, 'Celula de impresion 13'),
    (dept_production_id, 'Celula de impresion 14'),
    (dept_production_id, 'Seccion empaque');

  -- Dept 13 - Validacion
  INSERT INTO sections (department_id, name) VALUES
    (dept_validation_id, 'Seccion de control de calidad'),
    (dept_validation_id, 'Coordinador de control y calidad'),
    (dept_validation_id, 'Unidad de control de calidad de insumos'),
    (dept_validation_id, 'Unidad de control de calidad de procesos de linea'),
    (dept_validation_id, 'Unidad de control de calidad de empaque');

  -- Dept 14 - Mejoramiento del Personal
  INSERT INTO sections (department_id, name) VALUES
    (dept_personnel_imp_id, 'Seccion de programacion del personal'),
    (dept_personnel_imp_id, 'Jefe de programacion del personal'),
    (dept_personnel_imp_id, 'Seccion de entrenamiento del personal'),
    (dept_personnel_imp_id, 'Unidad de la academia del personal'),
    (dept_personnel_imp_id, 'Supervisor de la academia del personal');

  -- Dept 15 - Correccion y Seguimiento
  INSERT INTO sections (department_id, name) VALUES
    (dept_correction_id, 'Seccion de aclaracion'),
    (dept_correction_id, 'Unidad de aclaracion de palabras'),
    (dept_correction_id, 'Aclarador de palabras'),
    (dept_correction_id, 'Unidad de aclaracion de producto y proposito del puesto'),
    (dept_correction_id, 'Aclarador de producto y proposito del puesto');

  -- Dept 16 - Import/Export
  INSERT INTO sections (department_id, name) VALUES
    (dept_import_id, 'Especialista en importacion'),
    (dept_import_id, 'Especialista en exportacion');

  -- Dept 17 - Envios
  INSERT INTO sections (department_id, name) VALUES
    (dept_shipping_id, 'Auxiliar de envios');

  -- Dept 18 - Consolidacion y Entrega
  INSERT INTO sections (department_id, name) VALUES
    (dept_consolidation_id, 'Seccion de success');

  -- Assign key people to executive posts
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, angel_id, true FROM posts p WHERE p.title = 'Director Ejecutivo' AND p.is_executive = true LIMIT 1;
  
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, ramon_id, true FROM posts p WHERE p.title = 'Director Administrativo' LIMIT 1;
  
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, angel_id, true FROM posts p WHERE p.title = 'Director Operativo' LIMIT 1;
  
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, sergio_id, true FROM posts p WHERE p.title = 'Org Officer' LIMIT 1;
  
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, ramon_id, true FROM posts p WHERE p.title = 'Exec Esto' LIMIT 1;

  -- Assign division managers
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, ramon_id, true FROM posts p WHERE p.title = 'Gerente de Comunicaciones' LIMIT 1;
  
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, carlos_o_id, true FROM posts p WHERE p.title = 'Gerente de Produccion' LIMIT 1;

  -- Assign department supervisors
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, yamil_id, true FROM posts p WHERE p.title = 'Owner' LIMIT 1;
  
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, fabian_id, true FROM posts p WHERE p.title = 'Supervisor de Enrutamiento y Personal' LIMIT 1;
  
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, luke_id, true FROM posts p WHERE p.title = 'Supervisor de Comunicaciones y Sistemas' LIMIT 1;
  
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, elvia_id, true FROM posts p WHERE p.title = 'Supervisor de Credito y Cobranza' LIMIT 1;
  
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, laura_id, true FROM posts p WHERE p.title = 'Supervisor de Servicios de Produccion' LIMIT 1;
  
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, raquel_id, true FROM posts p WHERE p.title = 'Supervisor de Pre Produccion' LIMIT 1;
  
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, maritza_id, true FROM posts p WHERE p.title = 'Supervisor de Import/Export' LIMIT 1;
  
  INSERT INTO post_assignments (post_id, person_id, is_primary)
  SELECT p.id, michelle_id, true FROM posts p WHERE p.title = 'Supervisor de Import/Export' LIMIT 1;

  -- Insert some sample KPIs
  INSERT INTO kpis (name, description, unit, target_value, warning_threshold, critical_threshold, frequency) VALUES
    ('Production Output', 'Daily units produced', 'units', 1000, 800, 600, 'daily'),
    ('Quality Rate', 'Percentage of products passing QC', 'percentage', 98, 95, 90, 'daily'),
    ('On-Time Delivery', 'Orders delivered on schedule', 'percentage', 95, 90, 85, 'weekly'),
    ('Employee Attendance', 'Daily attendance rate', 'percentage', 95, 90, 85, 'daily'),
    ('Safety Incidents', 'Number of safety incidents', 'count', 0, 1, 3, 'monthly'),
    ('Inventory Accuracy', 'Inventory count accuracy', 'percentage', 99, 97, 95, 'weekly');

END $$;
