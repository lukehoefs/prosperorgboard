'use client'

import { useState } from 'react'
import { createClient } from '@/lib/supabase/client'
import { useRouter } from 'next/navigation'
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from '@/components/ui/table'
import { Button } from '@/components/ui/button'
import { Badge } from '@/components/ui/badge'
import { Input } from '@/components/ui/input'
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuSeparator,
  DropdownMenuTrigger,
} from '@/components/ui/dropdown-menu'
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from '@/components/ui/select'
import { MoreHorizontal, Search, Plus, TrendingUp, TrendingDown, Minus } from 'lucide-react'
import { RecordKPIDialog } from './record-kpi-dialog'
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card'

interface KPIValue {
  id: number
  value: number
  period_start: string
  period_end: string
  notes: string | null
  created_at: string
}

interface KPIAssignment {
  id: number
  division: { id: number; name: string; color: string } | null
  department: { id: number; name: string } | null
  section: { id: number; name: string } | null
  post: { id: number; title: string } | null
  kpi_values: KPIValue[]
}

interface KPI {
  id: number
  name: string
  description: string | null
  unit: string | null
  target_value: number | null
  warning_threshold: number | null
  critical_threshold: number | null
  higher_is_better: boolean
  kpi_assignments: KPIAssignment[]
}

interface Division {
  id: number
  name: string
}

interface KPITableProps {
  kpis: KPI[]
  divisions: Division[]
}

