import { createClient } from '@/lib/supabase/server'
import { PeopleTable } from '@/components/people/people-table'
import { AddPersonDialog } from '@/components/people/add-person-dialog'
import { Button } from '@/components/ui/button'
import { Plus } from 'lucide-react'

async function getPeople() {
  const supabase = await createClient()
  
  const { data: people } = await supabase
    .from('people')
    .select(`
      *,
      post_assignments(
        id,
        is_primary,
        post:posts(
          id,
          title,
          division:divisions(name)
        )
      )
    `)
    .order('name')

  return people || []
}

async function getPosts() {
  const supabase = await createClient()
  
  const { data: posts } = await supabase
    .from('posts')
    .select(`
      id,
      title,
      division:divisions(name),
      department:departments(name)
    `)
    .order('title')

  return posts || []
}

export default async function PeoplePage() {
  const [people, posts] = await Promise.all([getPeople(), getPosts()])

  return (
    <div className="p-4 md:p-6 space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-2xl font-bold">People</h1>
          <p className="text-muted-foreground">Manage employees and their post assignments</p>
        </div>
        <AddPersonDialog posts={posts}>
          <Button>
            <Plus className="h-4 w-4 mr-2" />
            Add Person
          </Button>
        </AddPersonDialog>
      </div>

      <PeopleTable people={people} posts={posts} />
    </div>
  )
}
