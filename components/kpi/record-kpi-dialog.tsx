'use client'

import { useState } from 'react'
import { createClient } from '@/lib/supabase/client'
import { useRouter } from 'next/navigation'
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from '@/components/ui/dialog'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { Textarea } from '@/components/ui/textarea'

interface KPI {
  id: number
  name: string
  unit: string | null
  target_value: number | null
}

interface KPIAssignment {
  id: number
}

interface RecordKPIDialogProps {
  kpi: KPI
  assignment: KPIAssignment
  open: boolean
  onOpenChange: (open: boolean) => void
}

export function RecordKPIDialog({ kpi, assignment, open, onOpenChange }: RecordKPIDialogProps) {
  const [isLoading, setIsLoading] = useState(false)
  const [value, setValue] = useState('')
  const [periodStart, setPeriodStart] = useState(
    new Date(new Date().getFullYear(), new Date().getMonth(), 1).toISOString().split('T')[0]
  )
  const [periodEnd, setPeriodEnd] = useState(new Date().toISOString().split('T')[0])
  const [notes, setNotes] = useState('')
  const router = useRouter()

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    if (!value) return

    setIsLoading(true)

    const supabase = createClient()

    const { error } = await supabase.from('kpi_values').insert({
      kpi_assignment_id: assignment.id,
      value: parseFloat(value),
      period_start: periodStart,
      period_end: periodEnd,
      notes: notes || null,
    })

    if (error) {
      console.error('Error recording KPI value:', error)
    }

    setIsLoading(false)
    onOpenChange(false)
    setValue('')
    setNotes('')
    router.refresh()
  }

  const getUnitLabel = () => {
    switch (kpi.unit) {
      case 'percentage':
        return '%'
      case 'currency':
        return '$'
      case 'hours':
        return 'hours'
      default:
        return ''
    }
  }

  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent className="sm:max-w-[425px]">
        <DialogHeader>
          <DialogTitle>Record KPI Value</DialogTitle>
          <DialogDescription>
            Record a new value for {kpi.name}
            {kpi.target_value && ` (Target: ${kpi.target_value}${getUnitLabel()})`}
          </DialogDescription>
        </DialogHeader>
        <form onSubmit={handleSubmit}>
          <div className="grid gap-4 py-4">
            <div className="grid gap-2">
              <Label htmlFor="value">Value *</Label>
              <div className="relative">
                <Input
                  id="value"
                  type="number"
                  step="0.01"
                  value={value}
                  onChange={(e) => setValue(e.target.value)}
                  placeholder={kpi.target_value?.toString() || '0'}
                  required
                  className={kpi.unit === 'currency' ? 'pl-7' : ''}
                />
                {kpi.unit === 'currency' && (
                  <span className="absolute left-3 top-1/2 -translate-y-1/2 text-muted-foreground">
                    $
                  </span>
                )}
                {(kpi.unit === 'percentage' || kpi.unit === 'hours') && (
                  <span className="absolute right-3 top-1/2 -translate-y-1/2 text-muted-foreground text-sm">
                    {getUnitLabel()}
                  </span>
                )}
              </div>
            </div>
            <div className="grid grid-cols-2 gap-4">
              <div className="grid gap-2">
                <Label htmlFor="start">Period Start</Label>
                <Input
                  id="start"
                  type="date"
                  value={periodStart}
                  onChange={(e) => setPeriodStart(e.target.value)}
                />
              </div>
              <div className="grid gap-2">
                <Label htmlFor="end">Period End</Label>
                <Input
                  id="end"
                  type="date"
                  value={periodEnd}
                  onChange={(e) => setPeriodEnd(e.target.value)}
                />
              </div>
            </div>
            <div className="grid gap-2">
              <Label htmlFor="notes">Notes (Optional)</Label>
              <Textarea
                id="notes"
                value={notes}
                onChange={(e) => setNotes(e.target.value)}
                placeholder="Any additional context..."
                rows={2}
              />
            </div>
          </div>
          <DialogFooter>
            <Button type="button" variant="outline" onClick={() => onOpenChange(false)}>
              Cancel
            </Button>
            <Button type="submit" disabled={isLoading || !value}>
              {isLoading ? 'Recording...' : 'Record Value'}
            </Button>
          </DialogFooter>
        </form>
      </DialogContent>
    </Dialog>
  )
}
