import { createClient } from '@/lib/supabase/server'
import { OrgChartView } from '@/components/org-chart/org-chart-view'
import type { Division, Department, Section, Post, Person } from '@/lib/types'

async function getOrgChartData() {
  const supabase = await createClient()

  // Fetch all data in parallel
  const [divisionsRes, departmentsRes, sectionsRes, postsRes, peopleRes, assignmentsRes] = await Promise.all([
    supabase.from('divisions').select('*').order('division_number'),
    supabase.from('departments').select('*').order('sort_order'),
    supabase.from('sections').select('*').order('sort_order'),
    supabase.from('posts').select('*').order('sort_order'),
    supabase.from('people').select('*'),
    supabase.from('post_assignments').select('*'),
  ])

  return {
    divisions: (divisionsRes.data || []) as Division[],
    departments: (departmentsRes.data || []) as Department[],
    sections: (sectionsRes.data || []) as Section[],
    posts: (postsRes.data || []) as Post[],
    people: (peopleRes.data || []) as Person[],
    assignments: assignmentsRes.data || [],
  }
}

export default async function OrgChartPage() {
  const orgData = await getOrgChartData()

  return (
    <div className="h-[calc(100vh-3.5rem)] flex flex-col">
      <div className="p-4 border-b bg-background">
        <h1 className="text-xl font-bold">Organization Chart</h1>
        <p className="text-sm text-muted-foreground">
          Interactive view of the Prosper Manufacturing org structure
        </p>
      </div>
      <OrgChartView initialData={orgData} />
    </div>
  )
}
