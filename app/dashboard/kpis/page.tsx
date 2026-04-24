import { createClient } from '@/lib/supabase/server'
import { KPIOverview } from '@/components/kpi/kpi-overview'
import { KPITable } from '@/components/kpi/kpi-table'
import { AddKPIDialog } from '@/components/kpi/add-kpi-dialog'
import { Button } from '@/components/ui/button'
import { Plus } from 'lucide-react'

async function getKPIs() {
  const supabase = await createClient()
  
  const { data: kpis } = await supabase
    .from('kpis')
    .select(`
      *,
      kpi_assignments(
        id,
        division:divisions(id, name, color),
        department:departments(id, name),
        section:sections(id, name),
        post:posts(id, title),
        kpi_values(
          id,
          value,
          period_start,
          period_end,
          notes,
          created_at
        )
      )
    `)
    .order('name')

  return kpis || []
}

async function getDivisions() {
  const supabase = await createClient()
  const { data } = await supabase.from('divisions').select('id, name').order('division_number')
  return data || []
}

async function getDepartments() {
  const supabase = await createClient()
  const { data } = await supabase.from('departments').select('id, name, division_id').order('name')
  return data || []
}

async function getPosts() {
  const supabase = await createClient()
  const { data } = await supabase.from('posts').select('id, title').order('title')
  return data || []
}

export default async function KPIsPage() {
  const [kpis, divisions, departments, posts] = await Promise.all([
    getKPIs(),
    getDivisions(),
    getDepartments(),
    getPosts(),
  ])

  return (
    <div className="p-4 md:p-6 space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-2xl font-bold text-foreground">KPI Dashboard</h1>
          <p className="text-muted-foreground">Track and manage key performance indicators</p>
        </div>
        <AddKPIDialog divisions={divisions} departments={departments} posts={posts}>
          <Button className="bg-primary hover:bg-primary/90">
            <Plus className="h-4 w-4 mr-2" />
            Add KPI
          </Button>
        </AddKPIDialog>
      </div>

      <KPIOverview kpis={kpis} />
      <KPITable kpis={kpis} divisions={divisions} />
    </div>
  )
}
