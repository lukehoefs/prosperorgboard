import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card'
import { Button } from '@/components/ui/button'
import Link from 'next/link'
import { Mail } from 'lucide-react'
import { ProsperLogo } from '@/components/prosper-logo'

export default function SignUpSuccessPage() {
  return (
    <div className="flex min-h-svh w-full items-center justify-center bg-background p-6">
      {/* Background effect */}
      <div className="fixed inset-0 bg-gradient-to-br from-primary/5 via-transparent to-transparent pointer-events-none" />
      <div className="fixed bottom-1/4 left-1/4 w-[500px] h-[500px] bg-emerald-500/10 rounded-full blur-3xl opacity-20 pointer-events-none" />
      
      <div className="relative w-full max-w-sm">
        <div className="flex flex-col gap-6">
          <div className="flex justify-center">
            <ProsperLogo size="lg" />
          </div>
          <Card className="bg-card border-border/50">
            <CardHeader className="text-center">
              <div className="mx-auto mb-4 w-12 h-12 rounded-full bg-emerald-500/10 flex items-center justify-center">
                <Mail className="h-6 w-6 text-emerald-500" />
              </div>
              <CardTitle className="text-xl text-foreground">Check Your Email</CardTitle>
              <CardDescription>
                We&apos;ve sent you a confirmation link to verify your email address.
              </CardDescription>
            </CardHeader>
            <CardContent className="text-center">
              <p className="text-sm text-muted-foreground mb-4">
                Click the link in the email to complete your registration and access the Org Board.
              </p>
              <Button variant="outline" asChild className="border-primary/50 text-foreground hover:bg-primary/10">
                <Link href="/auth/login">Back to Sign In</Link>
              </Button>
            </CardContent>
          </Card>
        </div>
      </div>
    </div>
  )
}
