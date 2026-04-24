import Link from 'next/link'
import { Button } from '@/components/ui/button'
import { Card, CardContent } from '@/components/ui/card'
import { Users, BarChart3, ArrowRight, Network, FileSpreadsheet, Shield } from 'lucide-react'
import Image from 'next/image'

export default function HomePage() {
  return (
    <div className="min-h-screen bg-background">
      {/* Header */}
      <header className="border-b border-border/50 bg-background/95 backdrop-blur supports-[backdrop-filter]:bg-background/60">
        <div className="flex h-16 items-center justify-between px-4 md:px-8">
          <Image 
            src="https://i.postimg.cc/qMfYpmQR/prospermanulogo.png" 
            alt="Prosper Manufacturing" 
            width={160}
            height={40}
            className="h-10 w-auto"
            priority
          />
          <Button asChild className="bg-primary hover:bg-primary/90">
            <Link href="/dashboard">Get Started</Link>
          </Button>
        </div>
      </header>

      <main>
        {/* Hero Section */}
        <section className="relative px-4 py-20 md:py-32 overflow-hidden">
          {/* Background gradient effect */}
          <div className="absolute inset-0 bg-gradient-to-b from-primary/5 via-transparent to-transparent" />
          <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[600px] h-[600px] bg-primary/10 rounded-full blur-3xl opacity-30" />
          
          <div className="relative max-w-4xl mx-auto text-center space-y-8">
            <div className="flex justify-center mb-8">
              <Image 
                src="https://i.postimg.cc/qMfYpmQR/prospermanulogo.png" 
                alt="Prosper Manufacturing" 
                width={320}
                height={80}
                className="h-20 w-auto"
                priority
              />
            </div>
            <h1 className="text-4xl md:text-5xl lg:text-6xl font-bold tracking-tight text-balance">
              <span className="text-primary">Org Board</span> Management System
            </h1>
            <p className="text-lg md:text-xl text-muted-foreground max-w-2xl mx-auto text-balance leading-relaxed">
              Manage your organizational structure with an interactive 7-division org board. 
              Track people, posts, departments, sections, and KPIs across your entire manufacturing operation.
            </p>
            <div className="flex justify-center pt-4">
              <Button size="lg" asChild className="bg-primary hover:bg-primary/90 text-lg px-8">
                <Link href="/dashboard">
                  Get Started
                  <ArrowRight className="ml-2 h-5 w-5" />
                </Link>
              </Button>
            </div>
          </div>
        </section>

        {/* Features Section */}
        <section className="px-4 py-20 bg-card/50">
          <div className="max-w-6xl mx-auto">
            <h2 className="text-2xl md:text-3xl font-bold text-center mb-4">
              Complete Organizational Control
            </h2>
            <p className="text-muted-foreground text-center mb-12 max-w-2xl mx-auto">
              Everything you need to manage your manufacturing org structure in one place
            </p>
            <div className="grid gap-6 md:grid-cols-2 lg:grid-cols-3">
              <Card className="bg-card border-border/50 hover:border-primary/50 transition-colors">
                <CardContent className="pt-6">
                  <div className="rounded-lg w-12 h-12 bg-primary/10 flex items-center justify-center mb-4">
                    <Network className="h-6 w-6 text-primary" />
                  </div>
                  <h3 className="font-semibold text-lg mb-2 text-foreground">Interactive Org Chart</h3>
                  <p className="text-muted-foreground leading-relaxed">
                    Visualize your entire organization with a zoomable, pannable org chart. 
                    Click any node to view details and make updates instantly.
                  </p>
                </CardContent>
              </Card>

              <Card className="bg-card border-border/50 hover:border-primary/50 transition-colors">
                <CardContent className="pt-6">
                  <div className="rounded-lg w-12 h-12 bg-emerald-500/10 flex items-center justify-center mb-4">
                    <Users className="h-6 w-6 text-emerald-500" />
                  </div>
                  <h3 className="font-semibold text-lg mb-2 text-foreground">People Management</h3>
                  <p className="text-muted-foreground leading-relaxed">
                    Track all employees, their posts, and assignments. Easily reassign people 
                    as your organization evolves and grows.
                  </p>
                </CardContent>
              </Card>

              <Card className="bg-card border-border/50 hover:border-primary/50 transition-colors">
                <CardContent className="pt-6">
                  <div className="rounded-lg w-12 h-12 bg-amber-500/10 flex items-center justify-center mb-4">
                    <BarChart3 className="h-6 w-6 text-amber-500" />
                  </div>
                  <h3 className="font-semibold text-lg mb-2 text-foreground">KPI Dashboard</h3>
                  <p className="text-muted-foreground leading-relaxed">
                    Define and track KPIs for divisions, departments, and posts. 
                    Monitor performance with visual charts and trend analysis.
                  </p>
                </CardContent>
              </Card>

              <Card className="bg-card border-border/50 hover:border-primary/50 transition-colors">
                <CardContent className="pt-6">
                  <div className="rounded-lg w-12 h-12 bg-violet-500/10 flex items-center justify-center mb-4">
                    <FileSpreadsheet className="h-6 w-6 text-violet-500" />
                  </div>
                  <h3 className="font-semibold text-lg mb-2 text-foreground">Excel Export</h3>
                  <p className="text-muted-foreground leading-relaxed">
                    Export your org data to CSV/Excel format anytime. 
                    Generate reports for divisions, people, posts, and KPIs.
                  </p>
                </CardContent>
              </Card>

              <Card className="bg-card border-border/50 hover:border-primary/50 transition-colors">
                <CardContent className="pt-6">
                  <div className="rounded-lg w-12 h-12 bg-cyan-500/10 flex items-center justify-center mb-4">
                    <Shield className="h-6 w-6 text-cyan-500" />
                  </div>
                  <h3 className="font-semibold text-lg mb-2 text-foreground">Secure Access</h3>
                  <p className="text-muted-foreground leading-relaxed">
                    Role-based authentication ensures only authorized team members 
                    can view and modify organizational data.
                  </p>
                </CardContent>
              </Card>

              <Card className="bg-card border-border/50 hover:border-primary/50 transition-colors">
                <CardContent className="pt-6">
                  <div className="rounded-lg w-12 h-12 bg-rose-500/10 flex items-center justify-center mb-4">
                    <svg className="h-6 w-6 text-rose-500" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
                      <circle cx="12" cy="12" r="10" />
                      <path d="M12 6v6l4 2" />
                    </svg>
                  </div>
                  <h3 className="font-semibold text-lg mb-2 text-foreground">Real-time Updates</h3>
                  <p className="text-muted-foreground leading-relaxed">
                    Changes sync instantly across the organization. 
                    Keep everyone aligned with the latest structure.
                  </p>
                </CardContent>
              </Card>
            </div>
          </div>
        </section>

        {/* Divisions Preview */}
        <section className="px-4 py-20">
          <div className="max-w-5xl mx-auto text-center">
            <h2 className="text-2xl md:text-3xl font-bold mb-4">
              7-Division Organizational Structure
            </h2>
            <p className="text-muted-foreground mb-12 max-w-2xl mx-auto">
              Based on the proven organizational model, covering all aspects of your manufacturing 
              business from communications to production and distribution.
            </p>
            <div className="grid grid-cols-2 md:grid-cols-4 lg:grid-cols-7 gap-4">
              {[
                { num: 1, name: 'Comunicaciones', color: '#3B82F6' },
                { num: 2, name: 'Comercializacion', color: '#10B981' },
                { num: 3, name: 'Finanzas', color: '#F59E0B' },
                { num: 4, name: 'Produccion', color: '#EF4444' },
                { num: 5, name: 'Calidad', color: '#8B5CF6' },
                { num: 6, name: 'Logistica', color: '#06B6D4' },
                { num: 7, name: 'Ejecutiva', color: '#EC4899' },
              ].map((div) => (
                <div
                  key={div.num}
                  className="p-4 rounded-lg bg-card border border-border/50 hover:border-opacity-100 transition-all hover:scale-105 cursor-default"
                  style={{ borderColor: `${div.color}50`, ['--hover-border' as string]: div.color }}
                >
                  <div
                    className="w-10 h-10 rounded-lg mx-auto mb-3 flex items-center justify-center text-white font-bold"
                    style={{ backgroundColor: div.color }}
                  >
                    {div.num}
                  </div>
                  <p className="text-sm font-medium text-foreground">{div.name}</p>
                </div>
              ))}
            </div>
          </div>
        </section>

        {/* CTA Section */}
        <section className="px-4 py-20 bg-primary">
          <div className="max-w-3xl mx-auto text-center">
            <h2 className="text-2xl md:text-3xl font-bold mb-4 text-primary-foreground">
              Ready to organize your manufacturing team?
            </h2>
            <p className="mb-8 text-primary-foreground/80 text-lg">
              Start managing your organizational structure today.
            </p>
            <Button size="lg" variant="secondary" asChild className="bg-background text-foreground hover:bg-background/90 text-lg px-8">
              <Link href="/dashboard">
                Get Started
                <ArrowRight className="ml-2 h-5 w-5" />
              </Link>
            </Button>
          </div>
        </section>
      </main>

      {/* Footer */}
      <footer className="border-t border-border/50 py-8 px-4 bg-muted/50">
        <div className="max-w-5xl mx-auto flex flex-col md:flex-row items-center justify-between gap-4">
          <Image 
            src="https://i.postimg.cc/qMfYpmQR/prospermanulogo.png" 
            alt="Prosper Manufacturing" 
            width={120}
            height={30}
            className="h-8 w-auto"
          />
          <p className="text-sm text-muted-foreground">
            Org Board Management System
          </p>
        </div>
      </footer>
    </div>
  )
}