export function KPITable({ kpis, divisions }: KPITableProps) {
  const [search, setSearch] = useState('')
  const [divisionFilter, setDivisionFilter] = useState<string>('all')
  const [recordKPI, setRecordKPI] = useState<{ kpi: KPI; assignment: KPIAssignment } | null>(null)
  const router = useRouter()

  const filteredKPIs = kpis.filter((kpi) => {
    const matchesSearch = kpi.name.toLowerCase().includes(search.toLowerCase())
    const matchesDivision =
      divisionFilter === 'all' ||
      kpi.kpi_assignments.some((a) => a.division?.id.toString() === divisionFilter)
    return matchesSearch && matchesDivision
  })

  const getKPIStatus = (kpi: KPI) => {
    const latestValue = kpi.kpi_assignments
      .flatMap((a) => a.kpi_values)
      .sort((a, b) => new Date(b.period_end).getTime() - new Date(a.period_end).getTime())[0]

    if (!latestValue || !kpi.target_value) return { status: 'no_data', value: null }

    const value = latestValue.value
    const target = kpi.target_value
    const warning = kpi.warning_threshold
    const critical = kpi.critical_threshold

    let status = 'on_target'
    if (kpi.higher_is_better) {
      if (value < (critical || target * 0.7)) status = 'critical'
      else if (value < (warning || target * 0.9)) status = 'warning'
      else if (value >= target) status = 'on_target'
      else status = 'below_target'
    } else {
      if (value > (critical || target * 1.3)) status = 'critical'
      else if (value > (warning || target * 1.1)) status = 'warning'
      else if (value <= target) status = 'on_target'
      else status = 'above_target'
    }

    return { status, value: latestValue.value }
  }

  const getTrend = (kpi: KPI) => {
    const values = kpi.kpi_assignments
      .flatMap((a) => a.kpi_values)
      .sort((a, b) => new Date(a.period_end).getTime() - new Date(b.period_end).getTime())

    if (values.length < 2) return null

    const latest = values[values.length - 1].value
    const previous = values[values.length - 2].value
    const change = ((latest - previous) / previous) * 100

    return {
      direction: change > 0 ? 'up' : change < 0 ? 'down' : 'flat',
      percentage: Math.abs(change).toFixed(1),
    }
  }

  const statusStyles = {
    on_target: 'bg-green-100 text-green-800',
    warning: 'bg-amber-100 text-amber-800',
    critical: 'bg-red-100 text-red-800',
    below_target: 'bg-orange-100 text-orange-800',
    above_target: 'bg-orange-100 text-orange-800',
    no_data: 'bg-gray-100 text-gray-600',
  }

  const formatValue = (value: number | null, unit: string | null) => {
    if (value === null) return '-'
    
    switch (unit) {
      case 'percentage':
        return `${value.toFixed(1)}%`
      case 'currency':
        return `$${value.toLocaleString()}`
      case 'hours':
        return `${value}h`
      default:
        return value.toLocaleString()
    }
  }

  return (
    <>
      <Card>
        <CardHeader>
          <CardTitle>KPI List</CardTitle>
        </CardHeader>
        <CardContent>
          <div className="flex items-center gap-4 mb-4">
            <div className="relative flex-1 max-w-sm">
              <Search className="absolute left-3 top-1/2 -translate-y-1/2 h-4 w-4 text-muted-foreground" />
              <Input
                placeholder="Search KPIs..."
                value={search}
                onChange={(e) => setSearch(e.target.value)}
                className="pl-9"
              />
            </div>
            <Select value={divisionFilter} onValueChange={setDivisionFilter}>
              <SelectTrigger className="w-[180px]">
                <SelectValue placeholder="Filter by division" />
              </SelectTrigger>
              <SelectContent>
                <SelectItem value="all">All Divisions</SelectItem>
                {divisions.map((div) => (
                  <SelectItem key={div.id} value={div.id.toString()}>
                    {div.name}
                  </SelectItem>
                ))}
              </SelectContent>
            </Select>
          </div>

          <div className="border rounded-lg">
            <Table>
              <TableHeader>
                <TableRow>
                  <TableHead>KPI Name</TableHead>
                  <TableHead>Assigned To</TableHead>
                  <TableHead>Target</TableHead>
                  <TableHead>Current</TableHead>
                  <TableHead>Status</TableHead>
                  <TableHead>Trend</TableHead>
                  <TableHead className="w-[70px]"></TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {filteredKPIs.map((kpi) => {
                  const { status, value } = getKPIStatus(kpi)
                  const trend = getTrend(kpi)
                  const assignment = kpi.kpi_assignments[0]

                  return (
                    <TableRow key={kpi.id}>
                      <TableCell>
                        <div>
                          <p className="font-medium">{kpi.name}</p>
                          {kpi.description && (
                            <p className="text-xs text-muted-foreground truncate max-w-[200px]">
                              {kpi.description}
                            </p>
                          )}
                        </div>
                      </TableCell>
                      <TableCell>
                        {assignment?.division && (
                          <Badge
                            variant="outline"
                            style={{ borderColor: assignment.division.color }}
                          >
                            {assignment.division.name}
                          </Badge>
                        )}
                        {assignment?.department && (
                          <Badge variant="outline">{assignment.department.name}</Badge>
                        )}
                        {!assignment && <span className="text-muted-foreground">-</span>}
                      </TableCell>
                      <TableCell className="font-medium">
                        {formatValue(kpi.target_value, kpi.unit)}
                      </TableCell>
                      <TableCell className="font-medium">
                        {formatValue(value, kpi.unit)}
                      </TableCell>
                      <TableCell>
                        <Badge variant="secondary" className={statusStyles[status as keyof typeof statusStyles]}>
                          {status.replace('_', ' ')}
                        </Badge>
                      </TableCell>
                      <TableCell>
                        {trend ? (
                          <div className="flex items-center gap-1">
                            {trend.direction === 'up' && (
                              <TrendingUp className="h-4 w-4 text-green-600" />
                            )}
                            {trend.direction === 'down' && (
                              <TrendingDown className="h-4 w-4 text-red-600" />
                            )}
                            {trend.direction === 'flat' && (
                              <Minus className="h-4 w-4 text-gray-400" />
                            )}
                            <span className="text-sm">{trend.percentage}%</span>
                          </div>
                        ) : (
                          <span className="text-muted-foreground text-sm">-</span>
                        )}
                      </TableCell>
                      <TableCell>
                        <DropdownMenu>
                          <DropdownMenuTrigger asChild>
                            <Button variant="ghost" size="icon" className="h-8 w-8">
                              <MoreHorizontal className="h-4 w-4" />
                            </Button>
                          </DropdownMenuTrigger>
                          <DropdownMenuContent align="end">
                            {assignment && (
                              <DropdownMenuItem
                                onClick={() => setRecordKPI({ kpi, assignment })}
                              >
                                <Plus className="mr-2 h-4 w-4" />
                                Record Value
                              </DropdownMenuItem>
                            )}
                            <DropdownMenuItem>View History</DropdownMenuItem>
                            <DropdownMenuSeparator />
                            <DropdownMenuItem>Edit KPI</DropdownMenuItem>
                          </DropdownMenuContent>
                        </DropdownMenu>
                      </TableCell>
                    </TableRow>
                  )
                })}
                {filteredKPIs.length === 0 && (
                  <TableRow>
                    <TableCell colSpan={7} className="text-center py-8 text-muted-foreground">
                      No KPIs found
                    </TableCell>
                  </TableRow>
                )}
              </TableBody>
            </Table>
          </div>
        </CardContent>
      </Card>

      {/* Record KPI Dialog */}
      {recordKPI && (
        <RecordKPIDialog
          kpi={recordKPI.kpi}
          assignment={recordKPI.assignment}
          open={true}
          onOpenChange={(open) => !open && setRecordKPI(null)}
        />
      )}
    </>
  )
}
