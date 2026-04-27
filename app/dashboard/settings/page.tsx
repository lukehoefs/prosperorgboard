import { createClient } from '@/lib/supabase/server'
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card'
import { ExportSection } from '@/components/settings/export-section'
import { Badge } from '@/components/ui/badge'
import { Database, Users, Building2, BarChart3 } from 'lucide-react'

async function getStats() {
  const supabase = await createClient()
  
  const [divisions, departments, sections, posts, people, kpis] = await Promise.all([
    supabase.from('divisions').select('id', { count: 'exact' }),
    supabase.from('departments').select('id', { count: 'exact' }),
    supabase.from('sections').select('id', { count: 'exact' }),
    supabase.from('posts').select('id', { count: 'exact' }),
    supabase.from('people').select('id', { count: 'exact' }),
    supabase.from('kpis').select('id', { count: 'exact' }),
  ])

  return {
    divisions: divisions.count || 0,
    departments: departments.count || 0,
    sections: sections.count || 0,
    posts: posts.count || 0,
    people: people.count || 0,
    kpis: kpis.count || 0,
  }
}

export default async function SettingsPage() {
  const stats = await getStats()

  return (
    <div className="p-4 md:p-6 space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-foreground">Settings</h1>
        <p className="text-muted-foreground">Manage your org board settings and export data</p>
      </div>

      {/* Database Stats */}
      <Card className="bg-card border-border/50">
        <CardHeader>
          <CardTitle className="flex items-center gap-2 text-foreground">
            <Database className="h-5 w-5 text-primary" />
            Database Overview
          </CardTitle>
          <CardDescription>Current data in your org board database</CardDescription>
        </CardHeader>
        <CardContent>
          <div className="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-4">
            <div className="text-center p-4 rounded-lg bg-muted/30 border border-border/50">
              <Building2 className="h-6 w-6 mx-auto mb-2 text-primary" />
              <p className="text-2xl font-bold text-foreground">{stats.divisions}</p>
              <p className="text-sm text-muted-foreground">Divisions</p>
            </div>
            <div className="text-center p-4 rounded-lg bg-muted/30 border border-border/50">
              <div className="h-6 w-6 mx-auto mb-2 text-emerald-500 flex items-center justify-center font-bold">D</div>
              <p className="text-2xl font-bold text-foreground">{stats.departments}</p>
              <p className="text-sm text-muted-foreground">Departments</p>
            </div>
            <div className="text-center p-4 rounded-lg bg-muted/30 border border-border/50">
              <div className="h-6 w-6 mx-auto mb-2 text-amber-500 flex items-center justify-center font-bold">S</div>
              <p className="text-2xl font-bold text-foreground">{stats.sections}</p>
              <p className="text-sm text-muted-foreground">Sections</p>
            </div>
            <div className="text-center p-4 rounded-lg bg-muted/30 border border-border/50">
              <div className="h-6 w-6 mx-auto mb-2 text-rose-500 flex items-center justify-center font-bold">P</div>
              <p className="text-2xl font-bold text-foreground">{stats.posts}</p>
              <p className="text-sm text-muted-foreground">Posts</p>
            </div>
            <div className="text-center p-4 rounded-lg bg-muted/30 border border-border/50">
              <Users className="h-6 w-6 mx-auto mb-2 text-violet-500" />
              <p className="text-2xl font-bold text-foreground">{stats.people}</p>
              <p className="text-sm text-muted-foreground">People</p>
            </div>
            <div className="text-center p-4 rounded-lg bg-muted/30 border border-border/50">
              <BarChart3 className="h-6 w-6 mx-auto mb-2 text-cyan-500" />
              <p className="text-2xl font-bold text-foreground">{stats.kpis}</p>
              <p className="text-sm text-muted-foreground">KPIs</p>
            </div>
          </div>
        </CardContent>
      </Card>

      {/* Export Section */}
      <ExportSection />

      {/* About */}
      <Card className="bg-card border-border/50">
        <CardHeader>
          <CardTitle className="text-foreground">About This App</CardTitle>
        </CardHeader>
        <CardContent className="space-y-4">
          <p className="text-muted-foreground">
            Prosper Manufacturing Org Board is an internal tool for managing your organizational 
            structure following the 7-division org board model. Track people, posts, departments, 
            and KPIs across your entire organization.
          </p>
          <div className="flex flex-wrap gap-2">
            <Badge className="bg-primary/20 text-primary border-primary/30">Next.js 15</Badge>
            <Badge className="bg-emerald-500/20 text-emerald-400 border-emerald-500/30">Supabase</Badge>
            <Badge className="bg-amber-500/20 text-amber-400 border-amber-500/30">React Flow</Badge>
            <Badge className="bg-rose-500/20 text-rose-400 border-rose-500/30">Recharts</Badge>
            <Badge className="bg-violet-500/20 text-violet-400 border-violet-500/30">shadcn/ui</Badge>
          </div>
        </CardContent>
      </Card>
    </div>
  )
}
