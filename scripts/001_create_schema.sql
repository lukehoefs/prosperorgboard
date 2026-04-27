-- Prosper Manufacturing Org Board Schema

-- Divisions table (7 divisions per Scientology org board)
CREATE TABLE IF NOT EXISTS divisions (
  id SERIAL PRIMARY KEY,
  division_number INTEGER NOT NULL UNIQUE,
  name TEXT NOT NULL,
  description TEXT,
  color TEXT DEFAULT '#3b82f6',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Departments table (under divisions)
CREATE TABLE IF NOT EXISTS departments (
  id SERIAL PRIMARY KEY,
  division_id INTEGER NOT NULL REFERENCES divisions(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  description TEXT,
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Sections table (under departments - neck label, impresion, empaque, etc.)
CREATE TABLE IF NOT EXISTS sections (
  id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  description TEXT,
  section_type TEXT, -- 'neck_label', 'impresion', 'empaque', etc.
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Posts table (positions within the org)
CREATE TABLE IF NOT EXISTS posts (
  id SERIAL PRIMARY KEY,
  division_id INTEGER REFERENCES divisions(id) ON DELETE SET NULL,
  department_id INTEGER REFERENCES departments(id) ON DELETE SET NULL,
  section_id INTEGER REFERENCES sections(id) ON DELETE SET NULL,
  title TEXT NOT NULL,
  description TEXT,
  is_executive BOOLEAN DEFAULT FALSE,
  parent_post_id INTEGER REFERENCES posts(id) ON DELETE SET NULL,
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- People table (employees assigned to posts)
CREATE TABLE IF NOT EXISTS people (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT,
  phone TEXT,
  avatar_url TEXT,
  status TEXT DEFAULT 'active', -- active, inactive, on_leave
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Post assignments (many-to-many: people can hold multiple posts)
CREATE TABLE IF NOT EXISTS post_assignments (
  id SERIAL PRIMARY KEY,
  post_id INTEGER NOT NULL REFERENCES posts(id) ON DELETE CASCADE,
  person_id INTEGER NOT NULL REFERENCES people(id) ON DELETE CASCADE,
  is_primary BOOLEAN DEFAULT TRUE,
  start_date DATE DEFAULT CURRENT_DATE,
  end_date DATE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(post_id, person_id)
);

-- KPIs table
CREATE TABLE IF NOT EXISTS kpis (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  unit TEXT, -- 'number', 'percentage', 'currency', 'hours'
  target_value DECIMAL(15, 2),
  warning_threshold DECIMAL(15, 2),
  critical_threshold DECIMAL(15, 2),
  higher_is_better BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- KPI assignments (link KPIs to posts, divisions, or sections)
CREATE TABLE IF NOT EXISTS kpi_assignments (
  id SERIAL PRIMARY KEY,
  kpi_id INTEGER NOT NULL REFERENCES kpis(id) ON DELETE CASCADE,
  post_id INTEGER REFERENCES posts(id) ON DELETE CASCADE,
  division_id INTEGER REFERENCES divisions(id) ON DELETE CASCADE,
  section_id INTEGER REFERENCES sections(id) ON DELETE CASCADE,
  department_id INTEGER REFERENCES departments(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  CONSTRAINT kpi_assignment_target CHECK (
    (post_id IS NOT NULL)::int + 
    (division_id IS NOT NULL)::int + 
    (section_id IS NOT NULL)::int +
    (department_id IS NOT NULL)::int = 1
  )
);

-- KPI values (actual measurements over time)
CREATE TABLE IF NOT EXISTS kpi_values (
  id SERIAL PRIMARY KEY,
  kpi_assignment_id INTEGER NOT NULL REFERENCES kpi_assignments(id) ON DELETE CASCADE,
  value DECIMAL(15, 2) NOT NULL,
  period_start DATE NOT NULL,
  period_end DATE NOT NULL,
  notes TEXT,
  recorded_by TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create indexes for performance
CREATE INDEX IF NOT EXISTS idx_departments_division ON departments(division_id);
CREATE INDEX IF NOT EXISTS idx_sections_department ON sections(department_id);
CREATE INDEX IF NOT EXISTS idx_posts_division ON posts(division_id);
CREATE INDEX IF NOT EXISTS idx_posts_department ON posts(department_id);
CREATE INDEX IF NOT EXISTS idx_posts_section ON posts(section_id);
CREATE INDEX IF NOT EXISTS idx_posts_parent ON posts(parent_post_id);
CREATE INDEX IF NOT EXISTS idx_post_assignments_post ON post_assignments(post_id);
CREATE INDEX IF NOT EXISTS idx_post_assignments_person ON post_assignments(person_id);
CREATE INDEX IF NOT EXISTS idx_kpi_values_assignment ON kpi_values(kpi_assignment_id);
CREATE INDEX IF NOT EXISTS idx_kpi_values_period ON kpi_values(period_start, period_end);

-- Enable RLS on all tables
ALTER TABLE divisions ENABLE ROW LEVEL SECURITY;
ALTER TABLE departments ENABLE ROW LEVEL SECURITY;
ALTER TABLE sections ENABLE ROW LEVEL SECURITY;
ALTER TABLE posts ENABLE ROW LEVEL SECURITY;
ALTER TABLE people ENABLE ROW LEVEL SECURITY;
ALTER TABLE post_assignments ENABLE ROW LEVEL SECURITY;
ALTER TABLE kpis ENABLE ROW LEVEL SECURITY;
ALTER TABLE kpi_assignments ENABLE ROW LEVEL SECURITY;
ALTER TABLE kpi_values ENABLE ROW LEVEL SECURITY;

-- RLS Policies for authenticated users (internal app - all authenticated users can read/write)
CREATE POLICY "Authenticated users can read divisions" ON divisions FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert divisions" ON divisions FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update divisions" ON divisions FOR UPDATE TO authenticated USING (true);
CREATE POLICY "Authenticated users can delete divisions" ON divisions FOR DELETE TO authenticated USING (true);

CREATE POLICY "Authenticated users can read departments" ON departments FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert departments" ON departments FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update departments" ON departments FOR UPDATE TO authenticated USING (true);
CREATE POLICY "Authenticated users can delete departments" ON departments FOR DELETE TO authenticated USING (true);

CREATE POLICY "Authenticated users can read sections" ON sections FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert sections" ON sections FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update sections" ON sections FOR UPDATE TO authenticated USING (true);
CREATE POLICY "Authenticated users can delete sections" ON sections FOR DELETE TO authenticated USING (true);

CREATE POLICY "Authenticated users can read posts" ON posts FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert posts" ON posts FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update posts" ON posts FOR UPDATE TO authenticated USING (true);
CREATE POLICY "Authenticated users can delete posts" ON posts FOR DELETE TO authenticated USING (true);

CREATE POLICY "Authenticated users can read people" ON people FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert people" ON people FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update people" ON people FOR UPDATE TO authenticated USING (true);
CREATE POLICY "Authenticated users can delete people" ON people FOR DELETE TO authenticated USING (true);

CREATE POLICY "Authenticated users can read post_assignments" ON post_assignments FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert post_assignments" ON post_assignments FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update post_assignments" ON post_assignments FOR UPDATE TO authenticated USING (true);
CREATE POLICY "Authenticated users can delete post_assignments" ON post_assignments FOR DELETE TO authenticated USING (true);

CREATE POLICY "Authenticated users can read kpis" ON kpis FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert kpis" ON kpis FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update kpis" ON kpis FOR UPDATE TO authenticated USING (true);
CREATE POLICY "Authenticated users can delete kpis" ON kpis FOR DELETE TO authenticated USING (true);

CREATE POLICY "Authenticated users can read kpi_assignments" ON kpi_assignments FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert kpi_assignments" ON kpi_assignments FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update kpi_assignments" ON kpi_assignments FOR UPDATE TO authenticated USING (true);
CREATE POLICY "Authenticated users can delete kpi_assignments" ON kpi_assignments FOR DELETE TO authenticated USING (true);

CREATE POLICY "Authenticated users can read kpi_values" ON kpi_values FOR SELECT TO authenticated USING (true);
CREATE POLICY "Authenticated users can insert kpi_values" ON kpi_values FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Authenticated users can update kpi_values" ON kpi_values FOR UPDATE TO authenticated USING (true);
CREATE POLICY "Authenticated users can delete kpi_values" ON kpi_values FOR DELETE TO authenticated USING (true);
