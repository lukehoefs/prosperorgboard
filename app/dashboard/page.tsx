import { createClient } from '@/lib/supabase/server'
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card'
import { Network, Users, Briefcase, BarChart3 } from 'lucide-react'
import Link from 'next/link'
import { DashboardKPIChart } from '@/components/dashboard-kpi-chart'
import { cn } from '@/lib/utils'

async function getDashboardStats() {
  const supabase = await createClient()
  
  const [divisionsRes, peopleRes, postsRes, kpisRes] = await Promise.all([
    supabase.from('divisions').select('id', { count: 'exact' }),
    supabase.from('people').select('id', { count: 'exact' }).eq('status', 'active'),
    supabase.from('posts').select('id', { count: 'exact' }),
    supabase.from('kpis').select('id', { count: 'exact' }),
  ])

  return {
    divisions: divisionsRes.count || 0,
    people: peopleRes.count || 0,
    posts: postsRes.count || 0,
    kpis: kpisRes.count || 0,
  }
}

async function getRecentKPIData() {
  const supabase = await createClient()
  
  const { data } = await supabase
    .from('kpi_values')
    .select(`
      *,
      kpi_assignments!inner(
        kpi:kpis(name, unit, target_value)
      )
    `)
    .order('period_end', { ascending: false })
    .limit(20)

  return data || []
}

async function getDivisionManagers() {
  const supabase = await createClient()
  
  const { data } = await supabase
    .from('divisions')
    .select(`
      id,
      division_number,
      name,
      color
    `)
    .order('division_number')

  // Get managers for each division
  const divisionsWithManagers = await Promise.all(
    (data || []).map(async (division) => {
      const { data: managerData } = await supabase
        .from('posts')
        .select(`
          id,
          title,
          post_assignments(
            person:people(name)
          )
        `)
        .eq('division_id', division.id)
        .eq('title', 'Gerente de Division')
        .limit(1)
        .single()

      return {
        ...division,
        manager: managerData?.post_assignments?.[0]?.person?.name || 'Vacant',
      }
    })
  )

  return divisionsWithManagers
}

export default async function DashboardPage() {
  const [stats, kpiData, divisions] = await Promise.all([
    getDashboardStats(),
    getRecentKPIData(),
    getDivisionManagers(),
  ])

  const statCards = [
    { title: 'Divisions', value: stats.divisions, icon: Network, href: '/dashboard/org-chart', color: 'text-primary' },
    { title: 'Active People', value: stats.people, icon: Users, href: '/dashboard/people', color: 'text-emerald-500' },
    { title: 'Posts', value: stats.posts, icon: Briefcase, href: '/dashboard/org-chart', color: 'text-amber-500' },
    { title: 'KPIs Tracked', value: stats.kpis, icon: BarChart3, href: '/dashboard/kpis', color: 'text-rose-500' },
  ]

  return (
    <div className="p-4 md:p-6 space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-balance">Dashboard</h1>
        <p className="text-muted-foreground">Prosper Manufacturing Org Board Overview</p>
      </div>

      {/* Stats Grid */}
      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        {statCards.map((stat) => {
          const Icon = stat.icon
          return (
            <Link key={stat.title} href={stat.href}>
              <Card className="bg-card border-border/50 hover:border-primary/50 transition-colors">
                <CardHeader className="flex flex-row items-center justify-between pb-2">
                  <CardTitle className="text-sm font-medium text-muted-foreground">
                    {stat.title}
                  </CardTitle>
                  <Icon className={cn('h-5 w-5', stat.color)} />
                </CardHeader>
                <CardContent>
                  <div className="text-3xl font-bold text-foreground">{stat.value}</div>
                </CardContent>
              </Card>
            </Link>
          )
        })}
      </div>

      <div className="grid gap-6 lg:grid-cols-2">
        {/* Divisions Overview */}
        <Card className="bg-card border-border/50">
          <CardHeader>
            <CardTitle className="text-foreground">Divisions</CardTitle>
            <CardDescription>7 divisions following the org board structure</CardDescription>
          </CardHeader>
          <CardContent>
            <div className="space-y-3">
              {divisions.map((division) => (
                <Link
                  key={division.id}
                  href={`/dashboard/org-chart?division=${division.id}`}
                  className="flex items-center justify-between p-3 rounded-lg border border-border/50 hover:border-primary/50 transition-colors"
                >
                  <div className="flex items-center gap-3">
                    <div
                      className="w-3 h-3 rounded-full"
                      style={{ backgroundColor: division.color }}
                    />
                    <div>
                      <p className="font-medium text-sm">
                        Div {division.division_number}: {division.name}
                      </p>
                      <p className="text-xs text-muted-foreground">
                        Manager: {division.manager}
                      </p>
                    </div>
                  </div>
                </Link>
              ))}
            </div>
          </CardContent>
        </Card>

        {/* KPI Chart */}
        <Card className="bg-card border-border/50">
          <CardHeader>
            <CardTitle className="text-foreground">KPI Performance</CardTitle>
            <CardDescription>Recent metrics across all divisions</CardDescription>
          </CardHeader>
          <CardContent>
            <DashboardKPIChart data={kpiData} />
          </CardContent>
        </Card>
      </div>
    </div>
  )
}


