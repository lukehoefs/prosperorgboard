'use client'

import { BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer } from 'recharts'

interface KPIData {
  id: number
  value: number
  period_start: string
  period_end: string
  kpi_assignments: {
    kpi: {
      name: string
      unit: string | null
      target_value: number | null
    } | null
  } | null
}

interface DashboardKPIChartProps {
  data: KPIData[]
}

export function DashboardKPIChart({ data }: DashboardKPIChartProps) {
  // Group by KPI name and get latest values
  const groupedData = data.reduce((acc, item) => {
    const kpiName = item.kpi_assignments?.kpi?.name || 'Unknown'
    if (!acc[kpiName]) {
      acc[kpiName] = {
        name: kpiName,
        value: item.value,
        target: item.kpi_assignments?.kpi?.target_value || 0,
        unit: item.kpi_assignments?.kpi?.unit || '',
      }
    }
    return acc
  }, {} as Record<string, { name: string; value: number; target: number; unit: string }>)

  const chartData = Object.values(groupedData).slice(0, 5)

  if (chartData.length === 0) {
    return (
      <div className="flex items-center justify-center h-[300px] text-muted-foreground">
        No KPI data available yet
      </div>
    )
  }

  return (
    <ResponsiveContainer width="100%" height={300}>
      <BarChart data={chartData} layout="vertical" margin={{ left: 20, right: 20 }}>
        <CartesianGrid strokeDasharray="3 3" horizontal={true} vertical={false} />
        <XAxis type="number" />
        <YAxis 
          dataKey="name" 
          type="category" 
          width={100}
          tick={{ fontSize: 12 }}
        />
        <Tooltip
          contentStyle={{
            backgroundColor: 'hsl(var(--background))',
            border: '1px solid hsl(var(--border))',
            borderRadius: '8px',
          }}
          formatter={(value: number, name: string) => [
            value.toLocaleString(),
            name === 'value' ? 'Actual' : 'Target',
          ]}
        />
        <Bar dataKey="value" fill="hsl(var(--chart-1))" radius={[0, 4, 4, 0]} />
        <Bar dataKey="target" fill="hsl(var(--chart-2))" radius={[0, 4, 4, 0]} />
      </BarChart>
    </ResponsiveContainer>
  )
}
