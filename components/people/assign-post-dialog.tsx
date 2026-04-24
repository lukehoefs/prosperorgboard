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
import { Label } from '@/components/ui/label'
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from '@/components/ui/select'
import { Checkbox } from '@/components/ui/checkbox'

interface Person {
  id: number
  name: string
}

interface Post {
  id: number
  title: string
  division: { name: string } | null
  department: { name: string } | null
}

interface AssignPostDialogProps {
  person: Person
  posts: Post[]
  open: boolean
  onOpenChange: (open: boolean) => void
}

export function AssignPostDialog({ person, posts, open, onOpenChange }: AssignPostDialogProps) {
  const [isLoading, setIsLoading] = useState(false)
  const [postId, setPostId] = useState<string>('')
  const [isPrimary, setIsPrimary] = useState(true)
  const router = useRouter()

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    if (!postId) return

    setIsLoading(true)

    const supabase = createClient()

    const { error } = await supabase.from('post_assignments').insert({
      person_id: person.id,
      post_id: parseInt(postId),
      is_primary: isPrimary,
    })

    if (error) {
      console.error('Error assigning post:', error)
    }

    setIsLoading(false)
    onOpenChange(false)
    setPostId('')
    router.refresh()
  }

  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent className="sm:max-w-[425px]">
        <DialogHeader>
          <DialogTitle>Assign Post</DialogTitle>
          <DialogDescription>
            Assign a post to {person.name}
          </DialogDescription>
        </DialogHeader>
        <form onSubmit={handleSubmit}>
          <div className="grid gap-4 py-4">
            <div className="grid gap-2">
              <Label htmlFor="post">Select Post</Label>
              <Select value={postId} onValueChange={setPostId}>
                <SelectTrigger>
                  <SelectValue placeholder="Choose a post" />
                </SelectTrigger>
                <SelectContent>
                  {posts.map((post) => (
                    <SelectItem key={post.id} value={post.id.toString()}>
                      {post.title}
                      {post.division && ` - ${post.division.name}`}
                    </SelectItem>
                  ))}
                </SelectContent>
              </Select>
            </div>
            <div className="flex items-center space-x-2">
              <Checkbox
                id="primary"
                checked={isPrimary}
                onCheckedChange={(checked) => setIsPrimary(checked === true)}
              />
              <Label htmlFor="primary" className="text-sm font-normal">
                This is their primary post
              </Label>
            </div>
          </div>
          <DialogFooter>
            <Button type="button" variant="outline" onClick={() => onOpenChange(false)}>
              Cancel
            </Button>
            <Button type="submit" disabled={isLoading || !postId}>
              {isLoading ? 'Assigning...' : 'Assign Post'}
            </Button>
          </DialogFooter>
        </form>
      </DialogContent>
    </Dialog>
  )
}
