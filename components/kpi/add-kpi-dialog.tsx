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
  DialogTrigger,
} from '@/components/ui/dialog'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { Textarea } from '@/components/ui/textarea'
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from '@/components/ui/select'
import { Checkbox } from '@/components/ui/checkbox'

interface Division {
  id: number
  name: string
}

interface Department {
  id: number
  name: string
  division_id: number
}

interface Post {
  id: number
  title: string
}

interface AddKPIDialogProps {
  divisions: Division[]
  departments: Department[]
  posts: Post[]
  children: React.ReactNode
}

export function AddKPIDialog({ divisions, departments, posts, children }: AddKPIDialogProps) {
  const [open, setOpen] = useState(false)
  const [isLoading, setIsLoading] = useState(false)
  const [name, setName] = useState('')
  const [description, setDescription] = useState('')
  const [unit, setUnit] = useState<string>('number')
  const [targetValue, setTargetValue] = useState('')
  const [warningThreshold, setWarningThreshold] = useState('')
  const [criticalThreshold, setCriticalThreshold] = useState('')
  const [higherIsBetter, setHigherIsBetter] = useState(true)
  const [assignType, setAssignType] = useState<'division' | 'department' | 'post'>('division')
  const [assignId, setAssignId] = useState('')
  const router = useRouter()

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setIsLoading(true)

    const supabase = createClient()

    // Create KPI
    const { data: kpi, error: kpiError } = await supabase
      .from('kpis')
      .insert({
        name,
        description: description || null,
        unit,
        target_value: targetValue ? parseFloat(targetValue) : null,
        warning_threshold: warningThreshold ? parseFloat(warningThreshold) : null,
        critical_threshold: criticalThreshold ? parseFloat(criticalThreshold) : null,
        higher_is_better: higherIsBetter,
      })
      .select()
      .single()

    if (kpiError) {
      console.error('Error creating KPI:', kpiError)
      setIsLoading(false)
      return
    }

    // Create assignment if selected
    if (assignId && kpi) {
      const assignmentData: Record<string, number> = { kpi_id: kpi.id }
      if (assignType === 'division') assignmentData.division_id = parseInt(assignId)
      if (assignType === 'department') assignmentData.department_id = parseInt(assignId)
      if (assignType === 'post') assignmentData.post_id = parseInt(assignId)

      await supabase.from('kpi_assignments').insert(assignmentData)
    }

    setIsLoading(false)
    setOpen(false)
    resetForm()
    router.refresh()
  }

  const resetForm = () => {
    setName('')
    setDescription('')
    setUnit('number')
    setTargetValue('')
    setWarningThreshold('')
    setCriticalThreshold('')
    setHigherIsBetter(true)
    setAssignType('division')
    setAssignId('')
  }

  return (
    <Dialog open={open} onOpenChange={setOpen}>
      <DialogTrigger asChild>{children}</DialogTrigger>
      <DialogContent className="sm:max-w-[500px]">
        <DialogHeader>
          <DialogTitle>Add New KPI</DialogTitle>
          <DialogDescription>
            Create a new key performance indicator
          </DialogDescription>
        </DialogHeader>
        <form onSubmit={handleSubmit}>
          <div className="grid gap-4 py-4 max-h-[60vh] overflow-y-auto pr-2">
            <div className="grid gap-2">
              <Label htmlFor="name">KPI Name *</Label>
              <Input
                id="name"
                value={name}
                onChange={(e) => setName(e.target.value)}
                placeholder="e.g., Production Output"
                required
              />
            </div>
            <div className="grid gap-2">
              <Label htmlFor="description">Description</Label>
              <Textarea
                id="description"
                value={description}
                onChange={(e) => setDescription(e.target.value)}
                placeholder="Describe what this KPI measures..."
                rows={2}
              />
            </div>
            <div className="grid grid-cols-2 gap-4">
              <div className="grid gap-2">
                <Label htmlFor="unit">Unit</Label>
                <Select value={unit} onValueChange={setUnit}>
                  <SelectTrigger>
                    <SelectValue />
                  </SelectTrigger>
                  <SelectContent>
                    <SelectItem value="number">Number</SelectItem>
                    <SelectItem value="percentage">Percentage</SelectItem>
                    <SelectItem value="currency">Currency</SelectItem>
                    <SelectItem value="hours">Hours</SelectItem>
                  </SelectContent>
                </Select>
              </div>
              <div className="grid gap-2">
                <Label htmlFor="target">Target Value</Label>
                <Input
                  id="target"
                  type="number"
                  step="0.01"
                  value={targetValue}
                  onChange={(e) => setTargetValue(e.target.value)}
                  placeholder="100"
                />
              </div>
            </div>
            <div className="grid grid-cols-2 gap-4">
              <div className="grid gap-2">
                <Label htmlFor="warning">Warning Threshold</Label>
                <Input
                  id="warning"
                  type="number"
                  step="0.01"
                  value={warningThreshold}
                  onChange={(e) => setWarningThreshold(e.target.value)}
                  placeholder="90"
                />
              </div>
              <div className="grid gap-2">
                <Label htmlFor="critical">Critical Threshold</Label>
                <Input
                  id="critical"
                  type="number"
                  step="0.01"
                  value={criticalThreshold}
                  onChange={(e) => setCriticalThreshold(e.target.value)}
                  placeholder="80"
                />
              </div>
            </div>
            <div className="flex items-center space-x-2">
              <Checkbox
                id="higher"
                checked={higherIsBetter}
                onCheckedChange={(checked) => setHigherIsBetter(checked === true)}
              />
              <Label htmlFor="higher" className="text-sm font-normal">
                Higher values are better
              </Label>
            </div>
            
            <div className="border-t pt-4">
              <Label className="text-sm font-medium">Assign To (Optional)</Label>
              <div className="grid grid-cols-2 gap-4 mt-2">
                <Select value={assignType} onValueChange={(v) => {
                  setAssignType(v as typeof assignType)
                  setAssignId('')
                }}>
                  <SelectTrigger>
                    <SelectValue />
                  </SelectTrigger>
                  <SelectContent>
                    <SelectItem value="division">Division</SelectItem>
                    <SelectItem value="department">Department</SelectItem>
                    <SelectItem value="post">Post</SelectItem>
                  </SelectContent>
                </Select>
                <Select value={assignId} onValueChange={setAssignId}>
                  <SelectTrigger>
                    <SelectValue placeholder="Select..." />
                  </SelectTrigger>
                  <SelectContent>
                    {assignType === 'division' &&
                      divisions.map((d) => (
                        <SelectItem key={d.id} value={d.id.toString()}>
                          {d.name}
                        </SelectItem>
                      ))}
                    {assignType === 'department' &&
                      departments.map((d) => (
                        <SelectItem key={d.id} value={d.id.toString()}>
                          {d.name}
                        </SelectItem>
                      ))}
                    {assignType === 'post' &&
                      posts.map((p) => (
                        <SelectItem key={p.id} value={p.id.toString()}>
                          {p.title}
                        </SelectItem>
                      ))}
                  </SelectContent>
                </Select>
              </div>
            </div>
          </div>
          <DialogFooter>
            <Button type="button" variant="outline" onClick={() => setOpen(false)}>
              Cancel
            </Button>
            <Button type="submit" disabled={isLoading || !name}>
              {isLoading ? 'Creating...' : 'Create KPI'}
            </Button>
          </DialogFooter>
        </form>
      </DialogContent>
    </Dialog>
  )
}
