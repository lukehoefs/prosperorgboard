'use client'

import Link from 'next/link'
import { usePathname } from 'next/navigation'
import { cn } from '@/lib/utils'
import { LayoutDashboard, Users, BarChart3, Settings, Network } from 'lucide-react'
import Image from 'next/image'

const navItems = [
  { href: '/dashboard', label: 'Overview', icon: LayoutDashboard },
  { href: '/dashboard/org-chart', label: 'Org Chart', icon: Network },
  { href: '/dashboard/people', label: 'People', icon: Users },
  { href: '/dashboard/kpis', label: 'KPIs', icon: BarChart3 },
  { href: '/dashboard/settings', label: 'Settings', icon: Settings },
]

export function DashboardNav() {
  const pathname = usePathname()

  return (
    <header className="sticky top-0 z-50 w-full border-b border-border/50 bg-background backdrop-blur supports-[backdrop-filter]:bg-background/95">
      <div className="flex h-16 items-center px-4 gap-6">
        <Link href="/dashboard" className="flex items-center">
          <Image 
            src="https://i.postimg.cc/qMfYpmQR/prospermanulogo.png" 
            alt="Prosper Manufacturing" 
            width={160}
            height={40}
            className="h-10 w-auto"
            priority
          />
        </Link>
        
        <nav className="flex items-center gap-1 flex-1">
          {navItems.map((item) => {
            const Icon = item.icon
            const isActive = pathname === item.href || 
              (item.href !== '/dashboard' && pathname.startsWith(item.href))
            
            return (
              <Link
                key={item.href}
                href={item.href}
                className={cn(
                  'flex items-center gap-2 px-3 py-2 text-sm font-medium rounded-md transition-colors',
                  isActive
                    ? 'bg-primary text-primary-foreground'
                    : 'text-muted-foreground hover:bg-muted hover:text-foreground'
                )}
              >
                <Icon className="h-4 w-4" />
                <span className="hidden md:inline">{item.label}</span>
              </Link>
            )
          })}
        </nav>
      </div>
    </header>
  )
}
