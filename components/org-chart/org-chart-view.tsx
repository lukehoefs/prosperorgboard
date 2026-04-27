'use client'

import { useCallback, useMemo, useState } from 'react'
import ReactFlow, {
  Node,
  Edge,
  Controls,
  Background,
  useNodesState,
  useEdgesState,
  Panel,
  MarkerType,
  ConnectionMode,
} from 'reactflow'
import 'reactflow/dist/style.css'
import type { Division, Department, Section, Post, Person } from '@/lib/types'
import { OrgChartNode } from './org-chart-node'
import { Button } from '@/components/ui/button'
import { Badge } from '@/components/ui/badge'
import { OrgChartSidebar } from './org-chart-sidebar'
import { ZoomIn, ZoomOut, Maximize2 } from 'lucide-react'

interface OrgChartViewProps {
  initialData: {
    divisions: Division[]
    departments: Department[]
    sections: Section[]
    posts: Post[]
    people: Person[]
    assignments: Array<{ id: number; post_id: number; person_id: number; is_primary: boolean }>
  }
}

const nodeTypes = {
  orgNode: OrgChartNode,
}

export function OrgChartView({ initialData }: OrgChartViewProps) {
  const [selectedNode, setSelectedNode] = useState<Node | null>(null)
  const [viewMode, setViewMode] = useState<'full' | 'divisions' | 'production'>('full')

  // Create person lookup
  const personLookup = useMemo(() => {
    const lookup: Record<number, Person> = {}
    initialData.people.forEach((p) => {
      lookup[p.id] = p
    })
    return lookup
  }, [initialData.people])

  // Create post assignments lookup
  const postAssignmentsLookup = useMemo(() => {
    const lookup: Record<number, Person[]> = {}
    initialData.assignments.forEach((a) => {
      if (!lookup[a.post_id]) {
        lookup[a.post_id] = []
      }
      if (personLookup[a.person_id]) {
        lookup[a.post_id].push(personLookup[a.person_id])
      }
    })
    return lookup
  }, [initialData.assignments, personLookup])

  // Build nodes and edges
  const { initialNodes, initialEdges } = useMemo(() => {
    const nodes: Node[] = []
    const edges: Edge[] = []

    // Executive node at top
    nodes.push({
      id: 'executive',
      type: 'orgNode',
      position: { x: 500, y: 0 },
      data: {
        label: 'Executive Council',
        subtitle: 'Prosper Manufacturing',
        nodeType: 'executive',
        color: '#ec4899',
      },
    })

    // Executive posts
    const executivePosts = initialData.posts.filter((p) => p.is_executive)
    executivePosts.forEach((post, index) => {
      const assignedPeople = postAssignmentsLookup[post.id] || []
      nodes.push({
        id: `post-${post.id}`,
        type: 'orgNode',
        position: { x: 100 + index * 180, y: 100 },
        data: {
          label: post.title,
          subtitle: assignedPeople.map((p) => p.name).join(', ') || 'Vacant',
          nodeType: 'post',
          color: '#ec4899',
          postId: post.id,
        },
      })
      edges.push({
        id: `edge-exec-${post.id}`,
        source: 'executive',
        target: `post-${post.id}`,
        type: 'smoothstep',
        markerEnd: { type: MarkerType.ArrowClosed },
      })
    })

    // Division nodes
    const divisionYStart = 250
    initialData.divisions.forEach((division, index) => {
      const xPos = 100 + index * 180

      nodes.push({
        id: `division-${division.id}`,
        type: 'orgNode',
        position: { x: xPos, y: divisionYStart },
        data: {
          label: `Div ${division.division_number}`,
          subtitle: division.name,
          nodeType: 'division',
          color: division.color,
          divisionId: division.id,
        },
      })

      // Connect to executive
      edges.push({
        id: `edge-exec-div-${division.id}`,
        source: 'executive',
        target: `division-${division.id}`,
        type: 'smoothstep',
        style: { stroke: division.color },
      })

      // Get departments for this division
      const divDepartments = initialData.departments.filter((d) => d.division_id === division.id)
      divDepartments.forEach((dept, deptIndex) => {
        const deptXPos = xPos + (deptIndex - (divDepartments.length - 1) / 2) * 160

        nodes.push({
          id: `dept-${dept.id}`,
          type: 'orgNode',
          position: { x: deptXPos, y: divisionYStart + 120 },
          data: {
            label: dept.name,
            nodeType: 'department',
            color: division.color,
            departmentId: dept.id,
          },
        })

        edges.push({
          id: `edge-div-dept-${dept.id}`,
          source: `division-${division.id}`,
          target: `dept-${dept.id}`,
          type: 'smoothstep',
          style: { stroke: division.color, opacity: 0.6 },
        })

        // Get sections for this department
        const deptSections = initialData.sections.filter((s) => s.department_id === dept.id)
        deptSections.forEach((section, secIndex) => {
          const secXPos = deptXPos + (secIndex - (deptSections.length - 1) / 2) * 140

          nodes.push({
            id: `section-${section.id}`,
            type: 'orgNode',
            position: { x: secXPos, y: divisionYStart + 240 },
            data: {
              label: section.name,
              subtitle: section.section_type,
              nodeType: 'section',
              color: division.color,
              sectionId: section.id,
            },
          })

          edges.push({
            id: `edge-dept-sec-${section.id}`,
            source: `dept-${dept.id}`,
            target: `section-${section.id}`,
            type: 'smoothstep',
            style: { stroke: division.color, opacity: 0.4 },
          })
        })
      })
    })

    return { initialNodes: nodes, initialEdges: edges }
  }, [initialData, postAssignmentsLookup])

  const [nodes, setNodes, onNodesChange] = useNodesState(initialNodes)
  const [edges, setEdges, onEdgesChange] = useEdgesState(initialEdges)

  const onNodeClick = useCallback((event: React.MouseEvent, node: Node) => {
    setSelectedNode(node)
  }, [])

  const handleCloseSidebar = useCallback(() => {
    setSelectedNode(null)
  }, [])

  return (
    <div className="flex-1 relative">
      <ReactFlow
        nodes={nodes}
        edges={edges}
        onNodesChange={onNodesChange}
        onEdgesChange={onEdgesChange}
        onNodeClick={onNodeClick}
        nodeTypes={nodeTypes}
        connectionMode={ConnectionMode.Loose}
        fitView
        fitViewOptions={{ padding: 0.2 }}
        minZoom={0.1}
        maxZoom={2}
        className="bg-background"
      >
        <Background color="var(--border)" gap={20} />
        <Controls showInteractive={false} />
        
        <Panel position="top-left" className="flex gap-2">
          <Badge
            variant={viewMode === 'full' ? 'default' : 'outline'}
            className="cursor-pointer"
            onClick={() => setViewMode('full')}
          >
            Full View
          </Badge>
          <Badge
            variant={viewMode === 'divisions' ? 'default' : 'outline'}
            className="cursor-pointer"
            onClick={() => setViewMode('divisions')}
          >
            Divisions Only
          </Badge>
          <Badge
            variant={viewMode === 'production' ? 'default' : 'outline'}
            className="cursor-pointer"
            onClick={() => setViewMode('production')}
          >
            Production Focus
          </Badge>
        </Panel>

        <Panel position="top-right" className="flex gap-1">
          <Button size="icon" variant="outline" className="h-8 w-8 bg-card border-border/50 hover:border-primary/50">
            <ZoomIn className="h-4 w-4" />
          </Button>
          <Button size="icon" variant="outline" className="h-8 w-8 bg-card border-border/50 hover:border-primary/50">
            <ZoomOut className="h-4 w-4" />
          </Button>
          <Button size="icon" variant="outline" className="h-8 w-8 bg-card border-border/50 hover:border-primary/50">
            <Maximize2 className="h-4 w-4" />
          </Button>
        </Panel>
      </ReactFlow>

      {selectedNode && (
        <OrgChartSidebar
          node={selectedNode}
          data={initialData}
          onClose={handleCloseSidebar}
        />
      )}
    </div>
  )
}
