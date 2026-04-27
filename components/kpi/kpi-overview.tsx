'use client'

import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card'
import { Badge } from '@/components/ui/badge'
import {
  LineChart,
  Line,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer,
  AreaChart,
  Area,
} from 'recharts'
import { TrendingUp, TrendingDown, Target, AlertTriangle } from 'lucide-react'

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

interface KPIOverviewProps {
  kpis: KPI[]
}

export function KPIOverview({ kpis }: KPIOverviewProps) {
  // Calculate summary stats
  const totalKPIs = kpis.length
  const kpisWithData = kpis.filter((kpi) =>
    kpi.kpi_assignments.some((a) => a.kpi_values.length > 0)
  ).length

  // Get all latest values and determine status
  const kpiStatuses = kpis.map((kpi) => {
    const latestValue = kpi.kpi_assignments
      .flatMap((a) => a.kpi_values)
      .sort((a, b) => new Date(b.period_end).getTime() - new Date(a.period_end).getTime())[0]

    if (!latestValue || !kpi.target_value) return 'no_data'

    const value = latestValue.value
    const target = kpi.target_value
    const warning = kpi.warning_threshold
    const critical = kpi.critical_threshold

    if (kpi.higher_is_better) {
      if (value >= target) return 'on_target'
      if (warning && value >= warning) return 'warning'
      if (critical && value >= critical) return 'critical'
      return 'below_target'
    } else {
      if (value <= target) return 'on_target'
      if (warning && value <= warning) return 'warning'
      if (critical && value <= critical) return 'critical'
      return 'above_target'
    }
  })

  const onTarget = kpiStatuses.filter((s) => s === 'on_target').length
  const warning = kpiStatuses.filter((s) => s === 'warning').length
  const critical = kpiStatuses.filter((s) => s === 'critical' || s === 'below_target' || s === 'above_target').length

  // Prepare chart data - aggregate all KPI values by month
  const allValues = kpis.flatMap((kpi) =>
    kpi.kpi_assignments.flatMap((a) =>
      a.kpi_values.map((v) => ({
        ...v,
        kpiName: kpi.name,
        target: kpi.target_value,
      }))
    )
  )

  const chartData = allValues
    .reduce((acc, val) => {
      const month = new Date(val.period_end).toLocaleDateString('en-US', {
        month: 'short',
        year: '2-digit',
      })
      const existing = acc.find((d) => d.month === month)
      if (existing) {
        existing.count += 1
        existing.avgValue = (existing.avgValue * (existing.count - 1) + val.value) / existing.count
      } else {
        acc.push({ month, count: 1, avgValue: val.value })
      }
      return acc
    }, [] as Array<{ month: string; count: number; avgValue: number }>)
    .slice(-6)

  const statCards = [
    {
      title: 'Total KPIs',
      value: totalKPIs,
      icon: Target,
      description: `${kpisWithData} with data`,
      color: 'text-blue-600',
    },
    {
      title: 'On Target',
      value: onTarget,
      icon: TrendingUp,
      description: 'Meeting targets',
      color: 'text-green-600',
    },
    {
      title: 'Warning',
      value: warning,
      icon: AlertTriangle,
      description: 'Needs attention',
      color: 'text-amber-600',
    },
    {
      title: 'Critical',
      value: critical,
      icon: TrendingDown,
      description: 'Below threshold',
      color: 'text-red-600',
    },
  ]

  return (
    <div className="space-y-6">
      {/* Summary Cards */}
      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        {statCards.map((stat) => {
          const Icon = stat.icon
          return (
            <Card key={stat.title}>
              <CardHeader className="flex flex-row items-center justify-between pb-2">
                <CardTitle className="text-sm font-medium text-muted-foreground">
                  {stat.title}
                </CardTitle>
                <Icon className={`h-5 w-5 ${stat.color}`} />
              </CardHeader>
              <CardContent>
                <div className="text-3xl font-bold">{stat.value}</div>
                <p className="text-xs text-muted-foreground">{stat.description}</p>
              </CardContent>
            </Card>
          )
        })}
      </div>

      {/* Trend Chart */}
      <Card>
        <CardHeader>
          <CardTitle>KPI Trend Overview</CardTitle>
          <CardDescription>Average KPI values over time</CardDescription>
        </CardHeader>
        <CardContent>
          {chartData.length > 0 ? (
            <ResponsiveContainer width="100%" height={250}>
              <AreaChart data={chartData}>
                <defs>
                  <linearGradient id="colorValue" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="5%" stopColor="hsl(var(--chart-1))" stopOpacity={0.3} />
                    <stop offset="95%" stopColor="hsl(var(--chart-1))" stopOpacity={0} />
                  </linearGradient>
                </defs>
                <CartesianGrid strokeDasharray="3 3" vertical={false} />
                <XAxis dataKey="month" tick={{ fontSize: 12 }} />
                <YAxis tick={{ fontSize: 12 }} />
                <Tooltip
                  contentStyle={{
                    backgroundColor: 'hsl(var(--background))',
                    border: '1px solid hsl(var(--border))',
                    borderRadius: '8px',
                  }}
                  formatter={(value: number) => [value.toFixed(1), 'Avg Value']}
                />
                <Area
                  type="monotone"
                  dataKey="avgValue"
                  stroke="hsl(var(--chart-1))"
                  fillOpacity={1}
                  fill="url(#colorValue)"
                />
              </AreaChart>
            </ResponsiveContainer>
          ) : (
            <div className="flex items-center justify-center h-[250px] text-muted-foreground">
              No KPI data available yet
            </div>
          )}
        </CardContent>
      </Card>
    </div>
  )
}
