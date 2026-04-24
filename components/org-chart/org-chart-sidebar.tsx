'use client'

import { Node } from 'reactflow'
import { Button } from '@/components/ui/button'
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card'
import { Badge } from '@/components/ui/badge'
import { X, Edit, Trash2, Plus, Users } from 'lucide-react'
import type { Division, Department, Section, Post, Person } from '@/lib/types'
import Link from 'next/link'

interface OrgChartSidebarProps {
  node: Node
  data: {
    divisions: Division[]
    departments: Department[]
    sections: Section[]
    posts: Post[]
    people: Person[]
    assignments: Array<{ id: number; post_id: number; person_id: number; is_primary: boolean }>
  }
  onClose: () => void
}

export function OrgChartSidebar({ node, data, onClose }: OrgChartSidebarProps) {
  const nodeData = node.data as {
    label: string
    subtitle?: string
    nodeType: string
    color?: string
    postId?: number
    divisionId?: number
    departmentId?: number
    sectionId?: number
  }

  // Get relevant data based on node type
  const getNodeDetails = () => {
    if (nodeData.divisionId) {
      const division = data.divisions.find((d) => d.id === nodeData.divisionId)
      const departments = data.departments.filter((d) => d.division_id === nodeData.divisionId)
      const divisionPosts = data.posts.filter((p) => p.division_id === nodeData.divisionId)
      
      return {
        type: 'Division',
        item: division,
        children: departments,
        posts: divisionPosts,
      }
    }

    if (nodeData.departmentId) {
      const department = data.departments.find((d) => d.id === nodeData.departmentId)
      const sections = data.sections.filter((s) => s.department_id === nodeData.departmentId)
      const deptPosts = data.posts.filter((p) => p.department_id === nodeData.departmentId)
      
      return {
        type: 'Department',
        item: department,
        children: sections,
        posts: deptPosts,
      }
    }

    if (nodeData.sectionId) {
      const section = data.sections.find((s) => s.id === nodeData.sectionId)
      const sectionPosts = data.posts.filter((p) => p.section_id === nodeData.sectionId)
      
      return {
        type: 'Section',
        item: section,
        posts: sectionPosts,
      }
    }

    if (nodeData.postId) {
      const post = data.posts.find((p) => p.id === nodeData.postId)
      const assignments = data.assignments.filter((a) => a.post_id === nodeData.postId)
      const assignedPeople = assignments.map((a) => 
        data.people.find((p) => p.id === a.person_id)
      ).filter(Boolean)
      
      return {
        type: 'Post',
        item: post,
        people: assignedPeople,
      }
    }

    return {
      type: 'Executive',
      item: { name: 'Executive Council' },
    }
  }

  const details = getNodeDetails()

  return (
    <div className="absolute right-0 top-0 bottom-0 w-80 bg-background border-l shadow-lg z-50 overflow-y-auto">
      <div className="sticky top-0 bg-background border-b p-4 flex items-center justify-between">
        <h3 className="font-semibold">{details.type} Details</h3>
        <Button variant="ghost" size="icon" onClick={onClose}>
          <X className="h-4 w-4" />
        </Button>
      </div>

      <div className="p-4 space-y-4">
        <Card>
          <CardHeader className="pb-2">
            <div className="flex items-center gap-2">
              {nodeData.color && (
                <div
                  className="w-3 h-3 rounded-full"
                  style={{ backgroundColor: nodeData.color }}
                />
              )}
              <CardTitle className="text-lg">{nodeData.label}</CardTitle>
            </div>
            {nodeData.subtitle && (
              <CardDescription>{nodeData.subtitle}</CardDescription>
            )}
          </CardHeader>
          <CardContent>
            <div className="flex gap-2">
              <Button size="sm" variant="outline" className="flex-1">
                <Edit className="h-4 w-4 mr-1" />
                Edit
              </Button>
              <Button size="sm" variant="outline" className="text-destructive">
                <Trash2 className="h-4 w-4" />
              </Button>
            </div>
          </CardContent>
        </Card>

        {/* Children (departments/sections) */}
        {'children' in details && details.children && details.children.length > 0 && (
          <Card>
            <CardHeader className="pb-2">
              <CardTitle className="text-sm font-medium">
                {details.type === 'Division' ? 'Departments' : 'Sections'}
              </CardTitle>
            </CardHeader>
            <CardContent>
              <div className="space-y-2">
                {details.children.map((child: Department | Section) => (
                  <div
                    key={child.id}
                    className="flex items-center justify-between p-2 rounded-md bg-muted/50"
                  >
                    <span className="text-sm">{child.name}</span>
                    <Badge variant="secondary" className="text-xs">
                      {'sort_order' in child ? `#${child.sort_order}` : ''}
                    </Badge>
                  </div>
                ))}
                <Button variant="ghost" size="sm" className="w-full mt-2">
                  <Plus className="h-4 w-4 mr-1" />
                  Add {details.type === 'Division' ? 'Department' : 'Section'}
                </Button>
              </div>
            </CardContent>
          </Card>
        )}

        {/* Posts */}
        {'posts' in details && details.posts && details.posts.length > 0 && (
          <Card>
            <CardHeader className="pb-2">
              <CardTitle className="text-sm font-medium">Posts</CardTitle>
            </CardHeader>
            <CardContent>
              <div className="space-y-2">
                {details.posts.slice(0, 5).map((post: Post) => {
                  const assignments = data.assignments.filter((a) => a.post_id === post.id)
                  const assignedPeople = assignments
                    .map((a) => data.people.find((p) => p.id === a.person_id))
                    .filter(Boolean)

                  return (
                    <div
                      key={post.id}
                      className="p-2 rounded-md bg-muted/50"
                    >
                      <p className="text-sm font-medium">{post.title}</p>
                      <p className="text-xs text-muted-foreground">
                        {assignedPeople.length > 0
                          ? assignedPeople.map((p) => p?.name).join(', ')
                          : 'Vacant'}
                      </p>
                    </div>
                  )
                })}
                {details.posts.length > 5 && (
                  <p className="text-xs text-muted-foreground text-center">
                    +{details.posts.length - 5} more posts
                  </p>
                )}
                <Button variant="ghost" size="sm" className="w-full mt-2">
                  <Plus className="h-4 w-4 mr-1" />
                  Add Post
                </Button>
              </div>
            </CardContent>
          </Card>
        )}

        {/* People assigned to post */}
        {'people' in details && (
          <Card>
            <CardHeader className="pb-2">
              <CardTitle className="text-sm font-medium flex items-center gap-2">
                <Users className="h-4 w-4" />
                Assigned People
              </CardTitle>
            </CardHeader>
            <CardContent>
              {details.people && details.people.length > 0 ? (
                <div className="space-y-2">
                  {details.people.map((person: Person | undefined) => person && (
                    <Link
                      key={person.id}
                      href={`/dashboard/people/${person.id}`}
                      className="flex items-center gap-3 p-2 rounded-md bg-muted/50 hover:bg-muted transition-colors"
                    >
                      <div className="w-8 h-8 rounded-full bg-primary/10 flex items-center justify-center text-primary font-medium text-sm">
                        {person.name.charAt(0)}
                      </div>
                      <div>
                        <p className="text-sm font-medium">{person.name}</p>
                        <p className="text-xs text-muted-foreground">
                          {person.status}
                        </p>
                      </div>
                    </Link>
                  ))}
                </div>
              ) : (
                <p className="text-sm text-muted-foreground">No one assigned</p>
              )}
              <Button variant="ghost" size="sm" className="w-full mt-2">
                <Plus className="h-4 w-4 mr-1" />
                Assign Person
              </Button>
            </CardContent>
          </Card>
        )}

        {/* Quick actions */}
        <Card>
          <CardHeader className="pb-2">
            <CardTitle className="text-sm font-medium">Quick Actions</CardTitle>
          </CardHeader>
          <CardContent className="space-y-2">
            <Button variant="outline" size="sm" className="w-full justify-start">
              View KPIs
            </Button>
            <Button variant="outline" size="sm" className="w-full justify-start">
              Export Data
            </Button>
          </CardContent>
        </Card>
      </div>
    </div>
  )
}
