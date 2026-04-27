'use client'

import { useState } from 'react'
import { createClient } from '@/lib/supabase/client'
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card'
import { Button } from '@/components/ui/button'
import { Badge } from '@/components/ui/badge'
import { Download, FileSpreadsheet, Loader2 } from 'lucide-react'

export function ExportSection() {
  const [isExporting, setIsExporting] = useState<string | null>(null)

  const exportToCSV = (data: Record<string, unknown>[], filename: string) => {
    if (data.length === 0) return

    const headers = Object.keys(data[0])
    const csvContent = [
      headers.join(','),
      ...data.map((row) =>
        headers
          .map((header) => {
            const value = row[header]
            if (value === null || value === undefined) return ''
            if (typeof value === 'string' && value.includes(',')) {
              return `"${value}"`
            }
            return String(value)
          })
          .join(',')
      ),
    ].join('\n')

    const blob = new Blob([csvContent], { type: 'text/csv;charset=utf-8;' })
    const link = document.createElement('a')
    link.href = URL.createObjectURL(blob)
    link.download = `${filename}_${new Date().toISOString().split('T')[0]}.csv`
    link.click()
  }

  const exportData = async (type: string) => {
    setIsExporting(type)
    const supabase = createClient()

    try {
      let data: Record<string, unknown>[] = []

      switch (type) {
        case 'divisions': {
          const { data: divisions } = await supabase
            .from('divisions')
            .select('division_number, name, description, color')
            .order('division_number')
          data = divisions || []
          break
        }
        case 'departments': {
          const { data: departments } = await supabase
            .from('departments')
            .select(`
              name,
              description,
              sort_order,
              division:divisions(name)
            `)
            .order('name')
          data = (departments || []).map((d) => ({
            name: d.name,
            description: d.description,
            sort_order: d.sort_order,
            division: (d.division as { name: string } | null)?.name || '',
          }))
          break
        }
        case 'people': {
          const { data: people } = await supabase
            .from('people')
            .select('name, email, phone, status')
            .order('name')
          data = people || []
          break
        }
        case 'posts': {
          const { data: posts } = await supabase
            .from('posts')
            .select(`
              title,
              description,
              is_executive,
              division:divisions(name),
              department:departments(name)
            `)
            .order('title')
          data = (posts || []).map((p) => ({
            title: p.title,
            description: p.description,
            is_executive: p.is_executive,
            division: (p.division as { name: string } | null)?.name || '',
            department: (p.department as { name: string } | null)?.name || '',
          }))
          break
        }
        case 'assignments': {
          const { data: assignments } = await supabase
            .from('post_assignments')
            .select(`
              is_primary,
              start_date,
              end_date,
              person:people(name),
              post:posts(title)
            `)
          data = (assignments || []).map((a) => ({
            person: (a.person as { name: string } | null)?.name || '',
            post: (a.post as { title: string } | null)?.title || '',
            is_primary: a.is_primary,
            start_date: a.start_date,
            end_date: a.end_date,
          }))
          break
        }
        case 'kpis': {
          const { data: kpis } = await supabase
            .from('kpis')
            .select('name, description, unit, target_value, warning_threshold, critical_threshold, higher_is_better')
            .order('name')
          data = kpis || []
          break
        }
        case 'kpi_values': {
          const { data: values } = await supabase
            .from('kpi_values')
            .select(`
              value,
              period_start,
              period_end,
              notes,
              kpi_assignments(
                kpi:kpis(name)
              )
            `)
            .order('period_end', { ascending: false })
          data = (values || []).map((v) => ({
            kpi: (v.kpi_assignments as { kpi: { name: string } | null } | null)?.kpi?.name || '',
            value: v.value,
            period_start: v.period_start,
            period_end: v.period_end,
            notes: v.notes,
          }))
          break
        }
        case 'full': {
          // Export all data as a comprehensive report
          const [divisions, departments, sections, posts, people, assignments] = await Promise.all([
            supabase.from('divisions').select('*').order('division_number'),
            supabase.from('departments').select('*, division:divisions(name)').order('name'),
            supabase.from('sections').select('*, department:departments(name)').order('name'),
            supabase.from('posts').select('*, division:divisions(name), department:departments(name)').order('title'),
            supabase.from('people').select('*').order('name'),
            supabase.from('post_assignments').select('*, person:people(name), post:posts(title)'),
          ])

          // Create a comprehensive org chart export
          data = (posts.data || []).map((post) => {
            const assignment = (assignments.data || []).find((a) => a.post_id === post.id)
            return {
              post_title: post.title,
              division: (post.division as { name: string } | null)?.name || '',
              department: (post.department as { name: string } | null)?.name || '',
              is_executive: post.is_executive ? 'Yes' : 'No',
              assigned_person: (assignment?.person as { name: string } | null)?.name || 'Vacant',
              is_primary: assignment?.is_primary ? 'Yes' : 'No',
            }
          })
          break
        }
      }

      exportToCSV(data, `prosper_orgboard_${type}`)
    } catch (error) {
      console.error('Export error:', error)
    } finally {
      setIsExporting(null)
    }
  }

  const exportOptions = [
    { id: 'full', label: 'Full Org Chart', description: 'Complete org structure with assignments' },
    { id: 'divisions', label: 'Divisions', description: 'All 7 divisions' },
    { id: 'departments', label: 'Departments', description: 'Departments with division info' },
    { id: 'posts', label: 'Posts', description: 'All positions in the org' },
    { id: 'people', label: 'People', description: 'All employees' },
    { id: 'assignments', label: 'Assignments', description: 'Who holds which posts' },
    { id: 'kpis', label: 'KPIs', description: 'KPI definitions' },
    { id: 'kpi_values', label: 'KPI Values', description: 'Historical KPI data' },
  ]

  return (
    <Card>
      <CardHeader>
        <CardTitle className="flex items-center gap-2">
          <FileSpreadsheet className="h-5 w-5" />
          Export Data
        </CardTitle>
        <CardDescription>Download your org board data as CSV files for Excel</CardDescription>
      </CardHeader>
      <CardContent>
        <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-4">
          {exportOptions.map((option) => (
            <Button
              key={option.id}
              variant="outline"
              className="h-auto flex-col items-start p-4 text-left"
              onClick={() => exportData(option.id)}
              disabled={isExporting !== null}
            >
              <div className="flex items-center gap-2 w-full">
                {isExporting === option.id ? (
                  <Loader2 className="h-4 w-4 animate-spin" />
                ) : (
                  <Download className="h-4 w-4" />
                )}
                <span className="font-medium">{option.label}</span>
              </div>
              <span className="text-xs text-muted-foreground mt-1">{option.description}</span>
            </Button>
          ))}
        </div>
      </CardContent>
    </Card>
  )
}
