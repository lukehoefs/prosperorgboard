import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card'
import { Button } from '@/components/ui/button'
import Link from 'next/link'
import { AlertTriangle } from 'lucide-react'
import { ProsperLogo } from '@/components/prosper-logo'

export default function AuthErrorPage() {
  return (
    <div className="flex min-h-svh w-full items-center justify-center bg-background p-6">
      {/* Background effect */}
      <div className="fixed inset-0 bg-gradient-to-br from-destructive/5 via-transparent to-transparent pointer-events-none" />
      <div className="fixed top-1/3 right-1/3 w-[500px] h-[500px] bg-destructive/10 rounded-full blur-3xl opacity-20 pointer-events-none" />
      
      <div className="relative w-full max-w-sm">
        <div className="flex flex-col gap-6">
          <div className="flex justify-center">
            <ProsperLogo size="lg" />
          </div>
          <Card className="bg-card border-border/50">
            <CardHeader className="text-center">
              <div className="mx-auto mb-4 w-12 h-12 rounded-full bg-destructive/10 flex items-center justify-center">
                <AlertTriangle className="h-6 w-6 text-destructive" />
              </div>
              <CardTitle className="text-xl text-foreground">Authentication Error</CardTitle>
              <CardDescription>
                There was a problem signing you in.
              </CardDescription>
            </CardHeader>
            <CardContent className="text-center">
              <p className="text-sm text-muted-foreground mb-4">
                Please try again or contact support if the problem persists.
              </p>
              <Button asChild className="bg-primary hover:bg-primary/90">
                <Link href="/auth/login">Try Again</Link>
              </Button>
            </CardContent>
          </Card>
        </div>
      </div>
    </div>
  )
}
