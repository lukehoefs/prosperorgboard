export interface Division {
  id: number
  division_number: number
  name: string
  description: string | null
  color: string
  created_at: string
  updated_at: string
  departments?: Department[]
}

export interface Department {
  id: number
  division_id: number
  name: string
  description: string | null
  sort_order: number
  created_at: string
  updated_at: string
  division?: Division
  sections?: Section[]
}

export interface Section {
  id: number
  department_id: number
  name: string
  description: string | null
  section_type: string | null
  sort_order: number
  created_at: string
  updated_at: string
  department?: Department
}

export interface Post {
  id: number
  division_id: number | null
  department_id: number | null
  section_id: number | null
  title: string
  description: string | null
  is_executive: boolean
  parent_post_id: number | null
  sort_order: number
  created_at: string
  updated_at: string
  division?: Division
  department?: Department
  section?: Section
  assignments?: PostAssignment[]
}

export interface Person {
  id: number
  name: string
  email: string | null
  phone: string | null
  avatar_url: string | null
  status: 'active' | 'inactive' | 'on_leave'
  created_at: string
  updated_at: string
  assignments?: PostAssignment[]
}

export interface PostAssignment {
  id: number
  post_id: number
  person_id: number
  is_primary: boolean
  start_date: string
  end_date: string | null
  created_at: string
  post?: Post
  person?: Person
}

export interface KPI {
  id: number
  name: string
  description: string | null
  unit: 'number' | 'percentage' | 'currency' | 'hours' | null
  target_value: number | null
  warning_threshold: number | null
  critical_threshold: number | null
  higher_is_better: boolean
  created_at: string
  updated_at: string
  assignments?: KPIAssignment[]
}

export interface KPIAssignment {
  id: number
  kpi_id: number
  post_id: number | null
  division_id: number | null
  section_id: number | null
  department_id: number | null
  created_at: string
  kpi?: KPI
  values?: KPIValue[]
}

export interface KPIValue {
  id: number
  kpi_assignment_id: number
  value: number
  period_start: string
  period_end: string
  notes: string | null
  recorded_by: string | null
  created_at: string
}

// Org Chart Node type for React Flow
export interface OrgChartNode {
  id: string
  type: 'executive' | 'division' | 'department' | 'section' | 'post'
  data: {
    label: string
    subtitle?: string
    color?: string
    person?: string
    count?: number
  }
  position: { x: number; y: number }
}

export interface OrgChartEdge {
  id: string
  source: string
  target: string
  type?: string
}
