'use client'

import { memo } from 'react'
import { Handle, Position, NodeProps } from 'reactflow'
import { cn } from '@/lib/utils'

interface OrgNodeData {
  label: string
  subtitle?: string
  nodeType: 'executive' | 'division' | 'department' | 'section' | 'post'
  color?: string
  postId?: number
  divisionId?: number
  departmentId?: number
  sectionId?: number
}

function OrgChartNodeComponent({ data, selected }: NodeProps<OrgNodeData>) {
  const { label, subtitle, nodeType, color = '#3b82f6' } = data

  const nodeStyles = {
    executive: 'min-w-[200px] bg-gradient-to-br from-primary to-primary/80 text-primary-foreground',
    division: 'min-w-[150px]',
    department: 'min-w-[130px]',
    section: 'min-w-[120px]',
    post: 'min-w-[150px]',
  }

  const isTopLevel = nodeType === 'executive'

  return (
    <div
      className={cn(
        'px-4 py-3 rounded-lg border-2 shadow-lg transition-all cursor-pointer hover:scale-105',
        nodeStyles[nodeType],
        selected && 'ring-2 ring-primary ring-offset-2 ring-offset-background',
        nodeType !== 'executive' && 'bg-card'
      )}
      style={{
        borderColor: nodeType !== 'executive' ? color : 'transparent',
      }}
    >
      {!isTopLevel && (
        <Handle
          type="target"
          position={Position.Top}
          className="!bg-transparent !border-2 !w-3 !h-3"
          style={{ borderColor: color }}
        />
      )}
      
      <div className="text-center">
        <p
          className={cn(
            'font-semibold text-sm leading-tight',
            nodeType === 'executive' ? 'text-white' : 'text-foreground'
          )}
        >
          {label}
        </p>
        {subtitle && (
          <p
            className={cn(
              'text-xs mt-1 leading-tight',
              nodeType === 'executive' ? 'text-white/80' : 'text-muted-foreground'
            )}
          >
            {subtitle}
          </p>
        )}
      </div>

      <Handle
        type="source"
        position={Position.Bottom}
        className="!bg-transparent !border-2 !w-3 !h-3"
        style={{ borderColor: nodeType === 'executive' ? '#fff' : color }}
      />
    </div>
  )
}

export const OrgChartNode = memo(OrgChartNodeComponent)
