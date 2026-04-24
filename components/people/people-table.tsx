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
  AlertDialog,
  AlertDialogAction,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogHeader,
  AlertDialogTitle,
} from '@/components/ui/alert-dialog'
import { MoreHorizontal, Search, Pencil, Trash2, UserPlus } from 'lucide-react'
import { EditPersonDialog } from './edit-person-dialog'
import { AssignPostDialog } from './assign-post-dialog'

interface PersonWithAssignments {
  id: number
  name: string
  email: string | null
  phone: string | null
  status: 'active' | 'inactive' | 'on_leave'
  post_assignments: Array<{
    id: number
    is_primary: boolean
    post: {
      id: number
      title: string
      division: { name: string } | null
    } | null
  }>
}

interface Post {
  id: number
  title: string
  division: { name: string } | null
  department: { name: string } | null
}

interface PeopleTableProps {
  people: PersonWithAssignments[]
  posts: Post[]
}

export function PeopleTable({ people, posts }: PeopleTableProps) {
  const [search, setSearch] = useState('')
  const [deleteId, setDeleteId] = useState<number | null>(null)
  const [editPerson, setEditPerson] = useState<PersonWithAssignments | null>(null)
  const [assignPerson, setAssignPerson] = useState<PersonWithAssignments | null>(null)
  const router = useRouter()

  const filteredPeople = people.filter((person) =>
    person.name.toLowerCase().includes(search.toLowerCase()) ||
    person.email?.toLowerCase().includes(search.toLowerCase())
  )

  const handleDelete = async () => {
    if (!deleteId) return

    const supabase = createClient()
    await supabase.from('people').delete().eq('id', deleteId)
    setDeleteId(null)
    router.refresh()
  }

  const statusColors = {
    active: 'bg-green-100 text-green-800',
    inactive: 'bg-gray-100 text-gray-800',
    on_leave: 'bg-amber-100 text-amber-800',
  }

  return (
    <>
      <div className="flex items-center gap-4 mb-4">
        <div className="relative flex-1 max-w-sm">
          <Search className="absolute left-3 top-1/2 -translate-y-1/2 h-4 w-4 text-muted-foreground" />
          <Input
            placeholder="Search people..."
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            className="pl-9"
          />
        </div>
        <Badge variant="secondary">{filteredPeople.length} people</Badge>
      </div>

      <div className="border rounded-lg">
        <Table>
          <TableHeader>
            <TableRow>
              <TableHead>Name</TableHead>
              <TableHead>Email</TableHead>
              <TableHead>Status</TableHead>
              <TableHead>Posts</TableHead>
              <TableHead className="w-[70px]"></TableHead>
            </TableRow>
          </TableHeader>
          <TableBody>
            {filteredPeople.map((person) => (
              <TableRow key={person.id}>
                <TableCell className="font-medium">
                  <div className="flex items-center gap-3">
                    <div className="w-8 h-8 rounded-full bg-primary/10 flex items-center justify-center text-primary font-medium text-sm">
                      {person.name.charAt(0)}
                    </div>
                    {person.name}
                  </div>
                </TableCell>
                <TableCell className="text-muted-foreground">
                  {person.email || '-'}
                </TableCell>
                <TableCell>
                  <Badge variant="secondary" className={statusColors[person.status]}>
                    {person.status.replace('_', ' ')}
                  </Badge>
                </TableCell>
                <TableCell>
                  <div className="flex flex-wrap gap-1">
                    {person.post_assignments.slice(0, 2).map((assignment) => (
                      <Badge key={assignment.id} variant="outline" className="text-xs">
                        {assignment.post?.title}
                      </Badge>
                    ))}
                    {person.post_assignments.length > 2 && (
                      <Badge variant="outline" className="text-xs">
                        +{person.post_assignments.length - 2}
                      </Badge>
                    )}
                    {person.post_assignments.length === 0 && (
                      <span className="text-muted-foreground text-sm">No posts</span>
                    )}
                  </div>
                </TableCell>
                <TableCell>
                  <DropdownMenu>
                    <DropdownMenuTrigger asChild>
                      <Button variant="ghost" size="icon" className="h-8 w-8">
                        <MoreHorizontal className="h-4 w-4" />
                      </Button>
                    </DropdownMenuTrigger>
                    <DropdownMenuContent align="end">
                      <DropdownMenuItem onClick={() => setEditPerson(person)}>
                        <Pencil className="mr-2 h-4 w-4" />
                        Edit
                      </DropdownMenuItem>
                      <DropdownMenuItem onClick={() => setAssignPerson(person)}>
                        <UserPlus className="mr-2 h-4 w-4" />
                        Assign Post
                      </DropdownMenuItem>
                      <DropdownMenuSeparator />
                      <DropdownMenuItem
                        onClick={() => setDeleteId(person.id)}
                        className="text-destructive"
                      >
                        <Trash2 className="mr-2 h-4 w-4" />
                        Delete
                      </DropdownMenuItem>
                    </DropdownMenuContent>
                  </DropdownMenu>
                </TableCell>
              </TableRow>
            ))}
            {filteredPeople.length === 0 && (
              <TableRow>
                <TableCell colSpan={5} className="text-center py-8 text-muted-foreground">
                  No people found
                </TableCell>
              </TableRow>
            )}
          </TableBody>
        </Table>
      </div>

      {/* Delete Confirmation */}
      <AlertDialog open={deleteId !== null} onOpenChange={() => setDeleteId(null)}>
        <AlertDialogContent>
          <AlertDialogHeader>
            <AlertDialogTitle>Delete Person</AlertDialogTitle>
            <AlertDialogDescription>
              Are you sure you want to delete this person? This action cannot be undone
              and will remove all their post assignments.
            </AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter>
            <AlertDialogCancel>Cancel</AlertDialogCancel>
            <AlertDialogAction onClick={handleDelete} className="bg-destructive text-destructive-foreground">
              Delete
            </AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>

      {/* Edit Dialog */}
      {editPerson && (
        <EditPersonDialog
          person={editPerson}
          open={true}
          onOpenChange={(open) => !open && setEditPerson(null)}
        />
      )}

      {/* Assign Post Dialog */}
      {assignPerson && (
        <AssignPostDialog
          person={assignPerson}
          posts={posts}
          open={true}
          onOpenChange={(open) => !open && setAssignPerson(null)}
        />
      )}
    </>
  )
}
